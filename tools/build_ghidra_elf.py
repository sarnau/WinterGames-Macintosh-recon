#!/usr/bin/env python3
"""Build a Ghidra-friendly ELF of the WinterGames application from a DiskCopy image.

Memory map (chosen so doc addresses "CODE n:0xADDR" map to (n << 16) + ADDR):
  CODE n, code start (resource offset 4)   0x000n0000 (n = 1..22)
  A5 world, application globals            A5-below_a5 .. A5   (bss)
  A5                                       0x00200000
  Jump table, in "loaded" form             A5+32: per entry  dc.w seg ; jmp target.l
  Mac low memory                           0x00000000 .. 0x00001000 (bss, labels only)

Symbols: every routine named in docs/symbols.json (an entry is a name, or [name,
MacsBug name] for the 18 compiled routines whose MacsBug name survives; only the name
becomes a symbol), one jt_<name> thunk label per
jump-table entry, and well-known low-memory globals. A codeN_start label marks a segment's
start only where symbols.json names no routine at offset 0.
Writes extracted/ghidra/WinterGames.{s,ld,elf} plus traps.json for the Ghidra script.

Usage: build_ghidra_elf.py <image.dc42> <out_dir> [symbols.json]
"""
import json, os, re, struct, subprocess, sys
sys.path.insert(0, os.path.dirname(__file__))
import build_unprotected as bu
import traps

A5 = 0x00200000
LOWMEM = {  # name: address (Inside Macintosh vol. I-III)
    'Ticks': 0x16A, 'MemTop': 0x108, 'BufPtr': 0x10C, 'HeapEnd': 0x114, 'TheZone': 0x118,
    'ApplLimit': 0x130, 'SysZone': 0x2A6, 'ApplZone': 0x2AA, 'ROMBase': 0x2AE, 'RAMBase': 0x2B2,
    'SoundPtr': 0x262, 'SoundBase': 0x266, 'SdVolume': 0x260, 'SoundActive': 0x27E,
    'SoundLevel': 0x27F, 'CurPitch': 0x280, 'ScrnBase': 0x824, 'MBState': 0x172,
    'KeyMap': 0x174, 'Time': 0x20C, 'VIA': 0x1D4, 'SCCRd': 0x1D8, 'SCCWr': 0x1DC, 'IWM': 0x1E0,
    'SysEvtMask': 0x144, 'EventQueue': 0x14A, 'VBLQueue': 0x160, 'DrvQHdr': 0x308,
    'VCBQHdr': 0x356, 'DefVCBPtr': 0x352, 'FSQHdr': 0x360, 'WWExist': 0x8F2, 'QDExist': 0x8F3,
    'CurrentA5': 0x904, 'CurStackBase': 0x908, 'CurApName': 0x910, 'CurApRefNum': 0x900,
    'CurPageOption': 0x936, 'CurJTOffset': 0x934, 'TopMapHndl': 0xA50, 'CurMap': 0xA5A,
    'ResLoad': 0xA5E, 'ResErr': 0xA60, 'AppParmHandle': 0xAEC, 'WindowList': 0x9D6,
    'WMgrPort': 0x9DE, 'GrayRgn': 0x9EE, 'MenuList': 0xA1C, 'DragHook': 0x9F6, 'JIODone': 0x8FC,
    'Lo3Bytes': 0x31A, 'MinusOne': 0xA06, 'OneOne': 0xA02, 'ScrHRes': 0x104, 'ScrVRes': 0x102,
    'ScreenRow': 0x106, 'MouseMask': 0x8D6, 'MTemp': 0x828, 'RawMouse': 0x82C, 'Mouse': 0x830,
    'CrsrRect': 0x83C, 'TheCrsr': 0x844, 'CrsrVis': 0x8CC, 'CrsrBusy': 0x8CD, 'SPVolCtl': 0x208,
}


def sane(n):
    n = re.sub(r'[^A-Za-z0-9_.$]', '_', n)
    return n if re.match(r'[A-Za-z_.$]', n) else '_' + n


