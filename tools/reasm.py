#!/usr/bin/env python3
"""Turn a hand-written assembly CODE segment back into an assembler source, and check it.

Usage: reasm.py <spec.json> <out.a> [--verify]

The spec names the code bytes (extracted/ghidra/CODE_n.bin), the code and data regions,
labels and comments. A spec may cover only part of a segment: its regions must then be
contiguous, and the check compares that range. Region kinds: code, byte, word, long, jtab
and ctab (jump and CASE tables), and off:BASE, words that hold offsets from BASE, written
as `Target-Base` when the target lies in the covered range. Code regions are disassembled with m68k-elf-objdump (MIT syntax) and
rewritten in Motorola syntax, data regions become DC.B / DC.W lines. A-traps are written
as `_Name` (tools/traps.py). With --verify the source is assembled with
`m68k-elf-as --mri` (traps replaced by DC.W) and compared byte for byte with the original.
"""
import json, os, re, subprocess, sys, tempfile
sys.path.insert(0, os.path.dirname(__file__))
import traps

def trap_code(n):
    for table in (traps.OS, traps.TB):
        for k, v in table.items():
            if v == n:
                return 0xA000 | k
    raise KeyError(n)


class CaseDispatch(Exception):
    pass


REG = {'%sp': 'SP', '%fp': 'A6', '%pc': 'PC', '%sr': 'SR', '%ccr': 'CCR'}


def reg(r):
    return REG.get(r, r[1:].upper())


def disasm(code, start, end):
    with tempfile.NamedTemporaryFile(suffix='.bin', delete=False) as t:
        t.write(code[start:end])
    out = subprocess.run(['m68k-elf-objdump', '-D', '-b', 'binary', '-m', 'm68k:68000',
                          f'--adjust-vma={start}', t.name], capture_output=True, text=True).stdout
    os.unlink(t.name)
    res = []
    for l in out.splitlines():
        m = re.match(r'^\s+([0-9a-f]+):\t([0-9a-f ]+)\t(.*)$', l)
        if m:
            res.append((int(m.group(1), 16), bytes.fromhex(m.group(2).replace(' ', '')), m.group(3).strip()))
    return res


def signed_hex(s):
    v = int(s, 16)
    if v >= 1 << 63:
        v -= 1 << 64
    return v


