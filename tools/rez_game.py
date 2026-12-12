#!/usr/bin/env python3
"""Build the game's resource forks from their Rez sources and compare them with the game.

Every resource of the eight game files except the code is written in Rez, Apple's resource
language, in docs/source/resources/<File>.r, with the templates of WinterGamesTypes.r and
Apple's own (DLOG, DITL, BNDL, FREF, ICN#). The CODE resources of the application come from
the linker (tools/link_game.py): WinterGames.r reads them from CODE_<n>.bin files.

Apple's Rez (Xcode command-line tools) compiles each source. A resource fork also has an
arrangement that is no resource's content: the order of the types and resources in the map,
the order of the data and of the names, the bytes the Resource Manager left in the header's
reserved area, the map's reserved fields and each entry's handle field. That arrangement is
in tools/link/rsrc_layout.json, as the jump table's order is in tools/link/jumptable.txt.

Usage: python3 -I tools/rez_game.py
  Compiles every source, lays each fork out and compares it with the fork in
  'Winter Games (unprotected).dc42'; the CODE resources are taken from that image.
"""
import json
import struct
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / 'tools'))
import build_unprotected as B       # noqa: E402

SRC = ROOT / 'docs/source/resources'
LAYOUT = ROOT / 'tools/link/rsrc_layout.json'
IMAGE = ROOT / 'Winter Games (unprotected).dc42'


def key(s):
    t, i = s.rsplit(' ', 1)
    return t, int(i)


def parse_fork(data):
    """A resource fork as {(type, id): (attributes, name or None, data)} and its layout."""
    doff, moff, dlen, mlen = struct.unpack('>IIII', data[:16])
    m = data[moff:moff + mlen]
    fattr, tlo, nlo = struct.unpack('>HHH', m[22:28])
    ntypes = (struct.unpack('>H', m[tlo:tlo + 2])[0] + 1) & 0xFFFF
    res, maplist, offs, names = {}, [], [], []
    for t in range(ntypes):
        rtype, cnt, rlo = struct.unpack('>4sHH', m[tlo + 2 + 8 * t:tlo + 10 + 8 * t])
        tn = rtype.decode('mac_roman')
        ents = []
        for i in range(cnt + 1):
            e = m[tlo + rlo + 12 * i:tlo + rlo + 12 * i + 12]
            rid, noff, ao = struct.unpack('>hHI', e[:8])
            name = None
            if noff != 0xFFFF:
                name = bytes(m[nlo + noff + 1:nlo + noff + 1 + m[nlo + noff]])
                names.append((noff, (tn, rid)))
            off = doff + (ao & 0xFFFFFF)
            ln = struct.unpack('>I', data[off:off + 4])[0]
            res[(tn, rid)] = (ao >> 24, name, bytes(data[off + 4:off + 4 + ln]))
            offs.append((off, (tn, rid)))
            ents.append([rid, e[8:12].hex()])
        maplist.append([tn, ents])
    layout = dict(header=data[16:doff].hex(), map_reserved=m[16:22].hex(), attributes=fattr,
                  map=maplist, data=['%s %d' % k for _, k in sorted(offs)],
                  names=['%s %d' % k for _, k in sorted(names)])
    return res, layout


def build_fork(res, lay):
    """Lay resources out as the layout says; the result is the fork as the disk holds it."""
    order = [key(s) for s in lay['data']]
    missing, extra = set(order) - set(res), set(res) - set(order)
    if missing or extra:
        raise SystemExit(f'resources do not match the layout: missing {sorted(missing)}, '
                         f'not in the layout {sorted(extra)}')
    body, off = bytearray(), {}
    for k in order:
        off[k] = len(body)
        body += struct.pack('>I', len(res[k][2])) + res[k][2]
    names, noff = bytearray(), {}
    for k in map(key, lay['names']):
        noff[k] = len(names)
        names += bytes([len(res[k][1])]) + res[k][1]
    named = {k for k, v in res.items() if v[1] is not None}
    if named != set(noff):
        raise SystemExit(f'named resources do not match the layout: {sorted(named ^ set(noff))}')
    tl = bytearray(struct.pack('>H', (len(lay['map']) - 1) & 0xFFFF))
    refs = bytearray()
    for tn, ents in lay['map']:
        tl += struct.pack('>4sHH', tn.encode('mac_roman'), len(ents) - 1,
                          2 + 8 * len(lay['map']) + len(refs))
        for rid, handle in ents:
            attr = res[(tn, rid)][0]
            refs += struct.pack('>hHI', rid, noff.get((tn, rid), 0xFFFF),
                                (attr << 24) | off[(tn, rid)]) + bytes.fromhex(handle)
    hdr_pad = bytes.fromhex(lay['header'])
    doff = 16 + len(hdr_pad)
    tlo = 28
    nlo = tlo + len(tl) + len(refs)
    moff = doff + len(body)
    hdr = struct.pack('>IIII', doff, moff, len(body), nlo + len(names))
    return (hdr + hdr_pad + bytes(body) + hdr + bytes.fromhex(lay['map_reserved'])
            + struct.pack('>HHH', lay['attributes'], tlo, nlo) + bytes(tl) + bytes(refs)
            + bytes(names))


def rez(src, search=()):
    """Compile one Rez source with Apple's Rez; its resources as parse_fork gives them."""
    sdk = subprocess.run(['xcrun', '--show-sdk-path'], capture_output=True, text=True,
                         check=True).stdout.strip()
    with tempfile.TemporaryDirectory() as td:
        out = Path(td) / 'out.rsrc'
        cmd = ['Rez', '-useDF', '-isysroot', sdk, '-i', str(SRC), '-o', str(out)]
        for s in search:
            cmd += ['-s', str(s)]
        p = subprocess.run(cmd + [str(src)], capture_output=True, text=True)
        if p.returncode:
            raise SystemExit(f'Rez failed on {src}:\n{p.stdout}{p.stderr}')
        return parse_fork(out.read_bytes())[0]


def build_forks(codes):
    """Every game file's resource fork, from the sources; codes = {CODE id: data}."""
    layout = json.loads(LAYOUT.read_text())
    with tempfile.TemporaryDirectory() as td:
        for n, d in codes.items():
            (Path(td) / f'CODE_{n}.bin').write_bytes(d)
        return {f: build_fork(rez(SRC / f'{f}.r', [td]), lay) for f, lay in layout.items()}


def image_forks(names, image=IMAGE):
    _, disk, tags = B.dc42_read(image)
    fs = B.MFS(disk, tags)
    return {e['name']: fs.read_fork(e['rstblk'], e['rlglen'])
            for *_, e in fs.entries() if e['name'] in names}


def main():
    layout = json.loads(LAYOUT.read_text())
    game = image_forks(set(layout))
    codes = {rid: v[2] for (t, rid), v in parse_fork(game['WinterGames'])[0].items()
             if t == 'CODE'}
    same = 0
    for f, fork in build_forks(codes).items():
        ok = fork == game[f]
        same += ok
        print(f'{f:12} {len(fork):6} bytes  ' + ('identical' if ok else 'DIFFERS'))
    print(f'{same} of {len(layout)} resource forks identical')
    sys.exit(0 if same == len(layout) else 1)


if __name__ == '__main__':
    main()
