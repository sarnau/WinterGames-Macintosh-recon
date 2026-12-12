#!/usr/bin/env python3
"""Re-disassemble one CODE segment starting at a given code-relative offset.
The linear listings in extracted/disasm/ lose alignment after odd-length
inline Pascal strings (e.g. CODE 7:12dc, 15:e54, 17:b2c); use this to get a
correct listing of a routine.  Traps are not named here.
Usage: disasm_at.py <CODE_dir> <seg> <hexoff> [nlines]"""
import os, subprocess, sys, tempfile
d, seg, off = sys.argv[1], int(sys.argv[2]), int(sys.argv[3], 16)
n = int(sys.argv[4]) if len(sys.argv) > 4 else 80
code = open(os.path.join(d, f'{seg}.bin'), 'rb').read()[4:]
with tempfile.NamedTemporaryFile(suffix='.bin', delete=False) as t:
    t.write(code[off:])
out = subprocess.run(['m68k-elf-objdump', '-D', '-b', 'binary', '-m', 'm68k:68000',
                      f'--adjust-vma={off}', t.name], capture_output=True, text=True).stdout
os.unlink(t.name)
lines = [l for l in out.splitlines() if ':\t' in l]
print('\n'.join(lines[:n]))
