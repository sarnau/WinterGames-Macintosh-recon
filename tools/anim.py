#!/usr/bin/env python3
"""Parse Winter Games (Mac, 1985) sprite/animation resources and render ASer GIFs.

Resource types handled (see docs/animation_formats.md for the full description):
  SPIN  sprite list   : int16 count, count * int16 SPat id      (CODE 5 +0x000, +0x09c)
  ANIN  anim list     : int16 count, count * int16 ASer id      (CODE 5 +0x000, +0x17c)
  ASer  anim series   : u8 flags, u8 delay, int16 last_index, bytes data[last_index+1]
                        (interpreted by CODE 6 +0x03a SetAnim / +0x084 StepAnim)
  VEIN  motion record : 2 axes x 7 Fixed (16.16) longs: accel, vel, vmin, vmax, pos, pmin, pmax
                        (CODE 4 +0x2aa load, CODE 4 +0x886 integrate)
  LIMT  floor polyline: n * (int16 y, int16 x)               (CODE 6 +0x218/+0x254/+0x29e)
  ManT  Opening only  : signed bytes, X step per ASer cursor  (CODE 18 +0x1a0, +0x41a)
  Sect  Biathlon only : int16 last_index, int16 section type[] (CODE 15 +0x020, +0x864)
  Part/Trak/Sled (BobSled) are dumped raw (word arrays) only.

Usage: python3 -I tools/anim.py [<WinterGames root>]
Writes extracted/anim/<File>.json and extracted/anim/<File>_ASer_<id>.gif.
"""
import json, os, struct, sys
from collections import Counter

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import spat  # noqa: E402  (tools/spat.py, SPat decoder)
from PIL import Image, ImageDraw  # noqa: E402

FILES = ['Opening', 'HotDog', 'Biathlon', 'Skate', 'SkiJump', 'BobSled']
SECT_TYPES = {0: 'flat', 1: 'up', 2: 'down', 3: 'shoot'}
TICK_MS = 1000.0 / 60.0


def s8(b):
    return b - 256 if b > 127 else b


# ---------------------------------------------------------------- parsers
def parse_idlist(d):
    n = struct.unpack('>h', d[:2])[0]
    ids = list(struct.unpack('>%dh' % n, d[2:2 + 2 * n]))
    return dict(count=n, ids=ids, trailing_bytes=len(d) - 2 - 2 * n)


def parse_aser(d):
    flags, delay, last = struct.unpack('>BBh', d[:4])
    data = d[4:4 + last + 1]
    pair = bool(flags & 0x80)
    f = dict(forward=bool(flags & 1), backward=bool(flags & 2), wrap=bool(flags & 4),
             pingpong=bool(flags & 8), pairs=pair, other=flags & 0x70)
    # annotated listing of the data bytes
    items, i = [], 0
    while i < len(data):
        v = s8(data[i])
        if v < 0:
            items.append(dict(index=i, op='jump', rel=v, target=i + v))
            i += 1
        elif pair:
            dur = s8(data[i + 1]) if i + 1 < len(data) else None
            items.append(dict(index=i, frame=v, ticks=dur))
            i += 2
        else:
            items.append(dict(index=i, frame=v, ticks=delay))
            i += 1
    return dict(flags=flags, flags_decoded=f, delay_ticks=delay, last_index=last,
                data_hex=data.hex(), items=items, trailing_bytes=len(d) - 4 - len(data))


VEIN_FIELDS = ['accel', 'vel', 'vmin', 'vmax', 'pos', 'pmin', 'pmax']


def parse_vein(d):
    v = struct.unpack('>14i', d[:56])
    out = {}
    for ax, base in (('x', 0), ('y', 7)):
        out[ax] = {k: dict(raw=v[base + i], value=v[base + i] / 65536.0)
                   for i, k in enumerate(VEIN_FIELDS)}
    return out


