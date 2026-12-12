#!/usr/bin/env python3
"""Classify every routine of CODE 1 (MainSegment.a) and CODE 4 (Kernel.a).

usage: python3 -I tools/classify_code.py [-v]

For each routine (boundaries from docs/symbols.json) it prints:
  pas   - P if the routine has Pascal source (Main.pas / Kernel.pas banner) that
          compiles byte for byte in Lisa Pascal V3.76 (tools/recompile_all.sh)
  match - where its bytes occur in programs built by others, with link-time words
          (JSR/JMP/BSR/BRA/LEA/PEA PC-relative and A5-relative displacements) masked:
            RE = ResEdit (Apple, Jan 1986, Lisa Workshop), LS = Lightspeed Pascal 1.0
            application, LIB = Lightspeed's MacPasLib / DA PasLib / MacTraps,
            WG = another Winter Games segment
          'whole' or the longest matching prefix in bytes
  [MacTraps X] - the name the glue library gives the matching bytes
  conv  - calling convention seen in the code:
            link    LINK A6 frame          name  MacsBug name after the exit
            pop     callee pops its parameters (MOVEA.L (SP)+,A0 ... JMP (A0) or
                    RTD-style ADDA #n,SP before RTS)
            reg     takes its inputs in registers (no frame, no stack parameters read)
            trap    issues an A-line trap        jt  is called through the jump table
            cpop    a caller pops the stack after calling it (C convention)
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / 'tools'))
from compare_lisa_obj import game_offsets_full  # noqa: E402

LINKED = {0x4EBA, 0x4EAD, 0x6100, 0x4EFA, 0x6000, 0x487A, 0x486D, 0x2F2D, 0x206D, 0x226D, 0x2B40,
          0x41ED, 0x43ED, 0x45ED, 0x47ED, 0x49ED, 0x4DED,
          0x41FA, 0x43FA, 0x45FA, 0x47FA, 0x49FA, 0x4DFA}


def pattern(body):
    """A regex for body with the word after a link-time opcode left open."""
    out, i = [], 0
    while i + 1 < len(body):
        w = int.from_bytes(body[i:i + 2], 'big')
        out.append(re.escape(body[i:i + 2]))
        if w in LINKED and i + 3 < len(body):
            out.append(b'(?s:..)')
            i += 4
        else:
            i += 2
    if i < len(body):
        out.append(re.escape(body[i:]))
    return out


def best(parts, corpus):
    """'whole', or the longest prefix (in bytes) found anywhere in corpus."""
    lo, hi = 0, len(parts)
    if re.search(b''.join(parts), corpus, re.S):
        return 'whole'
    while lo < hi:   # prefixes are monotone: binary search the longest one found
        mid = (lo + hi + 1) // 2
        if re.search(b''.join(parts[:mid]), corpus, re.S):
            lo = mid
        else:
            hi = mid - 1
    return lo * 2


def corpora():
    res = ROOT / 'extracted/compilers/LSP1.0/res'
    def load(globs):
        return b'\x00\x00'.join(p.read_bytes() for g in globs for p in sorted(res.glob(g)))
    return {
        'RE': load(['resedit/CODE/*.bin']),
        'LS': load(['Lightspeed Pascal™/CODE/*.bin']),
        'LIB': load(['MacPasLib/CODE/*.bin', 'DA PasLib/CODE/*.bin', 'MacTraps/CODE/*.bin']),
    }


def conv(body, seg, off, jt_targets, cpop_targets):
    w = [int.from_bytes(body[i:i + 2], 'big') for i in range(0, len(body) - 1, 2)]
    tags = []
    if w and w[0] == 0x4E56:
        tags.append('link')
    if 0x205F in w and 0x4ED0 in w or any(x in (0xDEFC, 0x4FEF, 0x508F, 0x5C8F, 0x588F)
                                          for x in w[-6:]):
        tags.append('pop')
    if any(0xA000 <= x <= 0xAFFF for x in w):
        tags.append('trap')
    if 0x4E75 in w or 0x4ED0 in w:
        k = max(i for i, x in enumerate(w) if x in (0x4E75, 0x4ED0))
        if k + 1 < len(w) and w[k + 1] & 0x8000 and 0x20 <= (w[k + 1] >> 8 & 0x7F) < 0x7F:
            tags.append('name')
    if not any(t in tags for t in ('link',)) and not re.search(rb'[\x20-\x2f]\x2f|\x2f[\x00-\xff]\x00[\x04-\x20]', body[:6]) \
            and not any(x in (0x205F, 0x225F) for x in w[:3]):
        tags.append('reg')
    if (seg, off) in jt_targets:
        tags.append('jt')
    if (seg, off) in cpop_targets:
        tags.append('cpop')
    return ' '.join(tags)


def mactraps_names():
    """MacTraps (Lightspeed's copy of Apple's trap glue): code, and names by code offset
    from its NAME and XDEF resources."""
    r = ROOT / 'extracted/compilers/LSP1.0/res/MacTraps'
    code = (r / 'CODE/0.bin').read_bytes()
    xdef = (r / 'XDEF/0.bin').read_bytes()
    nm = (r / 'NAME/0.bin').read_bytes()
    xd = [int.from_bytes(xdef[i:i + 2], 'big') for i in range(0, len(xdef), 4)]
    names = {}
    for m in re.finditer(rb'\x00\x01([\x02-\x20])([A-Z0-9_%]+)', nm):
        n = m.group(1)[0]
        if len(m.group(2)) < n:
            continue
        j = m.start(2) + n
        if nm[j] == 0:
            j += 1
        idx = int.from_bytes(nm[j + 2:j + 4], 'big')
        if nm[j] == 1 and idx < len(xd):
            names.setdefault(xd[idx], m.group(2)[:n].decode())
    return code, names


def call_sites():
    """Jump-table targets, and targets after whose call the caller pops the stack."""
    jt, cpop = set(), set()
    for s in sorted((ROOT / 'extracted/disasm').glob('CODE_*.s')):
        lines = s.read_text().splitlines()
        for i, ln in enumerate(lines):
            m = re.search(r'jsr .*-> CODE (\d+) \+ 0x([0-9a-f]+)', ln)
            if not m:
                continue
            tgt = (int(m.group(1)), int(m.group(2), 16))
            jt.add(tgt)
            if i + 1 < len(lines) and re.search(r'addql #\d+,%sp|addaw #\d+,%sp|lea %sp@\(\d+\),%sp',
                                                lines[i + 1]):
                cpop.add(tgt)
    return jt, cpop


def main():
    verbose = '-v' in sys.argv
    sy = {k: v[0] if isinstance(v, list) else v       # [name, MacsBug name] -> name
          for k, v in json.load(open(ROOT / 'docs/symbols.json')).items()}
    seg_src = {1: 'Main.pas', 4: 'Kernel.pas'}
    corp = corpora()
    jt, cpop = call_sites()
    mt_code, mt_names = mactraps_names()
    for seg in (1, 4):
        code = (ROOT / f'extracted/ghidra/CODE_{seg}.bin').read_bytes()
        others = b'\x00\x00'.join((ROOT / f'extracted/ghidra/CODE_{n}.bin').read_bytes()
                                  for n in range(1, 23) if n != seg and
                                  (ROOT / f'extracted/ghidra/CODE_{n}.bin').exists())
        src = (ROOT / 'docs/source' / seg_src[seg]).read_text()
        pas = set(game_offsets_full(src, seg).values())
        if seg == 1:
            pas.add(0)
        pts = sorted((int(k.split(':')[1], 16), v) for k, v in sy.items()
                     if k.startswith(f'{seg}:'))
        pts.append((len(code), None))
        print(f'CODE {seg}')
        print(f'{"off":>5} {"routine":24} {"len":>4} pas {"RE":>6} {"LS":>6} {"LIB":>6} {"WG":>6}  conv')
        for (a, name), (b, _) in zip(pts, pts[1:]):
            body = code[a:b]
            parts = pattern(body)
            cols = [best(parts, corp[k]) for k in ('RE', 'LS', 'LIB')] + [best(parts, others)]
            cols = ['whole' if c == 'whole' else ('-' if c < 8 else str(c)) for c in cols]
            m = re.search(b''.join(parts), mt_code, re.S) if len(body) >= 4 else None
            lib = mt_names.get(m.start(), '') if m else ''
            print(f'{a:5x} {name:24} {len(body):4} {"P" if a in pas else " ":>3} '
                  + ' '.join(f'{c:>6}' for c in cols) + '  ' + conv(body, seg, a, jt, cpop)
                  + (f'  [MacTraps {lib}]' if lib else ''))
        print()


if __name__ == '__main__':
    main()
