#!/usr/bin/env python3
"""Build a per-function summary from extracted/disasm/CODE_<n>.s:
function starts = jump-table entries + intra-segment jsr/bsr targets + LINK A6
sites; for each function list callees (seg:off), A-traps and A5 globals used.
Usage: callgraph.py <disasm_dir> [seg ...]"""
import os, re, sys, collections
d = sys.argv[1]
segs_wanted = [int(s) for s in sys.argv[2:]]
jt = {}
for l in open(os.path.join(d, 'jumptable.txt')):
    m = re.match(r'A5\+\s*(\d+) .*CODE\s+(\d+) \+ 0x([0-9a-f]+)', l)
    if m: jt[int(m.group(1))] = (int(m.group(2)), int(m.group(3), 16))
entries = collections.defaultdict(set)
for (s, o) in jt.values(): entries[s].add(o)
files = sorted([f for f in os.listdir(d) if f.startswith('CODE_')], key=lambda f: int(f[5:-2]))
for f in files:
    seg = int(f[5:-2])
    if segs_wanted and seg not in segs_wanted: continue
    lines = []
    for l in open(os.path.join(d, f)):
        m = re.match(r'\s+([0-9a-f]+):\t[0-9a-f ]+\t(.*)', l)
        if m: lines.append((int(m.group(1), 16), m.group(2)))
    starts = set(entries[seg]) | {0}
    for a, t in lines:
        m = re.search(r'\b(jsr|bsr[wsl]?)\s+(?:%pc@\()?0x([0-9a-f]+)', t)
        if m: starts.add(int(m.group(2), 16))
        if t.startswith('linkw %fp'): starts.add(a)
    starts = sorted(starts)
    info = collections.OrderedDict((s, dict(calls=[], traps=[], glob=set(), n=0)) for s in starts)
    cur = 0
    for a, t in lines:
        if a in info: cur = a
        if cur not in info: continue
        I = info[cur]; I['n'] += 1
        m = re.search(r'; -> CODE (\d+) \+ 0x([0-9a-f]+)', t)
        if m and 'jsr' in t:
            I['calls'].append(f'{m.group(1)}:{int(m.group(2),16):x}')
        m = re.search(r'\b(jsr|bsr[wsl]?)\s+(?:%pc@\()?0x([0-9a-f]+)', t)
        if m: I['calls'].append(f'{seg}:{int(m.group(2),16):x}')
        m = re.search(r'\t?(_\w+)', t)
        if m and t.startswith('_'): I['traps'].append(m.group(1)[1:])
        for g in re.findall(r'%a5@\((-\d+)\)', t): I['glob'].add(int(g))
    print(f'===== CODE {seg}')
    for s, I in info.items():
        if I['n'] == 0: continue
        jtmark = '*' if s in entries[seg] else ' '
        cs = list(dict.fromkeys(I['calls'])); ts = list(dict.fromkeys(I['traps']))
        print(f' {jtmark}{seg}:{s:04x} [{I["n"]:3d}] calls={",".join(cs)} traps={",".join(ts)} g={",".join(str(x) for x in sorted(I["glob"]))}')
