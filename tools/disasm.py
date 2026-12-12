#!/usr/bin/env python3
"""Disassemble the CODE resources of a classic Mac application.

Usage: disasm.py <CODE_dir> <out_dir> [decrypted_CODE0.bin]
Needs m68k-elf-objdump. Writes CODE_<id>.s per segment (A-traps named,
jump-table calls resolved to segment:offset), jumptable.txt and the
raw objdump of segment 0 header.
"""
import glob, os, re, struct, subprocess, sys, tempfile
sys.path.insert(0, os.path.dirname(__file__))
import traps

OBJDUMP = 'm68k-elf-objdump'


def load(code_dir):
    segs = {}
    for f in glob.glob(os.path.join(code_dir, '*.bin')):
        segs[int(os.path.basename(f).split('.')[0].split('_')[0])] = open(f, 'rb').read()
    return segs


def jumptable(c0):
    above, below, jtsize, jtoff = struct.unpack('>IIII', c0[:16])
    jt = {}
    for i in range(jtsize // 8):
        e = c0[16 + i * 8:24 + i * 8]
        off, mv, seg, trap = struct.unpack('>HHHH', e)
        a5 = jtoff + i * 8 + 2  # JSR target is the entry's executable part (A5+off+2)
        jt[a5] = (seg, off) if (mv == 0x3F3C and trap == 0xA9F0) else None
    return dict(above_a5=above, below_a5=below, jt_size=jtsize, jt_offset=jtoff), jt


def disasm(code, base=0):
    with tempfile.NamedTemporaryFile(suffix='.bin', delete=False) as t:
        t.write(code)
    out = subprocess.run([OBJDUMP, '-D', '-b', 'binary', '-m', 'm68k:68000',
                          f'--adjust-vma={base}', t.name], capture_output=True, text=True).stdout
    os.unlink(t.name)
    lines = [l for l in out.splitlines() if re.match(r'^\s+[0-9a-f]+:\t', l)]
    return lines


def annotate(lines, jt):
    res = []
    for l in lines:
        m = re.search(r'\.short 0x(a[0-9a-f]{3})', l)
        note = ''
        if m:
            n = traps.name(int(m.group(1), 16))
            l = l.replace(m.group(0), f'_{n}' if n else m.group(0))
            if not n:
                note = '  ; A-trap (unnamed)'
        m = re.search(r'%a5@\((-?\d+)\)', l)
        if m and re.search(r'\b(jsr|jmp|pea|lea)\b', l):
            off = int(m.group(1))
            if off in jt and jt[off]:
                note += f'  ; -> CODE {jt[off][0]} + 0x{jt[off][1]:x}'
        res.append(l + note)
    return res


def main(code_dir, out_dir):
    os.makedirs(out_dir, exist_ok=True)
    segs = load(code_dir)
    if len(sys.argv) > 3:
        segs[0] = open(sys.argv[3], 'rb').read()
    hdr, jt = jumptable(segs[0])
    with open(os.path.join(out_dir, 'jumptable.txt'), 'w') as f:
        f.write(f'CODE 0 header: {hdr}\n\n')
        for a5, v in sorted(jt.items()):
            f.write(f'A5+{a5:5d} (0x{a5:04x}): ' + (f'CODE {v[0]:2d} + 0x{v[1]:04x}\n' if v else 'not a LoadSeg entry\n'))
    for sid, code in sorted(segs.items()):
        if sid == 0:
            continue
        with open(os.path.join(out_dir, f'CODE_{sid}.s'), 'w') as f:
            if len(code) >= 4:
                jo, jc = struct.unpack('>HH', code[:4])
                f.write(f'; CODE {sid}: {len(code)} bytes, header jt_offset={jo} jt_count={jc}\n')
                f.write('; addresses are relative to the code start (resource offset 4)\n')
                f.write('\n'.join(annotate(disasm(code[4:]), jt)) + '\n')
        print(f'CODE {sid}: {len(code)} bytes')


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