def main(img, out, symfile=None):
    os.makedirs(out, exist_ok=True)
    _, disk, tags = bu.dc42_read(img)
    fs = bu.MFS(disk, tags)
    e = next(e for _, _, _, e in fs.entries() if e['name'] == 'WinterGames')
    r = bu.rsrc_parse(fs.read_fork(e['rstblk'], e['rlglen']))
    code = {x[0]: x[3] for t, lst in r['types'] if t == b'CODE' for x in lst}
    c0 = code[0]
    above, below, jtlen, jtoff = struct.unpack('>IIII', c0[:16])
    jt = []
    for i in range(jtlen // 8):
        off, mv, seg, tr = struct.unpack('>HHHH', c0[16 + i * 8:24 + i * 8])
        if mv != 0x3F3C or tr != 0xA9F0:
            sys.exit(f'jump table entry {i} is not a LoadSeg stub: is this the unprotected image?')
        jt.append((seg, off))

    names = {}
    if symfile and os.path.exists(symfile):
        for k, v in json.load(open(symfile)).items():
            seg, off = k.split(':')
            # [name, MacsBug name]: the MacsBug name becomes a secondary label in Ghidra
            # (WGApplyFunctionNames.java), not an ELF symbol, so the name stays primary
            names[(int(seg), int(off, 16))] = v[0] if isinstance(v, list) else v
    used = set()

    def uniq(n):
        n0, i = sane(n), 2
        n = n0
        while n in used:
            n = f'{n0}_{i}'; i += 1
        used.add(n)
        return n

    segs = sorted(s for s in code if 1 <= s <= 0xFF and s != 0)
    asm = ['\t.file "WinterGames"']
    for s in segs:
        body = code[s][4:]
        if not body:
            continue
        open(os.path.join(out, f'CODE_{s}.bin'), 'wb').write(body)
        # codeN_start marks the segment's start only where no named routine does: Ghidra
        # would otherwise pick it as the name of the routine at offset 0
        start = [] if (s, 0) in names else [f'code{s}_start:']
        asm += [f'\t.section .code{s},"ax",@progbits'] + start + [f'\t.incbin "CODE_{s}.bin"']
    asm += ['\t.section .a5below,"aw",@nobits', 'a5_globals:', f'\t.space {below}',
            '\t.section .a5above,"aw",@progbits', '\t.globl A5_world',
            'A5_world:', f'\t.space {jtoff}']
    for i, (seg, off) in enumerate(jt):
        tgt = (seg << 16) + off
        tname = names.get((seg, off))
        asm += [f'\t.short {seg}', f'{uniq("jt_" + (tname or f"CODE{seg}_{off:04x}"))}:',
                f'\tjmp 0x{tgt:x}:l']
    pad = above - jtoff - jtlen
    if pad > 0:
        asm.append(f'\t.space {pad}')
    asm.append('\t.section .lowmem,"aw",@nobits\n\t.space 0x1000')
    for (seg, off), n in names.items():
        if seg in code:
            nm = uniq(n)
            asm += [f'\t.globl {nm}', f'\t.type {nm},@function', f'\t.set {nm}, 0x{(seg << 16) + off:x}']
    for n, a in LOWMEM.items():
        nm = uniq(n)
        asm += [f'\t.globl {nm}', f'\t.set {nm}, 0x{a:x}']
    open(os.path.join(out, 'WinterGames.s'), 'w').write('\n'.join(asm) + '\n')

    # the entry is the routine at CODE 1:0x0 if it has a name: a _start symbol there would
    # compete with that name in Ghidra, as codeN_start would
    entry = [f'ENTRY({sane(names[(1, 0)])})'] if (1, 0) in names else ['_start = 0x10000;', 'ENTRY(_start)']
    ld = entry + ['SECTIONS {', '  .lowmem 0x0 (NOLOAD) : { *(.lowmem) }']
    for s in segs:
        if code[s][4:]:
            ld.append(f'  .code{s} 0x{s << 16:x} : {{ *(.code{s}) }}')
    ld += [f'  .a5below 0x{A5 - below:x} (NOLOAD) : {{ *(.a5below) }}',
           f'  .a5above 0x{A5:x} : {{ *(.a5above) }}', '}']
    open(os.path.join(out, 'WinterGames.ld'), 'w').write('\n'.join(ld) + '\n')

    run = lambda *c: subprocess.run(c, cwd=out, check=True)
    run('m68k-elf-as', '-m68000', '-o', 'WinterGames.o', 'WinterGames.s')
    run('m68k-elf-ld', '-T', 'WinterGames.ld', '-o', 'WinterGames.elf', 'WinterGames.o')
    os.remove(os.path.join(out, 'WinterGames.o'))
    json.dump({'A5': A5, 'segments': {s: [s << 16, len(code[s]) - 4] for s in segs},
               'traps': {f'{k:x}': v for k, v in
                         [(0xA000 | k, v) for k, v in traps.OS.items()] +
                         [(0xA000 | k, v) for k, v in traps.TB.items()]}},
              open(os.path.join(out, 'layout.json'), 'w'), indent=1)
    print(f'segments {segs}; JT entries {len(jt)}; symbols {len(used)}; A5=0x{A5:x}')


if __name__ == '__main__':
    main(*sys.argv[1:])
