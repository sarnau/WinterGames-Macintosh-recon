#!/usr/bin/env python3
"""Survey A5-relative global accesses in the disassembly (extracted/disasm/CODE_n.s).

Prints offset, access sizes, segments, ref count. Output: extracted/a5_usage.tsv
"""
import collections, glob, os, re, sys
root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
pat = re.compile(r'%a5@\((-\d+)\)')
use = collections.defaultdict(lambda: {"sz": collections.Counter(), "seg": collections.Counter(), "lea": 0, "n": 0})
for f in sorted(glob.glob(os.path.join(root, "extracted/disasm/CODE_*.s"))):
    seg = int(re.search(r'CODE_(\d+)', f).group(1))
    for line in open(f):
        parts = line.split("\t")
        if len(parts) < 3: continue
        ins = parts[2]
        for m in pat.finditer(ins):
            off = int(m.group(1))
            if off >= 0: continue
            u = use[off]; u["n"] += 1; u["seg"][seg] += 1
            mn = ins.split()[0]
            if mn.startswith(("lea", "pea")): u["lea"] += 1
            else:
                s = mn.rsplit(".", 1)[-1] if "." in mn else mn[-1]
                u["sz"][{"b": 1, "w": 2, "l": 4}.get(s[-1], 0)] += 1
out = open(os.path.join(root, "extracted/a5_usage.tsv"), "w")
out.write("off\tn\tsizes\tlea\tsegments\n")
for off in sorted(use):
    u = use[off]
    out.write("%d\t%d\t%s\t%d\t%s\n" % (off, u["n"], ",".join("%d:%d" % kv for kv in sorted(u["sz"].items())), u["lea"],
              ",".join("%d:%d" % kv for kv in sorted(u["seg"].items()))))
print(len(use), "offsets")
