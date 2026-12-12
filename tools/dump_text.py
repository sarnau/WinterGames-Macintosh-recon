#!/usr/bin/env python3
"""Dump DLOG/ALRT/DITL/STR /STR# text from extracted resource dirs to a text report.

Usage: dump_text.py <resources_dir> <out.txt>
"""
import glob, os, struct, sys

ITEM = {0: 'user', 4: 'button', 5: 'checkbox', 6: 'radio', 7: 'control', 8: 'statText',
        16: 'editText', 32: 'icon', 64: 'picture'}


def pstr(b, p=0):
    return b[p + 1:p + 1 + b[p]].decode('mac_roman', 'replace')


def ditl(d):
    n = struct.unpack('>h', d[:2])[0] + 1
    p, items = 2, []
    for _ in range(n):
        t, l, b, r = struct.unpack('>hhhh', d[p + 4:p + 12])
        kind = d[p + 12]
        ln = d[p + 13]
        payload = d[p + 14:p + 14 + ln]
        k = ITEM.get(kind & 0x7F, f'type{kind & 0x7F}')
        txt = payload.decode('mac_roman', 'replace') if kind & 0x7F in (4, 5, 6, 8, 16) else (
            f'resID {struct.unpack(">h", payload[:2])[0]}' if ln >= 2 else '')
        items.append(f'    [{k}{" disabled" if kind & 0x80 else ""}] ({l},{t})-({r},{b}) {txt!r}')
        p += 14 + ln + (ln & 1)
    return items


def main(res, out):
    lines = []
    for f in sorted(glob.glob(os.path.join(res, '*', '*', '*.bin'))):
        ev, typ = f.split(os.sep)[-3:-1]
        rid = os.path.basename(f)[:-4]
        d = open(f, 'rb').read()
        if typ in ('DLOG', 'ALRT'):
            t, l, b, r = struct.unpack('>hhhh', d[:8])
            extra = f" title={pstr(d, 20)!r}" if typ == 'DLOG' and len(d) > 20 else ''
            lines.append(f'{ev} {typ} {rid}: rect=({l},{t})-({r},{b}){extra}')
        elif typ == 'DITL':
            lines.append(f'{ev} DITL {rid}:')
            lines += ditl(d)
        elif typ == 'STR_':
            lines.append(f'{ev} STR  {rid}: {pstr(d)!r}')
        elif typ == 'STR#':
            n = struct.unpack('>H', d[:2])[0]
            p, ss = 2, []
            for _ in range(n):
                ss.append(pstr(d, p)); p += 1 + d[p]
            lines.append(f'{ev} STR# {rid}: {ss}')
    open(out, 'w').write('\n'.join(lines) + '\n')


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
