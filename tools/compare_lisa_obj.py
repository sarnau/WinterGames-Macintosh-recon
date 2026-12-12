#!/usr/bin/env python3
"""Compare the code the real Lisa Pascal compiler produced with the game's bytes.

Reads a Lisa object file out of a LisaEm disk image (it does not need the Lisa file
system: object files are written in whole 512-byte pages, and a fresh file is contiguous),
splits it into its procedures and compares each with the game's code segment.

Object-file blocks: one type byte and a 3-byte length that includes the 4-byte header.
  0x92 unit header (unit name)          0x80 module (procedure) name, segment, code size
  0x82 entry point                      0x85 code: 4-byte address, then the code
  0x89 short external references: name, link name, then 2-byte code offsets
  0x87 references to unit globals: unit name, then 4-byte code offsets
  0x81 end of module
The linker fills in the referenced fields, so they are masked in the comparison: a JSR or
LEA/PEA to another routine is 0000 in the object file (and PC-relative, where the game may
use the jump table through A5), a global's A5 offset is relative to the unit. For globals
the tool checks instead that each unit offset always meets the same game offset (in the
procedures that are otherwise identical).

Usage: python3 -I tools/compare_lisa_obj.py [-v] [--alias NEW=OLD ...] [--at NAME=OFF ...]
                                            IMAGE UNITNAME
                                            SEGMENT.bin SOURCE.pas [BEFORE]
  IMAGE is a disk image or, better, the object file itself as tools/lisa_slots.py get
  saves it (a file of many pages need not be contiguous in the image).
  SOURCE.pas gives the game offsets: the header comments 'Name, 4:0x0264' (the segment
  number is taken from SEGMENT's name, CODE_4.bin). --alias names a routine the test
  renamed (make_kernel_test.rename8): --alias SPRITES1=SpriteSetHelper. --at places a
  module the source names no offset for: the main program, --at WGMAIN=0x0. UNITNAME
  may also be a PROGRAM's name; its object file has no unit header.
  Old copies of the object file stay in free blocks. BEFORE, a copy of the image taken
  before the compile, picks the new one: the copy whose bytes changed.
  -v prints the differing words of each procedure: offset, compiled, game ('..' = masked).
"""
import re
import struct
import sys

REFTYPES = {0x89, 0x87, 0x88, 0x8a, 0x86}
PC_TO_A5 = {0x4eba: 0x4ead, 0x41fa: 0x41ed, 0x487a: 0x486d, 0x43fa: 0x43ed, 0x2f3a: 0x2f2d}


def blocks(d, i):
    while i + 4 <= len(d):
        t, n = d[i], int.from_bytes(d[i + 1:i + 4], 'big')
        if n < 4 or i + n > len(d):
            return
        yield i, t, d[i + 4:i + n]
        if t == 0x81:
            return
        i += n


def strip_probe(mod):
    """Lisa Pascal V3.76 copies a value parameter with LEA d(A6),A1; TST.B (A0); MOVEQ
    #n,D0; MOVE.L (A0)+,(A1)+ ..., a short one with the MOVEs alone. The game's compiler
    has no TST.B there (in every copy, all segments): a difference in the code generator,
    not the source. Take it out, and move the reference offsets after it."""
    code, k = mod['code'], 0
    mod['probes'] = 0
    while True:
        k = code.find(b'\x4a\x10', k)
        if k < 4 or code[k - 4:k - 2] != b'\x43\xee':
            if k < 0:
                break
            k += 1
            continue
        code = code[:k] + code[k + 2:]
        mod['refs'] = [(n, [o - 2 if o > k else o for o in offs]) for n, offs in mod['refs']]
        mod['globals'] = [o - 2 if o > k else o for o in mod['globals']]
        mod['probes'] += 1
    mod['code'] = code


def chain(d, i):
    """The modules (procedures) of the chain of module blocks that starts at offset i."""
    mods = []
    while i < len(d) and d[i] == 0x80:
        mod = {'name': d[i + 4:i + 12].decode('latin-1').strip(), 'refs': [], 'globals': []}
        end = i
        for pos, t, body in blocks(d, i):
            end = pos + 4 + len(body)
            if t == 0x85:
                mod['code'] = body[4:]
            elif t == 0x87:
                offs = body[8:]
                mod['globals'] += [int.from_bytes(offs[k:k + 4], 'big')
                                   for k in range(0, len(offs) - 3, 4)]
            elif t in REFTYPES:
                offs = body[16:]
                mod['refs'].append((body[:8].decode('latin-1').strip(),
                                    [int.from_bytes(offs[k:k + 2], 'big')
                                     for k in range(0, len(offs) - 1, 2)]))
        if 'code' not in mod:
            break
        strip_probe(mod)
        mods.append(mod)
        i = end
    return mods


