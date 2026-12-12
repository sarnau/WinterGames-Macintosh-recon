#!/usr/bin/env python3
"""Render monochrome PICT v1 pictures (bitmap opcodes only) to PNG.

Usage: pict.py <in.pict> <out.png> [--skip512]
"""
import struct, sys
from PIL import Image


def unpackbits(src, pos, n):
    out = bytearray()
    while len(out) < n:
        c = src[pos]; pos += 1
        if c < 128:
            out += src[pos:pos + c + 1]; pos += c + 1
        elif c > 128:
            out += bytes([src[pos]]) * (257 - c); pos += 1
    return bytes(out[:n]), pos


def rect(d, p):
    return struct.unpack('>hhhh', d[p:p + 8]), p + 8


def render(d):
    """Returns (PIL image, list of opcode names seen, unknown opcodes)."""
    size = struct.unpack('>H', d[:2])[0]
    (ft, fl, fb, fr), p = rect(d, 2)
    img = Image.new('1', (fr - fl, fb - ft), 1)
    ops, unknown = [], []
    while p < len(d):
        op = d[p]; p += 1
        if op == 0xFF:
            ops.append('End'); break
        elif op == 0x00:
            continue
        elif op == 0x11:
            p += 1; ops.append('Version')
        elif op == 0x01:
            rl = struct.unpack('>H', d[p:p + 2])[0]; p += rl; ops.append('ClipRgn')
        elif op == 0xA0:
            p += 2; ops.append('ShortComment')
        elif op == 0xA1:
            kind, ln = struct.unpack('>hH', d[p:p + 4]); p += 4 + ln; ops.append('LongComment')
        elif op in (0x90, 0x91, 0x98, 0x99):
            rb = struct.unpack('>H', d[p:p + 2])[0] & 0x3FFF; p += 2
            (bt, bl, bb, br), p = rect(d, p)
            (st, sl, sb, sr), p = rect(d, p)
            (dt, dl, db, dr), p = rect(d, p)
            p += 2  # mode
            if op in (0x91, 0x99):
                rl = struct.unpack('>H', d[p:p + 2])[0]; p += rl
            rows = bb - bt
            buf = bytearray()
            for _ in range(rows):
                if op in (0x98, 0x99) and rb >= 8:
                    if rb > 250:
                        bc = struct.unpack('>H', d[p:p + 2])[0]; p += 2
                    else:
                        bc = d[p]; p += 1
                    row, _ = unpackbits(d, p, rb); p += bc
                else:
                    row = d[p:p + rb]; p += rb
                buf += row
            w = rb * 8
            bm = Image.frombytes('1', (w, rows), bytes(buf), 'raw', '1;I')
            bm = bm.crop((sl - bl, st - bt, sr - bl, sb - bt))
            if (dr - dl, db - dt) != bm.size:
                bm = bm.resize((dr - dl, db - dt))
            img.paste(bm, (dl - fl, dt - ft))
            ops.append({0x90: 'BitsRect', 0x91: 'BitsRgn', 0x98: 'PackBitsRect', 0x99: 'PackBitsRgn'}[op])
        else:
            unknown.append((p - 1, hex(op)))
            break
    return img, ops, unknown


if __name__ == '__main__':
    d = open(sys.argv[1], 'rb').read()
    if '--skip512' in sys.argv:
        d = d[512:]
    img, ops, unk = render(d)
    img.save(sys.argv[2])
    print(sys.argv[1], img.size, len(ops), 'ops', 'UNKNOWN:' if unk else '', unk or '')
