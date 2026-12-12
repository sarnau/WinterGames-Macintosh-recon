#!/usr/bin/env python3
"""Reproduce the copy-protection's jump-table decryption (CODE 17886 @ 0x286/0x82a).

At runtime, after the disk check passes, CODE 17886:
  1. GetResource('CODE', 23210). If its size is odd, it holds 8 bytes that overwrite
     the first jump-table entry, followed by the real JT length (long at offset 8).
  2. BlockMoves those 8 bytes to A5+CurJTOffset.
  3. XOR-decrypts the jump table in place (32-bit words) with key 0x99ED6A4B and
     the generator below (additive constant 0x1A2B3C4D).
The loader CODE 21494 uses the same generator on bytes (constant 0x5A6B7C8D) to decrypt
CODE 17886 itself with key 0x99ED6AA0; that call is NOPed out in the 4am crack because
CODE 17886 is stored already decrypted.

Usage: decrypt_jt.py <CODE_dir> <out CODE0.bin>
"""
import os, struct, sys


def keystream(key, const):
    d1 = key & 0xFFFFFFFF
    while True:
        d2 = ((d1 << 16) | (d1 >> 16)) & 0xFFFFFFFF
        d3 = ((d1 << 16) | (d1 >> 16)) & 0xFFFF0000
        d1 = ((d1 + d2) & 0xFFFF) + d3
        d1 &= 0xFFFFFFFF
        d1 = ((d1 << 16) | (d1 >> 16)) & 0xFFFFFFFF
        d1 = (d1 + const) & 0xFFFFFFFF
        yield d1


def decrypt_long(data, key, const):
    out = bytearray(data)
    ks = keystream(key, const)
    for i in range(0, len(out) - len(out) % 4, 4):
        w = struct.unpack('>I', out[i:i + 4])[0] ^ next(ks)
        out[i:i + 4] = struct.pack('>I', w)
    return bytes(out)


def decrypt_byte(data, key, const):
    ks = keystream(key, const)
    return bytes(b ^ (next(ks) & 0xFF) for b in data)


if __name__ == '__main__':
    cd, out = sys.argv[1], sys.argv[2]
    c0 = open(os.path.join(cd, '0.bin'), 'rb').read()
    k = open(os.path.join(cd, '23210.bin'), 'rb').read()
    jtlen = struct.unpack('>I', c0[8:12])[0]
    jt = bytearray(c0[16:16 + jtlen])
    if len(k) & 1:
        jt[0:8] = k[0:8]
        jtlen = struct.unpack('>I', k[8:12])[0]
    dec = decrypt_long(bytes(jt[:jtlen]), 0x99ED6A4B, 0x1A2B3C4D)
    open(out, 'wb').write(c0[:16] + dec + c0[16 + jtlen:])
    ok = 0
    for i in range(jtlen // 8):
        off, mv, seg, trap = struct.unpack('>HHHH', dec[i * 8:i * 8 + 8])
        ok += (mv == 0x3F3C and trap == 0xA9F0)
    print(f'{ok}/{jtlen // 8} entries are valid LoadSeg stubs')