def modules(d, unit):
    """All modules (procedures) after every unit header with this name, newest copy last.
    A PROGRAM has no unit header (its file starts with an $F0 block): there the chain
    starts at the first module block that carries the program's name."""
    key = unit.upper().ljust(8)[:8].encode()
    found = []
    for m in re.finditer(re.escape(key), d):
        h = m.start() - 4
        if h < 0 or d[h] != 0x92:
            continue
        mods = chain(d, h + int.from_bytes(d[h + 1:h + 4], 'big'))
        if mods:
            found.append((h, mods))
    if not found:
        for m in re.finditer(re.escape(key), d):
            h = m.start() - 4
            if h >= 0 and d[h] == 0x80:
                mods = chain(d, h)
                if mods:
                    found.append((h, mods))
                    break
    return found


def game_offsets_full(src, seg=4):
    """Routine offsets from the source's banner lines, by full name (upper case)."""
    full = {}
    for m in re.finditer(r'(\w+), %d:0x([0-9a-f]+)' % seg, src):
        full[m.group(1).upper()] = int(m.group(2), 16)
    if not full:   # FigureSkating.pas writes its banners without the segment: `ISKATE, 0x059e`
        for m in re.finditer(r'^  (\w+), 0x([0-9a-f]+) ', src, re.M):
            full[m.group(1).upper()] = int(m.group(2), 16)
    return full


def game_offsets(src, seg=4):
    """Routine offsets from the source's banner lines, by full name (upper case) and by
    the 8-letter name the object file uses, where that is unique to one routine."""
    full = game_offsets_full(src, seg)
    short = {}
    for name, off in full.items():
        short.setdefault(name[:8], []).append(off)
    offs = {k: v[0] for k, v in short.items() if len(v) == 1}
    offs.update(full)
    return offs


def save_d3(mod, game):
    """V3.65 uses D3 as a scratch register (packed-field stores) without saving it, though
    the Pascal convention keeps D3-D7 for the caller. The game's code generator saves it:
    its MOVEM masks have D3 where V3.76's do not. Where the game's masks differ from ours
    only by D3, and our code uses D3, give ours the D3 bit too."""
    code = bytearray(mod['code'])
    mod['d3'] = False
    if len(game) < 8 or code[4:6] != b'\x48\xe7' or game[4:6] != b'\x48\xe7':
        return
    m, g = int.from_bytes(code[6:8], 'big'), int.from_bytes(game[6:8], 'big')
    if g != m | 0x1000 or m & 0x1000:
        return
    k = code.rfind(b'\x4c\xdf')
    if k < 0 or k + 4 > len(game) or game[k:k + 2] != b'\x4c\xdf':
        return
    e, ge = int.from_bytes(code[k + 2:k + 4], 'big'), int.from_bytes(game[k + 2:k + 4], 'big')
    if ge != e | 0x0008:
        return
    code[6:8] = g.to_bytes(2, 'big')
    code[k + 2:k + 4] = ge.to_bytes(2, 'big')
    mod['code'], mod['d3'] = bytes(code), True


def compare(mod, seg, start, gmap):
    save_d3(mod, seg[start:start + len(mod['code'])])
    code = mod['code']
    game = seg[start:start + len(code)]
    mask = set()
    for name, offs in mod['refs']:
        for o in offs:
            mask |= {o, o + 1}
            op = int.from_bytes(code[o - 2:o], 'big')
            if PC_TO_A5.get(op) == int.from_bytes(game[o - 2:o], 'big'):
                mask |= {o - 2, o - 1}
    for o in mod['globals']:
        mask |= {o, o + 1}
        if o + 2 > len(game):
            continue
        u = struct.unpack('>h', code[o:o + 2])[0]
        g = struct.unpack('>h', game[o:o + 2])[0]
        # LEA d(A5),An can take an address inside or just past a global (the end of a
        # set for %_DIFF), which need not be the start of one: leave it out of the map
        if int.from_bytes(code[o - 2:o], 'big') & 0xF1FF != 0x41ED:
            gmap.setdefault(u, set()).add(g)
    diffs = [k for k in range(len(code))
             if k not in mask and (k >= len(game) or code[k] != game[k])]
    mod['mask'] = mask
    return diffs, len(mask) // 2


