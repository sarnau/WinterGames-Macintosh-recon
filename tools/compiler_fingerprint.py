#!/usr/bin/env python3
"""Compare the Pascal runtime in Winter Games' CODE 1 with code from other programs.

usage: compiler_fingerprint.py CODE_1.bin symbols.json NAME=code.bin [NAME=code.bin ...]

For every CODE 1 routine between the glue (0xd4) and the game's own code (0x684), prints
whether its bytes occur whole in each comparison file, or else the longest matching
prefix. Used with CODE 1 of ResEdit (built with the Lisa Workshop) and of the Lightspeed
Pascal 1.0 application, extracted with mfs_extract.py and rsrc.py (see docs/architecture.md).
"""
import json
import sys


def main():
    c1 = open(sys.argv[1], 'rb').read()
    sy = {k: v[0] if isinstance(v, list) else v       # [name, MacsBug name] -> name
          for k, v in json.load(open(sys.argv[2])).items()}
    others = [(a.split('=', 1)[0], open(a.split('=', 1)[1], 'rb').read()) for a in sys.argv[3:]]
    pts = sorted((int(k[2:], 16), v) for k, v in sy.items() if k.startswith('1:'))
    print(f'{"off":4} {"routine":16} ' + ' '.join(f'{n:>12}' for n, _ in others))
    for (a, name), (b, _) in zip(pts, pts[1:]):
        if a < 0xd4 or a >= 0x684:
            continue
        body = c1[a:b]
        cols = []
        for _, o in others:
            if body in o:
                cols.append('whole')
            else:
                k = max((n for n in range(len(body), 3, -1) if body[:n] in o), default=0)
                cols.append(f'{k}/{len(body)}')
        print(f'{a:04x} {name:16} ' + ' '.join(f'{c:>12}' for c in cols))


if __name__ == '__main__':
    main()
