#!/usr/bin/env python3
"""List printable ASCII runs in each CODE segment with code-relative offsets.
Usage: code_strings.py <CODE_dir> [minlen]"""
import os, re, sys
d = sys.argv[1]; n = int(sys.argv[2]) if len(sys.argv) > 2 else 4
for f in sorted(os.listdir(d), key=lambda s: int(s.split('.')[0])):
    b = open(os.path.join(d, f), 'rb').read()
    for m in re.finditer(rb'[\x20-\x7e]{%d,}' % n, b):
        s = m.group().decode()
        if re.fullmatch(r'[NV^u/ _?<\-(),.`]*', s): continue
        print(f'CODE {f.split(".")[0]:>5}:0x{m.start()-4:04x}  {s!r}')