VERBOSE = False
SEGNO = 4


def show(mod, seg, start, diffs, mask):
    code, game = mod['code'], seg[start:start + len(mod['code'])]
    rows = sorted({k & ~15 for k in diffs})
    for r in rows:
        a = ' '.join('....' if {k, k + 1} <= mask else code[k:k + 2].hex()
                     for k in range(r, min(r + 16, len(code)), 2))
        b = ' '.join(game[k:k + 2].hex() for k in range(r, min(r + 16, len(code)), 2))
        print('      +%03x  %-40s | %s' % (r, a, b))


def main():
    global VERBOSE, SEGNO
    aliases, places = {}, {}
    while sys.argv[1].startswith('-'):
        if sys.argv[1] == '-v':
            VERBOSE = True
        elif sys.argv[1] == '--alias':
            new, old = sys.argv[2].upper().split('=')
            aliases[new] = old
            del sys.argv[2]
        elif sys.argv[1] == '--at':     # a module the source gives no offset for: the
            name, off = sys.argv[2].upper().split('=')   # main program, NAME=0xOFFSET
            places[name[:8]] = int(off, 16)
            del sys.argv[2]
        del sys.argv[1]
    image, unit, segfile, srcfile = sys.argv[1:5]
    d = open(image, 'rb').read()
    seg = open(segfile, 'rb').read()
    segno = int(re.search(r'CODE_(\d+)', segfile).group(1))
    SEGNO = segno
    src_text = open(srcfile).read()
    offs = game_offsets(src_text, segno)
    for new, old in aliases.items():
        if old in offs or old[:8] in offs:   # names that are not routines here are skipped
            offs[new[:8]] = offs[old] if old in offs else offs[old[:8]]
    # A name renamed in the test (--alias) leaves its 8-letter prefix to the one routine
    # of that prefix that kept its name: give the prefix that routine's offset
    full = game_offsets_full(src_text, segno)
    for prefix in {k[:8] for k in full}:
        if prefix in offs:
            continue
        kept = [k for k in full if k[:8] == prefix and k not in aliases.values()]
        if len(kept) == 1:
            offs[prefix] = full[kept[0]]
    offs.update(places)
    copies = modules(d, unit)
    if len(sys.argv) > 5:
        before = open(sys.argv[5], 'rb').read()
        copies = [(h, m) for h, m in copies if h >= len(before) or d[h:h + 512] != before[h:h + 512]]
    if not copies:
        sys.exit('no new object code for unit %s in %s' % (unit, image))
    for h, mods in copies:
        report(h, mods, seg, offs, unit, len(copies))


def report(h, mods, seg, offs, unit, ncopies):
    print('unit %s at image offset 0x%x, %d procedures (%d candidate copies)'
          % (unit, h, len(mods), ncopies))
    gmap, same = {}, 0
    for mod in mods:
        start = offs.get(mod['name'][:8])
        if start is None:
            print('  %-9s %4d bytes  no game offset known' % (mod['name'], len(mod['code'])))
            continue
        mine = {}
        diffs, masked = compare(mod, seg, start, mine)
        if not diffs:   # a procedure that differs elsewhere may be misaligned: skip it
            for u, g in mine.items():
                gmap.setdefault(u, set()).update(g)
        same += not diffs
        print('  %-9s %d:0x%04x %4d bytes  %s  (%d linker fields masked%s)'
              % (mod['name'], SEGNO, start, len(mod['code']),
                 'identical' if not diffs else '%d bytes differ, first at +0x%x'
                 % (len(diffs), diffs[0]), masked,
                 (', %d parameter-copy TST.B removed' % mod['probes'] if mod['probes'] else '')
                 + (', D3 added to the saved registers' if mod.get('d3') else '')))
        if VERBOSE and diffs:
            show(mod, seg, start, diffs, mod['mask'])
    bad = {u: g for u, g in gmap.items() if len(g) > 1}
    print('%d of %d procedures identical; %d unit globals in them, %s'
          % (same, len(mods), len(gmap),
             'each meets one game offset' if not bad else 'inconsistent: %r' % bad))


if __name__ == '__main__':
    main()