def parse_limt(d):
    pts = [dict(y=y, x=x) for y, x in struct.iter_unpack('>hh', d[:len(d) // 4 * 4])]
    return dict(points=pts)


def parse_mant(d):
    return dict(bytes_signed=[s8(b) for b in d], used_bytes=24,
                note='CODE 18 copies only the first 24 bytes (6 longs) to block+474; '
                     'X -= ManT[old_cursor] each time the main actor\'s ASer cursor changes')


def parse_sect(d):
    last = struct.unpack('>h', d[:2])[0]
    types = list(struct.unpack('>%dh' % (last + 1), d[2:2 + 2 * (last + 1)]))
    return dict(last_index=last, sections=[SECT_TYPES.get(t, t) for t in types], raw=types)


def parse_raw(d):
    return dict(size=len(d), hex=d.hex(),
                words=list(struct.unpack('>%dh' % (len(d) // 2), d[:len(d) // 2 * 2])))


PARSERS = dict(SPIN=parse_idlist, ANIN=parse_idlist, ASer=parse_aser, VEIN=parse_vein,
               LIMT=parse_limt, ManT=parse_mant, Sect=parse_sect,
               Part=parse_raw, Trak=parse_raw, Sled=parse_raw)


# ---------------------------------------------------------------- ASer simulation
def simulate(d, loops=2, max_frames=400):
    """Replays CODE 6 +0x084 (StepAnim). Returns [(cursor, frame_index, ticks)].

    Negative data bytes are relative jumps taken when the cursor lands on them.
    The engine itself loops on them forever; the event code 'releases' them by
    stepping the cursor to marker+1 (e.g. CODE 15 +0xab6). Here every marker is
    taken `loops` times and then released, so the GIF shows the whole series.
    Series without the forward/backward flag are driven by event code (cursor set
    directly); they are shown entry by entry.
    """
    flags, delay, last = struct.unpack('>BBh', d[:4])
    data = d[4:4 + last + 1]
    pair = bool(flags & 0x80)
    step = 2 if pair else 1

    def at(i):
        return s8(data[i]) if 0 <= i < len(data) else 0

    def ticks(i):
        return at(i + 1) if pair else delay

    if not flags & 3:  # manual / static
        out, i = [], 0
        while i <= last:
            if at(i) < 0:
                i += 1
                continue
            out.append((i, at(i), max(ticks(i), 8)))
            i += step
        return out, 'manual'

    cur, fl = 0, flags
    taken = Counter()
    out = [(0, at(0), ticks(0))]
    seen = set()
    while len(out) < max_frames:
        state = (cur, fl, tuple(sorted(taken.items())))
        if state in seen:
            return out, 'cycle'
        seen.add(state)
        n = cur + step if fl & 1 else cur - step
        while True:
            if n < 0 or n > last:
                if fl & 4:
                    n = last if n < 0 else 0
                elif fl & 8:
                    fl ^= 3
                    n = step if n < 0 else last - step
                else:
                    return out, 'hold'
            if at(n) < 0:
                if taken[n] < loops:
                    taken[n] += 1
                    n += at(n)
                    break
                n += 1  # released by game code
                continue
            break
        cur = n
        out.append((cur, at(cur), ticks(cur)))
    return out, 'truncated'


# ---------------------------------------------------------------- rendering
def render_gif(seq, spin_ids, spr, path, scale=2):
    used = []
    for _, fi, t in seq:
        sid = spin_ids[fi] if 0 <= fi < len(spin_ids) else spin_ids[0]  # engine clamps to 0
        used.append((sid, t))
    boxes = []
    for sid, _ in used:
        if sid in spr:
            img, info = spr[sid]
            boxes.append((info['hot_x'], info['hot_y'], info['hot_x'] + img.width,
                          info['hot_y'] + img.height))
    if not boxes:
        return False
    x0 = min(b[0] for b in boxes) - 4
    y0 = min(b[1] for b in boxes) - 4
    x1 = max(b[2] for b in boxes) + 4
    y1 = max(b[3] for b in boxes) + 4
    frames, durs = [], []
    for sid, t in used:
        canvas = Image.new('RGBA', (x1 - x0, y1 - y0), (200, 210, 220, 255))
        if sid in spr:
            img, info = spr[sid]
            canvas.alpha_composite(img, (info['hot_x'] - x0, info['hot_y'] - y0))
        dr = ImageDraw.Draw(canvas)
        ox, oy = -x0, -y0  # anchor = object position (hotspot origin)
        dr.point([(ox, oy), (ox - 1, oy), (ox + 1, oy), (ox, oy - 1), (ox, oy + 1)],
                 fill=(220, 0, 0, 255))
        canvas = canvas.resize((canvas.width * scale, canvas.height * scale), Image.NEAREST)
        frames.append(canvas.convert('RGB').convert('P', palette=Image.ADAPTIVE, colors=8))
        durs.append(max(20, int(round(max(t, 1) * TICK_MS / 10.0)) * 10))
    frames[0].save(path, save_all=True, append_images=frames[1:], duration=durs,
                   loop=0, disposal=2)
    return True


# ---------------------------------------------------------------- main
def main(root):
    res = os.path.join(root, 'extracted', 'resources')
    outd = os.path.join(root, 'extracted', 'anim')
    os.makedirs(outd, exist_ok=True)
    for fname in FILES:
        rdir = os.path.join(res, fname)
        index = json.load(open(os.path.join(rdir, 'index.json')))
        raw, out = {}, {}
        spr = {}
        for e in index:
            d = open(os.path.join(rdir, e['file']), 'rb').read()
            if e['type'] == 'SPat':
                img, info = spat.decode(d)
                spr[e['id']] = (img, info)
                continue
            if e['type'] not in PARSERS:
                continue
            raw[(e['type'], e['id'])] = d
            rec = dict(id=e['id'], name=e['name'], size=len(d))
            rec.update(PARSERS[e['type']](d))
            out.setdefault(e['type'], {})[str(e['id'])] = rec
        for t in out:
            out[t] = dict(sorted(out[t].items(), key=lambda kv: int(kv[0])))
        # cross references
        for rec in out.get('SPIN', {}).values():
            rec['missing_SPat'] = [i for i in rec['ids'] if i not in spr]
            rec['sprites'] = [dict(index=k, SPat=i, hot_x=spr[i][1]['hot_x'],
                                   hot_y=spr[i][1]['hot_y'], width=spr[i][1]['width'],
                                   height=spr[i][1]['height'], has_mask=spr[i][1]['has_mask'])
                              for k, i in enumerate(rec['ids']) if i in spr]
        asers = out.get('ASer', {})
        for rec in out.get('ANIN', {}).values():
            rec['missing_ASer'] = [i for i in rec['ids'] if str(i) not in asers]
        # the event loader (CODE 5 +0x1a6) loads SPIN/ANIN with the same id (event base id)
        spin_id = None
        if out.get('ANIN'):
            spin_id = next(iter(out['ANIN']))
        elif out.get('SPIN'):
            spin_id = next(iter(out['SPIN']))
        spin_ids = out['SPIN'][spin_id]['ids'] if spin_id and spin_id in out.get('SPIN', {}) else []
        anin = out['ANIN'][spin_id]['ids'] if spin_id in out.get('ANIN', {}) else []
        for sid, rec in asers.items():
            rec['anin_indices'] = [k for k, a in enumerate(anin) if str(a) == sid]
            for it in rec['items']:
                if 'frame' in it:
                    fi = it['frame']
                    it['SPat'] = spin_ids[fi] if 0 <= fi < len(spin_ids) else None
            seq, how = simulate(raw[('ASer', int(sid))])
            rec['playback'] = dict(end=how, spin_list=int(spin_id) if spin_id else None,
                                   frames=[dict(cursor=c, frame=f,
                                                SPat=spin_ids[f] if 0 <= f < len(spin_ids) else None,
                                                ticks=t) for c, f, t in seq])
            gif = os.path.join(outd, '%s_ASer_%s.gif' % (fname, sid))
            if spin_ids and render_gif(seq, spin_ids, spr, gif):
                rec['gif'] = os.path.basename(gif)
        with open(os.path.join(outd, fname + '.json'), 'w') as f:
            json.dump(out, f, indent=1)
        print(fname, {t: len(v) for t, v in out.items()})


if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else os.path.dirname(HERE))
