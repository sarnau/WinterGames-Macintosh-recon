#!/usr/bin/env python3
"""Find MacsBug-style procedure names (8 chars, first char | 0x80) that the
Lisa/MPW Pascal compiler places after each procedure's RTS / JMP (A0).
Prints, per segment, procedure start (last LINK A6 before name) and name.
Offsets are code-relative (resource offset - 4).
Usage: macsbug_names.py <CODE_dir> [--json]"""
import os, sys, json, re
d = sys.argv[1]
out = {}
for f in sorted(os.listdir(d), key=lambda s: int(s.split('.')[0])):
    seg = int(f.split('.')[0])
    if seg == 0: continue
    b = open(os.path.join(d, f), 'rb').read()[4:]
    prev_end = 0
    for i in range(len(b) - 9):
        c0 = b[i]
        if not (0xA5 <= c0 <= 0xFA): continue
        name = bytes([c0 & 0x7F]) + b[i+1:i+8]
        if not re.fullmatch(rb'[A-Za-z_%][A-Za-z0-9_% ]{7}', name): continue
        # must follow RTS (4E75), JMP (A0) (4ED0) or RTD
        if i < 2 or b[i-2:i] not in (b'\x4e\x75', b'\x4e\xd0', b'\x4e\xd1'): continue
        # find procedure start: first LINK A6 after prev_end
        start = None
        j = prev_end
        while j < i:
            if b[j:j+2] == b'\x4e\x56': start = j; break
            j += 2
        nm = name.decode().rstrip()
        out[f'{seg}:0x{(start if start is not None else prev_end):04x}'] = nm
        print(f'CODE {seg:>5}:0x{(start if start is not None else prev_end):04x}  {nm:8s}  (name @0x{i:04x})')
        prev_end = i + 8
        if prev_end % 2: prev_end += 1
if '--json' in sys.argv:
    json.dump(out, open(sys.argv[sys.argv.index('--json')+1], 'w'), indent=1)
