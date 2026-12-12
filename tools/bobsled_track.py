#!/usr/bin/env python3
"""Decode the Winter Games (Mac) bobsled track: Trak/Part/Sled resources plus
the mini-map path table embedded in CODE 8 at 0xfe..0x195, and render the
map path the game animates (the moving dot) on top of Bobsled.png.

Usage: python3 -I tools/bobsled_track.py <WinterGames-root>
Writes extracted/events/bobsled.json and extracted/events/bobsled_track.png
"""
import json, os, struct, sys

root = sys.argv[1] if len(sys.argv) > 1 else '.'
R = os.path.join(root, 'extracted', 'resources')
OUT = os.path.join(root, 'extracted', 'events')


def rd(*p):
    with open(os.path.join(R, *p), 'rb') as f:
        return f.read()


def s8(b):
    return b - 256 if b > 127 else b


trak = rd('BobSled', 'Trak', '500.bin')
parts = {i: rd('BobSled', 'Part', f'{500 + i}.bin') for i in range(5)}
sled = rd('BobSled', 'Sled', '500.bin')
code8 = rd('WinterGames', 'CODE', '8.bin')[4:]  # addresses relative to code start

PART_NAMES = {0: 'finish straight', 1: 'straight', 2: 'straight (alt. scenery)',
              3: 'curve (+ severity)', 4: 'curve (- severity)'}

# Part records: 4 bytes = background piece A, background piece B, severity, unused
part_tbl = {}
for t, d in parts.items():
    part_tbl[t] = [dict(picA=d[i], picB=d[i + 1], severity=s8(d[i + 2]), b3=d[i + 3])
                   for i in range(0, len(d), 4)]

# Segment frame-sequencing parameters, CODE 8:0x66e
def seg_params(t):
    last, ls, le = 20, 0, 20
    if t == 0:
        last = 7
    elif t == 2:
        last = 7
    elif t == 1:
        ls, le, last = 0, 3, 3
    elif t in (3, 4):
        ls, le, last = 5, 8, 9
    return last, ls, le


def seg_frames(t, n):
    """Replay CODE 8:0x816 frame advance; returns list of frame indices."""
    last, ls, le = seg_params(t)
    f, cnt, seq = 0, n, [0]
    while True:
        if f == le and cnt > 0:
            f = ls; cnt -= 1
        else:
            f += 1
        if f == ls and cnt == 0:
            f = le + 1
        if f > last:
            return seq
        seq.append(f)


segments = []
pos = 0
for i in range(0, len(trak), 2):
    t, n = trak[i], trak[i + 1]
    frames = seg_frames(t, n)
    sev = [part_tbl[t][f]['severity'] for f in frames]
    last, ls, le = seg_params(t)
    mapsteps = (last + 1) + (n - 1) * (le - ls + 1)  # CODE 8:0x6fe
    segments.append(dict(index=i // 2, part=t, kind=PART_NAMES[t], repeat=n,
                         start=pos, length=len(frames), frames=frames,
                         severity=sev, max_severity=max(sev, key=abs),
                         map_steps=mapsteps))
    pos += len(frames)

sled_hdr = struct.unpack('>hh', sled[:4])
sled_tbl = [dict(index=k, dx=s8(sled[4 + 4 * k]), dy=sled[5 + 4 * k], frame=sled[6 + 4 * k],
                 steer_gain=sled[7 + 4 * k]) for k in range((len(sled) - 4) // 4)]

# ---- mini-map path (CODE 8:0x20 / 0x78) ----
tbl = struct.unpack('>76H', code8[0xfe:0xfe + 152])


def s16(v):
    v &= 0xffff
    return v - 0x10000 if v & 0x8000 else v


ptr = 0
pts = []
for seg in segments:
    curve = seg['part'] in (3, 4)
    n = max(seg['map_steps'], 1)
    x0, y0, w2, w3 = (tbl[ptr + k] if ptr + k < len(tbl) else 0 for k in range(4))
    x, y = x0, y0
    if not curve:                                   # CODE 8:0x38 (divs: truncate)
        dx = int(s16(w2 - x0) / n)
        dy = int(s16(w3 - y0) / n)
        ptr += 2
        for _ in range(seg['length']):
            pts.append((x >> 7, y >> 7))
            x = (x + dx) & 0xffff; y = (y + dy) & 0xffff
        seg['map'] = dict(type='line', start=(x0 / 128, y0 / 128), end=(w2 / 128, w3 / 128))
    else:                                           # CODE 8:0x4c, Minsky circle at 0xda
        ptr += 4
        cx = ((s16(w2) >> 1) & ~127) + x0
        cy = ((s16(w2 << 8) >> 1) & ~127) + y0
        k = s16(w3)
        for _ in range(seg['length']):
            pts.append((x >> 7, y >> 7))
            x = (x + ((s16(cy - y) * k) >> 7)) & 0xffff
            y = (y + ((s16(x - cx) * k) >> 7)) & 0xffff
        seg['map'] = dict(type='arc', start=(x0 / 128, y0 / 128),
                          centre=((cx & 0xffff) / 128, (cy & 0xffff) / 128), step=k)

out = dict(
    note='Decoded by tools/bobsled_track.py; see docs/events.md (Bobsled).',
    track_length_frames=pos,
    segments=[{k: v for k, v in s.items() if k != 'frames'} | {'frames': s['frames']}
              for s in segments],
    part_records=part_tbl,
    sled_header=dict(centre_index=sled_hdr[0], max_index=sled_hdr[1]),
    sled_table=sled_tbl,
    map_path_words=list(tbl),
)
os.makedirs(OUT, exist_ok=True)
with open(os.path.join(OUT, 'bobsled.json'), 'w') as f:
    json.dump(out, f, indent=1, default=list)

try:
    from PIL import Image, ImageDraw
    bg = Image.open(os.path.join(root, 'extracted', 'images', 'screens', 'Bobsled.png')).convert('RGB')
    im = bg.resize((bg.width * 2, bg.height * 2), Image.NEAREST)
    dr = ImageDraw.Draw(im)
    colours = {0: (0, 160, 0), 1: (0, 90, 255), 2: (0, 200, 200), 3: (230, 0, 0), 4: (255, 140, 0)}
    i = 0
    for seg in segments:
        for _ in range(seg['length']):
            x, y = pts[i]; i += 1
            dr.rectangle([2 * x - 1, 2 * y - 1, 2 * x + 1, 2 * y + 1], fill=colours[seg['part']])
        x, y = pts[i - 1]
        dr.text((2 * x + 4, 2 * y - 4), str(seg['index']), fill=(200, 0, 200))
    im.save(os.path.join(OUT, 'bobsled_track.png'))
except ImportError:
    pass

for s in segments:
    print(f"{s['index']:2d} part {s['part']} {s['kind']:24s} rep {s['repeat']} len {s['length']:3d} "
          f"start {s['start']:4d} sev {s['max_severity']:+d} map {s['map']}")
print('total frames', pos, 'map words used', ptr, 'of', len(tbl))
