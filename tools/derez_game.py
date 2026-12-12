#!/usr/bin/env python3
"""Write the Rez sources of the game's resources from the disk image (the inverse of
tools/rez_game.py, as DeRez is of Rez).

For each of the eight game files it writes docs/source/resources/<File>.r: every resource but
the code, in the templates of WinterGamesTypes.r (Apple's for DLOG, DITL, BNDL and FREF, decoded
here with Apple's DeRez). Bitmaps get a picture of their pixels beside the data, sound streams
the decoded instruction. It also writes tools/link/rsrc_layout.json, the arrangement of each
fork, and then checks with tools/rez_game.py that every fork compiles back byte for byte.

Usage: python3 -I tools/derez_game.py ['Winter Games (unprotected).dc42']
"""
import json
import re
import struct
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / 'tools'))
import rez_game as R                # noqa: E402
import sndt                         # noqa: E402

FILES = ['WinterGames', 'Flags', 'Opening', 'HotDog', 'Biathlon', 'SkiJump', 'Skate', 'BobSled']
DEREZ_TYPES = ('DLOG', 'DITL', 'BNDL', 'FREF')
ATTRS = [(0x40, 'sysheap'), (0x20, 'purgeable'), (0x10, 'locked'), (0x08, 'protected'),
         (0x04, 'preload')]
COUNTRIES = ['United States', 'France', 'Great Britain', 'CCCP', 'Canada', 'Mexico', 'Japan',
             'Netherlands', 'Epyx', 'Germany', 'Austria', 'Italy', 'Spain', 'Denmark',
             'Australia', 'Norway', 'Ireland', 'Brazil']

HEADERS = {
    'WinterGames': """The application's resource fork. The CODE resources are the linker's output
(tools/link_game.py writes CODE_n.bin); the rest are the dialogs, the sound banks and the
Finder resources.""",
    'Flags': """The Flags file: the registration dialog (DLOG/DITL 302, CODE 19) and the 18 flags,
flag n = PICT 300 + n, which plays anthem n - 1 of SndT 100.""",
    'Opening': """The Opening Ceremony's sprites, animations, motion records, floor line and
step table (CODE 18), loaded by OpenEventOverlay (CODE 5).""",
    'HotDog': """Hot Dog's sprites, animations, motion record and floor line (CODE 14), loaded
by OpenEventOverlay (CODE 5).""",
    'Biathlon': """Biathlon's sprites, animations, motion records, floor lines and course map
(CODE 15), loaded by OpenEventOverlay (CODE 5). Section type t uses VEIN and LIMT 400 + t.""",
    'SkiJump': """Ski Jump's sprites, animations, motion records and floor lines (CODE 17),
loaded by OpenEventOverlay (CODE 5).""",
    'Skate': """Figure and Free Skating's sprites and motion records (CODE 7), loaded by
OpenEventOverlay (CODE 5).""",
    'BobSled': """Bobsled's sprites, course, parts and sled table (CODE 16 and CODE 8). The
sprite lists and the course are loaded by the event's own code.""",
}

SNDT = {
    100: 'anthems and ceremonies (CODE 18, 19, 21, 22)',
    300: 'Hot Dog (CODE 14)', 400: 'Biathlon (CODE 15)', 502: 'Bobsled (CODE 8)',
    600: 'Figure Skating (CODE 7)', 601: 'Free Skating (CODE 7)', 700: 'Ski Jump (CODE 17)',
}
SNDT100 = {18: 'New World Record (CODE 21)', 19: 'See World Records (CODE 22)',
           20: 'Opening Ceremony (CODE 18)', 21: 'final standings (CODE 21)'}

TYPE_ORDER = ['CODE', 'DLOG', 'DITL', 'SndT', 'BNDL', 'FREF', 'ICN#', 'epyx', 'PICT', 'Sect',
              'Trak', 'Part', 'Sled', 'ManT', 'ANIN', 'ASer', 'SPIN', 'SPat', 'VEIN', 'LIMT']


# ------------------------------------------------------------------ helpers
def s8(b):
    return b - 256 if b & 0x80 else b


def rstring(b):
    out = []
    for c in b:
        if c in (0x22, 0x5C):
            out.append('\\' + chr(c))
        elif 0x20 <= c < 0x7F:
            out.append(chr(c))
        else:
            out.append('\\0x%02X' % c)
    return '"' + ''.join(out) + '"'


def hexs(b):
    h = b.hex().upper()
    return '$"' + ' '.join(h[i:i + 4] for i in range(0, len(h), 4)) + '"'


