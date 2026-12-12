#!/usr/bin/env python3
"""Decode Winter Games 'SPat' sprite resources to transparent PNGs.

SPat layout (big-endian):
  int16  hot_x       offset added to the sprite position (usually negative)
  int16  hot_y
  uint16 flags_width bit15 = PackBits compressed, low bits = width in 16-bit words
  uint16 height      rows
  data: image plane (rowbytes*height) followed by mask plane, both PackBits
        compressed as one continuous stream when bit15 is set.
        Some uncompressed sprites carry only the image plane (no mask).

Usage: spat.py <resources_dir> <out_dir>
  Walks <resources_dir>/<Event>/SPat/*.bin, writes <out_dir>/<Event>/<id>.png,
  a per-event contact sheet, and sprites.json with header info.
"""
import glob, json, os, struct, sys
from PIL import Image, ImageDraw


def unpackbits(src, pos, n):
    out = bytearray()
    while len(out) < n and pos < len(src):
        c = src[pos]; pos += 1
        if c < 128:
            out += src[pos:pos + c + 1]; pos += c + 1
        elif c > 128:
            out += bytes([src[pos]]) * (257 - c); pos += 1
    return bytes(out[:n]), pos


def decode(d):
    hx, hy, fw, h = struct.unpack('>hhHH', d[:8])
    packed = bool(fw & 0x8000)
    rb = (fw & 0x7FFF) * 2
    n = rb * h
    if packed:
        planes, end = unpackbits(d, 8, 2 * n)
    else:
        planes, end = d[8:8 + 2 * n], min(len(d), 8 + 2 * n)
    img, mask = planes[:n], planes[n:2 * n]
    has_mask = len(mask) == n
    if not has_mask:  # single-plane sprite (drawn OR/XOR): set bits = black, rest transparent
        mask = img
    w = rb * 8
    out = Image.new('RGBA', (w, h), (0, 0, 0, 0))
    px = out.load()
    for y in range(h):
        for x in range(w):
            i = y * rb + x // 8
            bit = 7 - (x % 8)
            on = (img[i] >> bit) & 1 if i < len(img) else 0
            m = (mask[i] >> bit) & 1 if i < len(mask) else 1
            if m or on:
                px[x, y] = (0, 0, 0, 255) if on else (255, 255, 255, 255)
    info = dict(hot_x=hx, hot_y=hy, packed=packed, has_mask=has_mask, width=w, height=h,
                size=len(d), consumed=end)
    return out, info


def main(res_dir, out_dir):
    allinfo = {}
    for ev in sorted(glob.glob(os.path.join(res_dir, '*', 'SPat'))):
        event = os.path.basename(os.path.dirname(ev))
        od = os.path.join(out_dir, event)
        os.makedirs(od, exist_ok=True)
        tiles = []
        for f in sorted(glob.glob(os.path.join(ev, '*.bin')),
                        key=lambda p: int(os.path.basename(p).split('_')[0].split('.')[0])):
            rid = os.path.basename(f).split('.')[0]
            img, info = decode(open(f, 'rb').read())
            img.save(os.path.join(od, f'{rid}.png'))
            allinfo.setdefault(event, {})[rid] = info
            tiles.append((rid, img))
        # contact sheet, sprites scaled 2x on a light grey background
        cols, cw = 8, max(t[1].width for t in tiles) * 2 + 8
        ch = max(t[1].height for t in tiles) * 2 + 20
        rows = (len(tiles) + cols - 1) // cols
        sheet = Image.new('RGB', (cols * cw, rows * ch), (200, 210, 220))
        dr = ImageDraw.Draw(sheet)
        for i, (rid, img) in enumerate(tiles):
            x, y = (i % cols) * cw, (i // cols) * ch
            big = img.resize((img.width * 2, img.height * 2), Image.NEAREST)
            sheet.paste(big, (x + 4, y + 4), big)
            dr.text((x + 4, y + ch - 14), rid, fill=(160, 0, 0))
        sheet.save(os.path.join(out_dir, f'sheet_{event}.png'))
        print(event, len(tiles), 'sprites')
    json.dump(allinfo, open(os.path.join(out_dir, 'sprites.json'), 'w'), indent=1)


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