class Conv:
    def __init__(self, labels):
        self.auto_comments = {}
        self.cur_addr = 0
        self.labels = labels  # offset -> name

    def lab(self, a):
        return self.labels.get(a) or f'L{a:03X}'

    def operand(self, o, targets):
        o = o.strip()
        m = re.fullmatch(r'%pc@\(0x([0-9a-f]+)(?:,(%\w+):(\w))?\)', o)
        if m:
            a = int(m.group(1), 16)
            idx = f',{reg(m.group(2))}.{m.group(3).upper()}' if m.group(2) else ''
            if idx and a == self.cur_addr + 2:   # CASE dispatch: base is the extension word
                raise CaseDispatch(idx)
            targets.add(a)
            return f'{self.lab(a)}(PC{idx})'
        m = re.fullmatch(r'(%\w+)@\(([0-9a-f]+),(%\w+):(\w)\)', o)
        if m:
            return f'{signed_hex(m.group(2))}({reg(m.group(1))},{reg(m.group(3))}.{m.group(4).upper()})'
        m = re.fullmatch(r'(%\w+)@\((-?\d+)\)', o)
        if m:
            return f'{m.group(2)}({reg(m.group(1))})'
        m = re.fullmatch(r'(%\w+)@(\+|-)?', o)
        if m:
            r = reg(m.group(1))
            return {None: f'({r})', '+': f'({r})+', '-': f'-({r})'}[m.group(2)]
        m = re.fullmatch(r'(%\w+)-(%\w+)', o)
        if m:
            return f'{reg(m.group(1))}-{reg(m.group(2))}'
        m = re.fullmatch(r'(%\w+(?:-%\w+)?)(/%\w+(?:-%\w+)?)+', o)
        if m:
            return '/'.join('-'.join(reg(x) for x in part.split('-')) for part in o.split('/'))
        if re.fullmatch(r'%\w+', o):
            return reg(o)
        m = re.fullmatch(r'#(-?\d+)', o)
        if m:
            return o
        m = re.fullmatch(r'0x([0-9a-f]+)', o)
        if m:
            return None  # absolute or branch target: decided by the caller
        raise ValueError('operand ' + o)

    def insn(self, addr, raw, text, targets):
        self.cur_addr = addr
        try:
            return self.insn1(addr, raw, text, targets)
        except CaseDispatch as e:   # GNU as cannot write JMP *+2(PC,Dn.W): keep the bytes
            self.auto_comments[addr] = f'JMP *+2(PC{e.args[0]}): CASE dispatch'
            return 'DC.W    ' + ','.join(f'${raw[i:i + 2].hex().upper()}' for i in range(0, len(raw), 2))

    def insn1(self, addr, raw, text, targets):
        out = self.insn2(addr, raw, text, targets)
        # AND/OR/ADD/SUB/CMP #imm,Dn in the register form (not ANDI etc.): GNU as would pick
        # the immediate form, so keep the bytes and show the instruction as a comment
        if (raw[0] & 0xF0) in (0xC0, 0x80, 0x90, 0xD0, 0xB0) and \
                re.match(r'(AND|OR|ADD|SUB|CMP)\.[BWL]\s+#[^,]+,D[0-7]$', out):
            self.auto_comments[addr] = out.split(None, 1)[0] + ' ' + out.split(None, 1)[1]
            return 'DC.W    ' + ','.join(f'${raw[i:i + 2].hex().upper()}' for i in range(0, len(raw), 2))
        return out

    def insn2(self, addr, raw, text, targets):
        m = re.match(r'(\S+)\s*(.*)$', text)
        mn, ops = m.group(1), m.group(2)
        if mn == '.short':
            v = int(ops, 16)
            n = traps.name(v) if (v & 0xF000) == 0xA000 else None
            if n and trap_code(n) != v:          # flag bits set: keep the exact word
                extra = v & ~trap_code(n) & 0x0F00
                flags = [f for bit, f in ((0x400, 'SYS'), (0x200, 'IMMED')) if extra & bit]
                # bit 8 (0x100) is part of the normal word of OS traps that return A0
                self.auto_comments[addr] = f'_{n}' + (',' + ','.join(flags) if flags else '')
                return f'DC.W    ${v:04X}'
            return f'_{n}' if n else f'DC.W    ${v:04X}'
        # split operands at top-level commas
        parts, depth, cur = [], 0, ''
        for ch in ops:
            if ch == '(':
                depth += 1
            elif ch == ')':
                depth -= 1
            if ch == ',' and depth == 0:
                parts.append(cur); cur = ''
            else:
                cur += ch
        if cur:
            parts.append(cur)
        branch = re.fullmatch(r'(b(?:ra|sr|eq|ne|cc|cs|pl|mi|ge|gt|le|lt|hi|ls|vc|vs)[sw]?|db\w+)', mn)
        out = []
        for i, p in enumerate(parts):
            c = self.operand(p, targets)
            if c is None:
                a = int(p.strip()[2:], 16)
                if branch or mn in ('jsr', 'jmp') and False:
                    targets.add(a)
                    c = self.lab(a)
                else:
                    size = len(raw)
                    # absolute address: short form if the instruction is short enough
                    c = f'${a:X}' + ('.W' if a < 0x8000 and self.abs_short(mn, raw, i, parts) else '')
            out.append(c)
        # mnemonic
        size = ''
        base = mn
        if branch:
            if mn.startswith('db'):
                base = mn
            elif mn[-1] in 'sw' and mn[:-1] in ('bra', 'bsr', 'beq', 'bne', 'bcc', 'bcs', 'bpl', 'bmi',
                                                 'bge', 'bgt', 'ble', 'blt', 'bhi', 'bls', 'bvc', 'bvs'):
                base, size = mn[:-1], '.' + mn[-1].upper()
        else:
            m2 = re.fullmatch(r'(\w+?)([bwl])', mn)
            if m2 and mn not in ('rts', 'swap', 'nop', 'unlk', 'rte', 'trapv', 'jsr', 'jmp'):
                base, size = m2.group(1), '.' + m2.group(2).upper()
            if mn in ('swap', 'rts', 'unlk'):
                base, size = mn, ''
        if size == '.B' and not (len(raw) >= 4 and raw[2] == 0xFF):
            # the immediate word holds the byte as $00xx (GNU as writes #-n as $FFxx, so
            # write it unsigned); where the original has $FFxx, #-n is kept
            out = [re.sub(r'^#(-\d+)$', lambda m: f'#${int(m.group(1)) & 0xFF:02X}', x) for x in out]
        return f'{(base.upper() + size):<9} {",".join(out)}'.rstrip()

    def abs_short(self, mn, raw, i, parts):
        # count extension words: opcode 2 bytes; an absolute short adds 2, long adds 4.
        # Estimate from the raw length: the other operands' extensions are known.
        ext = len(raw) - 2
        other = 0
        for j, p in enumerate(parts):
            if j == i:
                continue
            p = p.strip()
            if p.startswith('#'):
                other += 4 if mn.endswith('l') else 2
                if mn.startswith(('bclr', 'bset', 'btst', 'bchg')):
                    other = 2
            elif re.search(r'@\(', p):
                other += 2
            elif re.fullmatch(r'0x[0-9a-f]+', p):
                other += 2
        return ext - other == 2