def bits(row, width):
    return ''.join('#' if row[x // 8] >> (7 - x % 8) & 1 else '.' for x in range(width))


def art(img, mask, width):
    """One row: # black, . white, blank transparent (mask None: # and .)."""
    out = []
    for x in range(width):
        i, m = img[x // 8] >> (7 - x % 8) & 1, 1
        if mask is not None:
            m = mask[x // 8] >> (7 - x % 8) & 1
        out.append('#' if i else ('.' if m else ' '))
    return ''.join(out)


def unpackbits(src, pos, n):
    out = bytearray()
    while len(out) < n and pos < len(src):
        c = src[pos]
        pos += 1
        if c < 128:
            out += src[pos:pos + c + 1]
            pos += c + 1
        elif c > 128:
            out += bytes([src[pos]]) * (257 - c)
            pos += 1
    return bytes(out), pos


def head(t, rid, attr, name):
    assert attr & ~0x7C == 0, (t, rid, attr)
    parts = [str(rid)]
    if name is not None:
        parts.append(rstring(name))
    parts += [kw for bit, kw in ATTRS if attr & bit]
    return "resource '%s' (%s) {" % (t, ', '.join(parts))


def elements(tokens, per_line, indent='        ', index=True):
    """Array elements, ';' between them, per_line to a line, each line with its first index."""
    lines = []
    for i in range(0, len(tokens), per_line):
        chunk = tokens[i:i + per_line]
        last = i + per_line >= len(tokens)
        text = '; '.join(chunk) + ('' if last else ';')
        lines.append(indent + (f'/* {i:2} */ ' if index else '') + text)
    return lines


# ------------------------------------------------------------------ the types
def fmt_list(d, what):
    n = struct.unpack('>h', d[:2])[0]
    ids = [str(x) for x in struct.unpack('>%dh' % n, d[2:2 + 2 * n])]
    return ['    {   /* %s, by index */' % what] + elements(ids, 8) + ['    }']


def fmt_aser(d):
    f, delay = d[0], d[1]
    assert f & 0x70 == 0
    flags = ['pairs' if f & 0x80 else 'frames', 'pingPong' if f & 8 else 'noPingPong',
             'wrap' if f & 4 else 'noWrap', 'backward' if f & 2 else 'noBackward',
             'forward' if f & 1 else 'noForward']
    steps = d[4:]
    out = ['    ' + ', '.join(flags) + ',', f'    {delay},'.ljust(30) + '/* delay in ticks */', '    {']
    lines, i = [], 0
    if f & 0x80:
        while i < len(steps):
            if steps[i] < 0x80 and i + 1 < len(steps):
                lines.append((f'{steps[i]}; {s8(steps[i + 1])}',
                              f'/* {i:2}: frame {steps[i]}, {s8(steps[i + 1])} ticks */'))
                i += 2
            else:
                v = s8(steps[i])
                lines.append((f'{v}', f'/* {i:2}: jump to {i + v} */'))
                i += 1
    else:
        while i < len(steps):
            chunk = steps[i:i + 12]
            notes = [f'{i + k}: jump to {i + k + s8(b)}' for k, b in enumerate(chunk) if b & 0x80]
            lines.append(('; '.join(str(s8(b)) for b in chunk),
                          f'/* {i:2} */' + (' /* ' + ', '.join(notes) + ' */' if notes else '')))
            i += 12
    for k, (text, note) in enumerate(lines):
        text += '' if k == len(lines) - 1 else ';'
        out.append('        ' + text.ljust(24) + note)
    return out + ['    }']


def fmt_vein(d):
    names = [f'{a}.{f}' for a in 'xy' for f in ('accel', 'vel', 'vmin', 'vmax', 'pos', 'pmin', 'pmax')]
    out = ['    /* integer part, fraction in 1/65536 */']
    for k, nm in enumerate(names):
        hi, lo = struct.unpack('>hH', d[4 * k:4 * k + 4])
        out.append((f'    {hi}, ${lo:04X}' + ('' if k == 13 else ',')).ljust(24) + f'/* {nm} */')
    return out


def fmt_limt(d):
    pts = [f'{y}, {x}' for y, x in struct.iter_unpack('>hh', d)]
    return ['    {   /* (y, x) */'] + elements(pts, 6) + ['    }']


def fmt_mant(d):
    return ['    {'] + elements([str(s8(b)) for b in d], 13) + ['    }']


def fmt_sect(d):
    names = ['flat', 'uphill', 'downhill', 'shootingRange']
    secs = [names[v] for v in struct.unpack('>%dh' % (len(d) // 2 - 1), d[2:])]
    assert struct.unpack('>h', d[:2])[0] == len(secs) - 1
    return ['    {'] + elements(secs, 8) + ['    }']


def fmt_trak(d):
    names = ['finish', 'straight', 'bridgeStraight', 'curvePos', 'curveNeg']
    segs = [f'{names[d[i]]}, {d[i + 1]}' for i in range(0, len(d), 2)]
    return ['    {   /* part, repeat count */'] + elements(segs, 4) + ['    }']


def fmt_part(d):
    assert all(d[i] == 0 for i in range(3, len(d), 4))
    fr = [f'{d[i]}, {d[i + 1]}, {s8(d[i + 2])}' for i in range(0, len(d), 4)]
    return ['    {   /* picA, picB, severity */'] + elements(fr, 4) + ['    }']


def fmt_sled(d):
    c, m = struct.unpack('>hh', d[:4])
    pos = [', '.join(str(s8(b)) for b in d[i:i + 4]) for i in range(4, len(d), 4)]
    return [f'    {c},'.ljust(30) + '/* centre index */', f'    {m},'.ljust(30) + '/* maximum index */',
            '    {   /* dx, dy, frame, steering gain */'] + elements(pos, 4) + ['    }']


def fmt_spat(d):
    hx, hy, fw, h = struct.unpack('>hhHH', d[:8])
    packed, ww = fw >> 15, fw & 0x7FFF
    rb, w = 2 * ww, 16 * ww
    n = rb * h
    out = [f'    {hx}, {hy},'.ljust(30) + '/* hot spot */',
           f'    {"packed" if packed else "raw"}, {ww}, {h},'.ljust(30)
           + f'/* {w} pixels wide, {h} rows */']
    if packed:
        planes, end = unpackbits(d, 8, 2 * n)
        assert end == len(d), 'data after the PackBits stream'
        mask = planes[n:2 * n] if len(planes) >= 2 * n else None
        out.append('    /* ' + ('image and mask' if mask else 'image plane only') + ' */')
        out.append('    /*  +' + '-' * w + '+')
        for y in range(h):
            out.append('        |' + art(planes[y * rb:(y + 1) * rb],
                                         mask[y * rb:(y + 1) * rb] if mask else None, w) + '|')
        out.append('        +' + '-' * w + '+  */')
        data = d[8:]
        for i in range(0, len(data), 16):
            out.append('    ' + hexs(data[i:i + 16]))
    else:
        data = d[8:]
        assert len(data) in (n, 2 * n)
        mask = data[n:] if len(data) == 2 * n else None
        out.append('    /* image plane' + (', pictured with its mask' if mask else ' only') + ' */')
        for y in range(h):
            row = data[y * rb:(y + 1) * rb]
            pic = art(row, mask[y * rb:(y + 1) * rb] if mask else None, w)
            out.append('    ' + hexs(row).ljust(12 + 5 * ww) + f'/* |{pic}| */')
        if mask:
            out.append('    /* mask plane: # opaque */')
            for y in range(h):
                row = mask[y * rb:(y + 1) * rb]
                out.append('    ' + hexs(row).ljust(12 + 5 * ww) + f'/* |{bits(row, w)}| */')
    return out


def fmt_icn(d):
    out = ['    {   /* icon */']
    for k, what in enumerate(('icon', 'mask')):
        if k:
            out[-1] += ';'
            out.append('        /* mask */')
        for y in range(32):
            row = d[128 * k + 4 * y:128 * k + 4 * y + 4]
            out.append('        ' + hexs(row) + f'  /* |{bits(row, 32)}| */')
    return out + ['    }']


def fmt_epyx(d):
    assert d[0] == len(d) - 1
    return ['    ' + rstring(d[1:])]


def fmt_sndt(rid, d):
    offs = sndt.read_table(d)
    lst = sndt.listing(rid, d).splitlines()
    instr, titles, extra, title, unreached = {}, {}, {}, None, False
    for line in lst:
        if line.startswith(('Entry #', 'Subroutine @')):
            title = line.rstrip(':')
            continue
        if line.startswith('Bytes not reached'):
            unreached = True
            continue
        m = re.match(r'  ([0-9a-f]{4})-([0-9a-f]{4}): (.*)$', line)
        if unreached and m:
            a, b = int(m[1], 16), int(m[2], 16)
            extra[a] = b + 1 - a
            continue
        m = re.match(r'  ([0-9a-f]{4}): ', line)
        if m and not line.startswith('  #'):
            p = int(m[1], 16)
            instr[p] = (len(line[8:24].split()), ' '.join(line[24:].split()))
            if title:
                titles[p] = title
                title = None
    out = ['    {   /* entries: Play(n) starts entry n */']
    for i, w in enumerate(offs):
        what = ''
        if rid == 100:
            what = COUNTRIES[i] + ' anthem' if i < 18 else SNDT100.get(i, '')
        tok = ('MUSIC + 0x%04X' if w & 0x8000 else 'EFFECT + 0x%04X') % (w & 0x7FFF)
        tok += '' if i == len(offs) - 1 else ';'
        out.append(f'        {tok:24}/* #{i}' + (f': {what}' if what else '') + ' */')
    out.append('    },')
    p = 2 * len(offs)
    while p < len(d):
        if p in titles:
            out.append(f'    /* {titles[p]} */')
        if p in instr:
            n, text = instr[p]
            out.append(f'    {hexs(d[p:p + n]):18}/* {p:04X}  {text} */')
            p += n
        elif p in extra:
            n = extra[p]
            for i in range(0, n, 8):
                out.append(f'    {hexs(d[p + i:p + min(i + 8, n)]):18}/* {p + i:04X}  '
                           'not reached from any entry */')
            p += n
        else:
            raise SystemExit(f'SndT {rid}: no instruction at 0x{p:04x}')
    return out


def fmt_pict(d):
    size, *frame = struct.unpack('>H4h', d[:10])
    assert size == len(d)
    cmt = {130: 'picDwgBeg', 131: 'picDwgEnd', 142: 'picBitBeg', 143: 'picBitEnd'}
    rect = lambda r: '{%d, %d, %d, %d}' % tuple(r)                      # noqa: E731
    out = [f'    {rect(frame)},'.ljust(30) + '/* picFrame */', '    {']
    ops, p = [], 10
    while True:
        op = d[p]
        p += 1
        if op == 0x11:
            ops.append([f'Version {{ {d[p]} }}'])
            p += 1
        elif op == 0xA0:
            ops.append([f'ShortComment {{ {cmt[struct.unpack(">H", d[p:p + 2])[0]]} }}'])
            p += 2
        elif op == 0x01:
            sz, *r = struct.unpack('>H4h', d[p:p + 10])
            assert sz == 10
            ops.append([f'ClipRgn {{ {rect(r)} }}'])
            p += 10
        elif op == 0x98:
            rb, *rr = struct.unpack('>H12hH', d[p:p + 28])
            mode = ['srcCopy', 'srcOr', 'srcXor', 'srcBic'][rr[12]]
            b = rr[0:4]
            width = min(b[3] - b[1], rb * 8)
            lines = ['PackBitsRect {', f'    {rb},'.ljust(26) + '/* rowBytes */',
                     f'    {rect(b)},'.ljust(26) + '/* bounds */',
                     f'    {rect(rr[4:8])},'.ljust(26) + '/* srcRect */',
                     f'    {rect(rr[8:12])},'.ljust(26) + '/* dstRect */',
                     f'    {mode},', '    {']
            p += 28
            nrows = b[2] - b[0]
            for y in range(nrows):
                n = d[p]
                row, _ = unpackbits(d[p + 1:p + 1 + n], 0, rb)
                sep = '' if y == nrows - 1 else ';'
                lines.append(f'        {hexs(d[p + 1:p + 1 + n]) + sep:50}/* |{bits(row, width)}| */')
                p += 1 + n
            lines += ['    }', '}']
            ops.append(lines)
        elif op == 0xFF:
            ops.append(['EndOfPicture { }'])
            break
        else:
            raise SystemExit(f'PICT opcode {op:#x} has no template')
    assert p == len(d)
    for k, lines in enumerate(ops):
        if k < len(ops) - 1:
            lines[-1] += ';'
        out += ['        ' + ln for ln in lines]
    return out + ['    }']


# ------------------------------------------------------------------ DeRez for Apple's types
def derez(res):
    """Apple's DeRez on the dialogs and Finder resources: {(type, id): lines}."""
    sel = {k: v for k, v in res.items() if k[0] in DEREZ_TYPES}
    if not sel:
        return {}
    lay = dict(header='00' * 240, map_reserved='00' * 6, attributes=0,
               map=[[t, [[i, '00000000'] for (tt, i) in sorted(sel) if tt == t]]
                    for t in sorted({k[0] for k in sel})],
               data=['%s %d' % k for k in sorted(sel)],
               names=['%s %d' % k for k in sorted(sel) if sel[k][1] is not None])
    sdk = subprocess.run(['xcrun', '--show-sdk-path'], capture_output=True, text=True,
                         check=True).stdout.strip()
    with tempfile.TemporaryDirectory() as td:
        (Path(td) / 'in.rsrc').write_bytes(R.build_fork(sel, lay))
        (Path(td) / 'h.r').write_text('#define DLOG_RezTemplateVersion 0\n'
                                      '#include <Carbon/Carbon.r>\n')
        p = subprocess.run(['DeRez', '-useDF', '-m', '120', '-isysroot', sdk,
                            str(Path(td) / 'in.rsrc'), str(Path(td) / 'h.r')],
                           capture_output=True, check=True)
    text = p.stdout.decode('latin-1')
    out = {}
    for m in re.finditer(r"^resource '(....)' \((-?\d+)[^\n]*\{\n(.*?)^\};\n", text, re.M | re.S):
        body = m[3].replace('\t', '    ')
        body = re.sub(r'[\x80-\xff]', lambda c: '\\0x%02X' % ord(c[0]), body)
        out[(m[1], int(m[2]))] = body.rstrip('\n').split('\n')
    assert set(out) == set(sel), sorted(set(sel) - set(out))
    return out


# ------------------------------------------------------------------ one file
def source(fname, res, code_attrs):
    out = ['/*', f' *  {fname}.r - the resources of the file "{fname}" on the Winter Games disk',
           ' *  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon', ' *']
    out += [' *  ' + ln for ln in HEADERS[fname].split('\n')]
    out += [' *', ' *  Compiled by tools/rez_game.py with Apple\'s Rez; the templates are in',
            ' *  WinterGamesTypes.r. The fork comes out byte for byte as on the disk.', ' */', '',
            '#include "WinterGamesTypes.r"', '']
    if code_attrs:
        out.append('/* The code: the linker\'s output (tools/link_game.py) */')
        for rid, attr in sorted(code_attrs.items()):
            parts = [str(rid)] + [kw for bit, kw in ATTRS if attr & bit]
            out.append(f"read 'CODE' ({', '.join(parts)}) \"CODE_{rid}.bin\";")
        out.append('')
    dr = derez(res)
    for t in TYPE_ORDER + sorted({k[0] for k in res} - set(TYPE_ORDER)):
        keys = sorted(k for k in res if k[0] == t)
        for k in keys:
            attr, name, d = res[k]
            rid = k[1]
            note = None
            if t == 'SndT':
                note = f'sound bank: {SNDT.get(rid, "")}'
            elif t == 'PICT' and 301 <= rid <= 318:
                note = f'flag {rid - 300}: {COUNTRIES[rid - 301]}'
            if note:
                out.append(f'/* {note} */')
            out.append(head(t, rid, attr, name))
            if t in DEREZ_TYPES:
                body = dr[k]
            elif t in ('SPIN', 'ANIN'):
                body = fmt_list(d, 'SPat ids' if t == 'SPIN' else 'ASer ids')
            else:
                body = {'ASer': fmt_aser, 'VEIN': fmt_vein, 'LIMT': fmt_limt, 'ManT': fmt_mant,
                        'Sect': fmt_sect, 'Trak': fmt_trak, 'Part': fmt_part, 'Sled': fmt_sled,
                        'SPat': fmt_spat, 'ICN#': fmt_icn, 'epyx': fmt_epyx, 'PICT': fmt_pict,
                        'SndT': lambda x: fmt_sndt(rid, x)}[t](d)
            out += body + ['};', '']
    return '\n'.join(out)


def main():
    image = Path(sys.argv[1]) if len(sys.argv) > 1 else R.IMAGE
    forks = R.image_forks(set(FILES), image)
    layout = {}
    R.SRC.mkdir(parents=True, exist_ok=True)
    for f in FILES:
        res, lay = R.parse_fork(forks[f])
        assert R.build_fork(res, lay) == forks[f], f'{f}: the fork does not round-trip'
        layout[f] = lay
        code = {k[1]: v[0] for k, v in res.items() if k[0] == 'CODE'}
        res = {k: v for k, v in res.items() if k[0] != 'CODE'}
        (R.SRC / f'{f}.r').write_text(source(f, res, code), encoding='ascii')
        print(f'wrote {R.SRC.relative_to(ROOT)}/{f}.r: {len(res)} resources')
    R.LAYOUT.write_text(json.dumps(layout, indent=1) + '\n')
    print(f'wrote {R.LAYOUT.relative_to(ROOT)}')
    R.main()


if __name__ == '__main__':
    main()
