"""Decode Biathlon 'Sect' resource (course map) -> JSON.
Format: int16 last_index, then (last_index+1) int16 section types.
Type 0=flat (bFlat.pic), 1=uphill (bUp.pic), 2=downhill (bDown.pic), 3=shooting range (bShoot.pic).
See CODE 15:0x864-0x8c6."""
import json, struct, sys
src, dst = sys.argv[1], sys.argv[2]
d = open(src, 'rb').read()
last = struct.unpack('>h', d[:2])[0]
types = struct.unpack('>%dh' % (last + 1), d[2:2 + 2 * (last + 1)])
names = {0: 'flat', 1: 'uphill', 2: 'downhill', 3: 'shooting'}
pics = {0: 'bFlat.pic', 1: 'bUp.pic', 2: 'bDown.pic', 3: 'bShoot.pic'}
out = {'source': 'Biathlon Sect 400 "B-map"', 'last_index': last,
       'shooting_ranges': [i for i, t in enumerate(types) if t == 3],
       'sections': [{'screen': i, 'type': t, 'kind': names[t], 'picture': pics[t]} for i, t in enumerate(types)]}
json.dump(out, open(dst, 'w'), indent=1)
print(' '.join(names[t][0].upper() for t in types), out['shooting_ranges'])