def main(spec_path, out_path, verify):
    spec = json.load(open(spec_path))
    root = os.path.join(os.path.dirname(spec_path), '..')
    code = open(os.path.join(os.path.dirname(spec_path), spec['bin']), 'rb').read()
    labels = {int(k, 16): v for k, v in spec.get('labels', {}).items()}
    comments = {int(k, 16): v for k, v in spec.get('comments', {}).items()}
    blocks = {int(k, 16): v for k, v in spec.get('blocks', {}).items()}
    conv = Conv(labels)
    regions = [(int(r[0], 16), int(r[1], 16), r[2]) for r in spec['regions']]
    targets = set()
    for start, end, kind in regions:      # pass 1: collect branch and PC-relative targets
        if kind == 'code':
            for addr, raw, text in disasm(code, start, end):
                if addr < end:
                    conv.insn(addr, raw, text, targets)
    lo, hi = regions[0][0], regions[-1][1]
    for start, end, kind in regions:      # off:BASE: words that are offsets from BASE
        if kind.startswith('off:'):
            base = int(kind[4:], 16)
            for a in range(start, end, 2):
                t = base + int.from_bytes(code[a:a + 2], 'big')
                if lo <= t < hi:
                    targets.add(t)
    for start, end, kind in regions:      # jump tables: word offsets from the table start
        if kind in ('jtab', 'ctab'):      # ctab: Pascal CASE table, offsets from start-2
            base = start - (2 if kind == 'ctab' else 0)
            for a in range(start, end, 2):
                v = int.from_bytes(code[a:a + 2], 'big', signed=True)
                targets.add(base + v)
    body = []
    for start, end, kind in regions:
        if kind in ('jtab', 'ctab'):
            base = start - (2 if kind == 'ctab' else 0)
            for a in range(start, end, 2):
                v = int.from_bytes(code[a:a + 2], 'big', signed=True)
                rel = f'{conv.lab(base + v)}-{conv.lab(start)}' + ('+2' if kind == 'ctab' else '')
                body.append((a, f'DC.W      {rel}'))
            continue
        if kind.startswith('off:'):
            base = int(kind[4:], 16)
            for a in range(start, end, 2):
                v = int.from_bytes(code[a:a + 2], 'big')
                t = base + v
                body.append((a, f'DC.W      {conv.lab(t)}-{conv.lab(base)}' if lo <= t < hi
                             else f'DC.W      ${v:04X}'))
            continue
        if kind == 'code':
            for addr, raw, text in disasm(code, start, end):
                if addr >= end:
                    break
                body.append((addr, conv.insn(addr, raw, text, targets)))
        else:
            step = 2 if kind == 'word' else (4 if kind == 'long' else 1)
            per = {1: 8, 2: 8, 4: 4}[step]
            a = start
            while a < end:
                n = min(per * step, end - a)
                # stop a data line at the next label or comment
                for b in range(a + 1, a + n):
                    if b in labels or b in comments or b in blocks or b in targets:
                        n = b - a
                        break
                if n % step:
                    vals = ','.join(f'${x:02X}' for x in code[a:a + n])
                    body.append((a, f'DC.B    {vals}'))
                else:
                    w = {1: 2, 2: 4, 4: 8}[step]
                    vals = ','.join('$' + code[a + k:a + k + step].hex().upper().rjust(w, '0')
                                    for k in range(0, n, step))
                    body.append((a, f'DC.{"BWL"[step // 2] if step != 1 else "B"}    {vals}'))
                a += n
    lines = [spec['header'].rstrip('\n'), '']
    for addr, text in body:
        if addr in blocks:
            lines.append('')
            lines.extend('; ' + l if l else ';' for l in blocks[addr].split('\n'))
        lab = labels.get(addr) or (f'L{addr:03X}' if addr in targets else '')
        com = comments.get(addr, '') or conv.auto_comments.get(addr, '')
        if len(lab) > 16:                         # long label on a line of its own
            lines.append(lab)
            lab = ''
        line = f'{lab:<17}{text}'
        if com:
            line = f'{line:<47} ; {com}'
        lines.append(line.rstrip() + ('' if com else ''))
    lines.append(' ' * 17 + 'END')
    src = '\n'.join(lines) + '\n'
    # put the code offset of each instruction as a trailing comment column
    open(out_path, 'w').write(src)
    if verify:
        asm = []
        for l in src.splitlines():
            if l.startswith(';') or not l.strip():
                continue
            code_part = re.split(r'\s;', l, maxsplit=1)[0]
            m = re.match(r'^(\S*)\s+_(\w+)\s*$', code_part)
            if m:
                code_part = f'{m.group(1)} DC.W ${trap_code(m.group(2)):04X}'
            asm.append(code_part)
        with tempfile.TemporaryDirectory() as td:
            a = os.path.join(td, 'x.a'); o = os.path.join(td, 'x.o'); b = os.path.join(td, 'x.bin')
            open(a, 'w').write('\n'.join(asm) + '\n')
            r = subprocess.run(['m68k-elf-as', '-m68000', '--mri', '-o', o, a], capture_output=True, text=True)
            if r.returncode:
                print(r.stderr); sys.exit(1)
            subprocess.run(['m68k-elf-objcopy', '-O', 'binary', o, b], check=True)
            got = open(b, 'rb').read()
        want = code[regions[0][0]:regions[-1][1]]
        if got == want:
            print(f'verify: OK, {len(got)} bytes identical')
        else:
            n = next((i for i in range(min(len(got), len(want))) if got[i] != want[i]), min(len(got), len(want)))
            print(f'verify: MISMATCH at 0x{n:x}: got {got[n:n+8].hex()} want {want[n:n+8].hex()} '
                  f'(lengths {len(got)} / {len(want)})')
            sys.exit(1)


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2], '--verify' in sys.argv)
