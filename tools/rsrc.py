#!/usr/bin/env python3
"""Minimal Macintosh resource fork parser + dumper.

Usage: rsrc.py <file.rsrc> <out_dir>   -> writes <TYPE>/<id>[_name].bin and index.json
"""
import json, os, struct, sys


def parse(data):
    doff, moff, dlen, mlen = struct.unpack('>IIII', data[:16])
    m = data[moff:moff + mlen]
    attrs, tlo, nlo = struct.unpack('>HHH', m[22:28])
    ntypes = struct.unpack('>H', m[28:30])[0] + 1 if tlo + 2 <= len(m) else 0
    res = []
    for t in range(ntypes):
        rtype, cnt, rlo = struct.unpack('>4sHH', m[tlo + 2 + t * 8:tlo + 2 + t * 8 + 8])
        for i in range(cnt + 1):
            e = m[tlo + rlo + i * 12:tlo + rlo + i * 12 + 12]
            rid, noff, a_off = struct.unpack('>hHI', e[:8])
            rattr = a_off >> 24
            off = a_off & 0xFFFFFF
            name = None
            if noff != 0xFFFF:
                p = nlo + noff
                name = m[p + 1:p + 1 + m[p]].decode('mac_roman')
            ln = struct.unpack('>I', data[doff + off:doff + off + 4])[0]
            body = data[doff + off + 4:doff + off + 4 + ln]
            res.append(dict(type=rtype.decode('mac_roman'), id=rid, name=name,
                            attrs=rattr, size=ln, data=body))
    return res


def safe(s):
    return ''.join(c if c.isalnum() or c in '-_.#' else '_' for c in s)


if __name__ == '__main__':
    src, out = sys.argv[1], sys.argv[2]
    rs = parse(open(src, 'rb').read())
    os.makedirs(out, exist_ok=True)
    idx = []
    for r in rs:
        d = os.path.join(out, safe(r['type']))
        os.makedirs(d, exist_ok=True)
        fn = f"{r['id']}" + (f"_{safe(r['name'])}" if r['name'] else '') + '.bin'
        open(os.path.join(d, fn), 'wb').write(r['data'])
        idx.append({k: v for k, v in r.items() if k != 'data'} | {'file': f"{safe(r['type'])}/{fn}"})
    json.dump(idx, open(os.path.join(out, 'index.json'), 'w'), indent=1)
    for r in idx:
        print(f"  {r['type']!r:8} {r['id']:6} {r['size']:6} {r['name'] or ''}")
