#!/usr/bin/env python3
"""Link Winter Games from its sources: rebuild every CODE resource, compare it with the
game, and write a disk image that runs the rebuilt code.

Inputs (nothing is copied from the game's code):
  * the object files the real Lisa Pascal compiler (V3.76, in LisaEm) made from the test
    versions of docs/source/*.pas: extracted/lisaem/test/*.obj (tools/recompile_all.sh)
  * the assembly sources docs/source/*.a, assembled with m68k-elf-as --mri
  * the jump table: which routines it holds, in which order (tools/link/jumptable.txt);
    that order is the linker's choice and cannot be derived from the sources
  * the A5 world: docs/globals.json (where each global lives) and the QuickDraw globals
  * every other resource of the game's eight files: docs/source/resources/*.r, compiled with
    Apple's Rez, and each fork's arrangement, tools/link/rsrc_layout.json (tools/rez_game.py)

What the linker does, as the Lisa linker and the Mac's segment converter did:
  * lays the routines of each segment end to end, in source order, and checks that each
    one starts where its source's banner says
  * fills every field the compiler left to the linker: a call to a routine of the same
    segment becomes PC-relative (JSR d16(PC)), one to another segment goes through the
    jump table (JSR d16(A5), the opcode changed); a global's unit-relative offset becomes
    its A5 offset (the unit's layout is computed from the test source's declarations,
    the way the compiler allocates it)
  * emulates the two differences between V3.76 and the game's own compiler
    (tools/compare_lisa_obj.py): it drops the TST.B V3.76 puts in a value-parameter
    copy, and saves D3 in the 5 routines that use it as a scratch register
  * builds CODE 0 (the jump table and the A5 sizes) and each segment's 4-byte header

Usage: python3 -I tools/link_game.py [OUT.dc42]
  Compares each rebuilt CODE resource with the one in 'Winter Games (unprotected).dc42'
  and, given OUT, writes that image with the eight resource forks rebuilt from the sources.
"""
import json
import os
import re
import struct
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / 'tools'))
import compare_lisa_obj as C        # noqa: E402
import build_unprotected as B       # noqa: E402
import reasm                         # noqa: E402
import rez_game                      # noqa: E402

TEST = ROOT / 'extracted/lisaem/test'
SRC = ROOT / 'docs/source'
IMAGE = ROOT / 'Winter Games (unprotected).dc42'

# object file, unit name, segments, Pascal source, test source holding the globals,
# how the test was made (make_unit_test.py arguments, for its renames)
UNITS = [
    ('kernel', 'Kernel', [4], 'Kernel.pas', 'kernel', None),
    ('overlay', 'Overlay', [5], 'Overlay.pas', 'overlay', ['Overlay']),
    ('animation', 'Animation', [6], 'Animation.pas', 'animation', ['Animation']),
    ('mousestick', 'MouseStick', [10], 'MouseStick.pas', 'mousestick', ['MouseStick']),
    ('volumedialog', 'VolumeDialog', [13], 'VolumeDialog.pas', 'volumedialog', ['VolumeDialog']),
    ('wrscreen', 'WRScreen', [22], 'WorldRecords.pas', 'wrscreen', ['WRScreen']),
    ('judges', 'Judges', [9], 'Judges.pas', 'judges', ['Judges']),
    ('setupseg', 'SetupSeg', [2], 'Setup.pas', 'setupseg', ['SetupSeg']),
    ('recfile', 'RecFile', [20], 'RecordsFile.pas', 'recfile', ['RecFile']),
    ('eventsel', 'EventSel', [12], 'EventSelect.pas', 'eventsel', ['EventSel']),
    ('regist', 'Regist', [19], 'Registration.pas', 'regist', ['Regist']),
    ('results', 'Results', [21], 'Results.pas', 'results', ['Results']),
    ('opening', 'Opening', [18], 'Opening.pas', 'opening', ['Opening']),
    ('hotdog', 'HotDog', [14], 'HotDog.pas', 'hotdog', ['HotDog']),
    ('biathlon', 'Biathlon', [15], 'Biathlon.pas', 'biathlon', ['Biathlon']),
    ('skijump', 'SkiJump', [17], 'SkiJump.pas', 'skijump', ['SkiJump']),
    ('wgutil', 'WGUtil', [1], 'Main.pas', 'wgutil', ['WGUtil', None, 'IMPLEMENTATION', 'END.  { WGUtil }']),
    ('wgmain', 'WGMain', [1], 'Main.pas', 'wgglob', ['--program', 'WGMain', None,
                                                    'USES MemTypes, QuickDraw, OSIntf, ToolIntf, WGUtil']),
    ('skating', 'Skating', [7], 'FigureSkating.pas', 'skating', ['--names', 'Skating']),
    ('bobsled', 'Bobsled', [16, 8], 'Bobsled.pas', 'bobsled', ['Bobsled']),
]
ASM = [('MainSegment.a', 1), ('SetupTail.a', 2), ('SoundDriver.a', 3), ('Kernel.a', 4),
       ('FigureSkatingHead.a', 7), ('BobsledHead.a', 8)]

# QuickDraw's globals, offsets in the QDGlobals record at qd (A5-1072); thePort is at
# A5-946, just below the pointer A5 points to (Inside Macintosh I-163)
# globals a test declares under another name than docs/globals.json gives them
ALIAS = {'limtRes': 'limtHandle', 'dkGrayPat': 'dkGray'}
# docs/globals.json gives players (ARRAY [1..8] OF PlayerRec) at the address of its
# element 0, A5-842, which the code uses as the index base; element 1 is at A5-806
START = {'players': 36}
QD = {'randSeed': 0, 'screenBits': 4, 'arrow': 18, 'dkGray': 86, 'ltGray': 94, 'gray': 102,
      'black': 110, 'white': 118, 'thePort': 126}


# ------------------------------------------------------------- Pascal declarations
def tokens(text):
    text = re.sub(r'\{[^}]*\}|\(\*.*?\*\)', ' ', text, flags=re.S)
    return re.findall(r"'[^']*'|\.\.|[A-Za-z_][A-Za-z0-9_]*|\$[0-9A-Fa-f]+|\d+|[^\s]", text)


class Layout:
    """Sizes as Lisa Pascal allocates them: a value of -128..127 (BOOLEAN, a small enum
    or subrange) takes a byte and may sit at an odd address, everything else is
    word-aligned and a whole number of words; record fields follow each other in
    declaration order, the variants of a CASE share the space after the fixed part."""

    def __init__(self):
        self.types = {'INTEGER': ('ord', -32768, 32767), 'LONGINT': ('ord', -2 ** 31, 2 ** 31 - 1),
                      'BOOLEAN': ('ord', 0, 1), 'CHAR': ('ord', 0, 255), 'REAL': ('raw', 4, 2)}
        self.consts = {}

    # a type is ('ord', lo, hi) | ('raw', size, align) | ('rec', size) | ('ptr',) ...
    def size(self, t, packed=False):
        k = t[0]
        if k == 'ord':
            lo, hi = t[1], t[2]
            if packed and lo >= 0 and hi <= 255:
                return 1, 1
            if -128 <= lo and hi <= 127:
                return 1, 1
            if -32768 <= lo and hi <= 32767:
                return 2, 2
            return 4, 2
        if k == 'raw':
            return t[1], t[2]
        if k == 'name':
            return self.size(self.types[t[1].upper()], packed)
        raise ValueError(t)

    def bits(self, t):
        t = self.resolve(t)
        if t[0] != 'ord' or t[1] < 0:
            return None
        b = max(1, t[2].bit_length())
        return next((n for n in (1, 2, 4, 8) if b <= n), None)

    def resolve(self, t):
        while t[0] == 'name':
            t = self.types[t[1].upper()]
        return t

    def value(self, tok):
        if tok.startswith('$'):
            return int(tok[1:], 16)
        if tok.isdigit():
            return int(tok)
        return self.consts[tok.upper()]

    def parse_type(self, ts, i):
        """Parse a type at ts[i]; return (type, next index)."""
        packed = False
        if ts[i].upper() == 'PACKED':
            packed, i = True, i + 1
        w = ts[i].upper()
        if ts[i] == '^':
            return ('raw', 4, 2), i + 2
        if w == 'STRING':
            n = self.value(ts[i + 2])
            return ('raw', (n + 2) & ~1, 2), i + 4
        if w == 'SET':
            t, i = self.parse_type(ts, i + 2)
            hi = self.resolve(t)[2]
            return ('raw', (hi // 16 + 1) * 2, 2, None, None, 'set'), i
        if w == 'ARRAY':
            i += 2
            dims, first_lo = [], None
            while True:
                if ts[i + 1] == '..':
                    lo, i = self.signed(ts, i)
                    hi, i = self.signed(ts, i + 1)
                else:
                    r = self.resolve(('name', ts[i]))
                    lo, hi, i = r[1], r[2], i + 1
                dims.append(hi - lo + 1)
                first_lo = lo if first_lo is None else first_lo
                if ts[i] == ',':
                    i += 1
                    continue
                break
            elem, i = self.parse_type(ts, i + 2)          # ] OF
            for n in reversed(dims[1:]):
                elem = self.array(n, elem, packed)
            stride = self.size(elem)[0]
            t = self.array(dims[0], elem, packed)
            return t + (None, (first_lo, stride)), i
        if w == 'RECORD':
            fields, size, i = self.fields(ts, i + 1, 0, packed)
            if ts[i].upper() != 'END':
                raise ValueError(ts[i:i + 5])
            return ('raw', (size + 1) & ~1, 2, fields), i + 1
        if ts[i] == '(':                                   # enumeration
            j = ts.index(')', i)
            names = [x for x in ts[i + 1:j] if x != ',']
            for k, n in enumerate(names):
                self.consts[n.upper()] = k
            return ('ord', 0, len(names) - 1), j + 1
        if ts[i + 1] == '..':
            lo, i = self.signed(ts, i)
            hi, i = self.signed(ts, i + 1)
            return ('ord', lo, hi), i
        if ts[i] == '-':
            lo, i = self.signed(ts, i)
            hi, i = self.signed(ts, i + 1)
            return ('ord', lo, hi), i
        return ('name', ts[i]), i + 1

    def signed(self, ts, i):
        if ts[i] == '-':
            return -self.value(ts[i + 1]), i + 2
        return self.value(ts[i]), i + 1

    def array(self, n, elem, packed):
        b = self.bits(elem) if packed else None
        if b:
            return ('raw', max(2, (n * b + 15) // 16 * 2), 2)
        s, _ = self.size(elem)
        if s > 1:
            s = (s + 1) & ~1
        return ('raw', max(2, (n * s + 1) & ~1), 2)

    def fields(self, ts, i, off, packed):
        """A field list up to END or ')': return ({name: (offset, type)}, end offset, i)."""
        out, size = {}, off
        while ts[i].upper() not in ('END', ')'):
            if ts[i] == ';':
                i += 1
                continue
            if ts[i].upper() == 'CASE':
                i += 1
                if ts[i + 1] == ':':
                    tag, i = ts[i], i + 2
                    t, i = self.parse_type(ts, i)
                    s, a = self.size(t, packed)
                    off = (off + a - 1) & -a
                    out[tag.upper()] = (off, t)
                    off += s
                else:
                    i += 1
                i += 1                                     # OF
                size = off
                while ts[i].upper() not in ('END', ')'):
                    while ts[i] != ':':
                        i += 1
                    sub, end, i = self.fields(ts, i + 2, off, packed)   # : (
                    out.update(sub)
                    size = max(size, end)
                    i += 1                                 # )
                    if ts[i] == ';':
                        i += 1
                return out, size, i
            names = []
            while ts[i] != ':':
                if ts[i] != ',':
                    names.append(ts[i])
                i += 1
            t, i = self.parse_type(ts, i + 1)
            s, a = self.size(t, packed)
            for n in names:
                off = (off + a - 1) & -a
                out[n.upper()] = (off, t)
                off += s
            size = max(size, off)
        return out, size, i

    def read(self, text):
        """CONST, TYPE and the global VAR section of a test unit's INTERFACE part."""
        head = text.split('\nIMPLEMENTATION', 1)[0]
        ts = tokens(head)
        i, mode, var = 0, None, []
        while i < len(ts):
            w = ts[i].upper()
            if w == ';':
                i += 1
                continue
            if w in ('CONST', 'TYPE', 'VAR'):
                mode, i = w, i + 1
                continue
            if w in ('PROCEDURE', 'FUNCTION'):
                mode, depth = None, 0
                while depth or ts[i] != ';':          # the heading, parameters included
                    depth += (ts[i] == '(') - (ts[i] == ')')
                    i += 1
                i += 1
                while i < len(ts) and ts[i].upper() in ('INLINE', 'EXTERNAL', 'FORWARD'):
                    while ts[i] != ';':
                        i += 1
                    i += 1
                continue
            if mode == 'CONST' and i + 1 < len(ts) and ts[i + 1] == '=':
                j = ts.index(';', i)
                expr = ts[i + 2:j]
                if len(expr) == 1 and re.match(r'^\$?[0-9A-Fa-f]+$', expr[0]) and (expr[0][0] == '$' or expr[0].isdigit()):
                    self.consts[w] = self.value(expr[0])
                elif len(expr) == 2 and expr[0] == '-':
                    self.consts[w] = -self.value(expr[1])
                i = j + 1
                continue
            if mode == 'TYPE' and i + 1 < len(ts) and ts[i + 1] == '=':
                t, i = self.parse_type(ts, i + 2)
                self.types[w] = t
                continue
            if mode == 'VAR':
                names = []
                while ts[i] != ':':
                    if ts[i] != ',':
                        names.append(ts[i])
                    i += 1
                t, i = self.parse_type(ts, i + 1)
                var.append((names, t))
                continue
            i += 1
        return var

    def globals(self, text):
        """Unit-relative offsets of the globals: each declaration takes the next space
        below the last, its names in ascending order (Lisa Pascal's allocation)."""
        top, out = 0, {}
        for names, t in self.read(text):
            s, a = self.size(t)
            total = 0
            offs = []
            for n in names:
                total = (total + a - 1) & -a
                offs.append(total)
                total += s
            base = top - total
            base &= -a
            rt = self.resolve(t)
            arr = rt[4] if rt[0] == 'raw' and len(rt) > 4 else None
            if rt[0] == 'raw' and len(rt) > 5:
                arr = rt[5]                     # 'set'
            for n, o in zip(names, offs):
                out[n] = (base + o, s, arr)
            top = base
        return out


# ------------------------------------------------------------------ objects
def obj_modules(path, unit):
    """The modules of an object file, with refs (link name, code offsets) and global
    references (unit, offsets). TST.B is dropped as compare_lisa_obj does."""
    d = path.read_bytes()
    found = C.modules(d, unit)
    h = found[-1][0]
    start = h + int.from_bytes(d[h + 1:h + 4], 'big') if d[h] == 0x92 else h
    mods, i = [], start
    while i < len(d) and d[i] == 0x80:
        mod = {'name': d[i + 4:i + 12].decode('latin-1').strip(), 'refs': [], 'globals': [],
               'gunits': []}
        end = i
        for pos, t, body in C.blocks(d, i):
            end = pos + 4 + len(body)
            if t == 0x85:
                mod['code'] = body[4:]
            elif t == 0x87:
                u = body[:8].decode('latin-1').strip()
                offs = body[8:]
                for k in range(0, len(offs) - 3, 4):
                    mod['globals'].append(int.from_bytes(offs[k:k + 4], 'big'))
                    mod['gunits'].append(u)
            elif t == 0x89:
                offs = body[16:]
                mod['refs'].append((body[8:16].decode('latin-1').strip(),
                                    [int.from_bytes(offs[k:k + 2], 'big')
                                     for k in range(0, len(offs) - 1, 2)]))
            elif t in C.REFTYPES:
                sys.exit(f'{path.name} {mod["name"]}: reference block {t:#x} not handled')
        if 'code' not in mod:
            break
        gl = mod['globals']
        C.strip_probe(mod)          # moves refs and globals with the code
        assert len(mod['globals']) == len(gl)
        mods.append(mod)
        i = end
    return mods


def uses_d3(code):
    """Does the routine write D3? Only its instructions count: they end with the return
    after the last UNLK (string constants and a MacsBug name may follow)."""
    k = code.rfind(b'\x4e\x5e')
    if k < 0:
        return False
    ends = [e for e in (code.find(b'\x4e\x75', k), code.find(b'\x4e\xd0', k)) if e >= 0]
    end = min(ends) + 2 if ends else len(code)
    with tempfile.NamedTemporaryFile(suffix='.bin', delete=False) as t:
        t.write(code[:end])
    out = subprocess.run(['m68k-elf-objdump', '-D', '-b', 'binary', '-m', 'm68k:68000', t.name],
                         capture_output=True, text=True).stdout
    os.unlink(t.name)
    return any(re.search(r',%d3$', l) for l in out.splitlines())


def save_d3(mod):
    """The game's compiler saves D3 when a routine uses it; V3.76 does not."""
    code = bytearray(mod['code'])
    if code[4:6] != b'\x48\xe7' or code[6] & 0x10 or not uses_d3(bytes(code)):
        return False
    k = code.rfind(b'\x4c\xdf')
    if k < 0 or code[k + 3] & 0x08:
        return False
    code[6] |= 0x10
    code[k + 3] |= 0x08
    mod['code'] = bytes(code)
    return True


def renames(args, src):
    """{8-letter name: original name} for a test: make_unit_test.py (make_kernel_test.py
    for the kernel) prints its renames; running it rewrites the same test sources."""
    if args is None:
        cmd = ['tools/make_kernel_test.py']
    else:
        path = f'docs/source/{src}'
        cmd = ['tools/make_unit_test.py'] + ([path if a is None else a for a in args]
                                            if None in args else args + [path])
    out = subprocess.run([sys.executable, '-I'] + cmd, cwd=ROOT, capture_output=True,
                         text=True, check=True).stdout
    res = {}
    for line in out.splitlines():
        if line.startswith('renamed:'):
            for kv in line[8:].split(','):
                old, new = kv.strip().split('->')
                res[new.upper()[:8]] = old
    return res


# ------------------------------------------------------------------ assembly
def assemble(name):
    """Assemble docs/source/NAME (traps as DC.W, as reasm.py --verify does); return the
    bytes, the code offset they start at, and the labels with their code offsets."""
    src = (SRC / name).read_text()
    lines, start = [], None
    for l in src.splitlines():
        if l.startswith(';') or not l.strip():
            continue
        code = re.split(r'\s;', l, maxsplit=1)[0]
        m = re.match(r'^(\S*)\s+_(\w+)\s*$', code)
        if m:
            code = f'{m.group(1)} DC.W ${reasm.trap_code(m.group(2)):04X}'
        lines.append(code)
    with tempfile.TemporaryDirectory() as td:
        a, o, b = (os.path.join(td, x) for x in ('x.a', 'x.o', 'x.bin'))
        open(a, 'w').write('\n'.join(lines) + '\n')
        r = subprocess.run(['m68k-elf-as', '-m68000', '--mri', '-o', o, a], capture_output=True, text=True)
        if r.returncode:
            sys.exit(f'{name}: {r.stderr}')
        subprocess.run(['m68k-elf-objcopy', '-O', 'binary', o, b], check=True)
        data = open(b, 'rb').read()
        syms = subprocess.run(['m68k-elf-nm', o], capture_output=True, text=True).stdout
    labels = {}
    for l in syms.splitlines():
        p = l.split()
        if len(p) == 3:
            labels[p[2]] = int(p[0], 16)
    return data, labels


def asm_base(name, seg):
    spec = json.load(open(ROOT / f'tools/reasm_specs/code{seg}.json'))
    return int(spec['regions'][0][0], 16)


# ------------------------------------------------------------------ the link
def banners(src):
    """(name, segment, offset) of every routine a source's banner lines place."""
    text = (SRC / src).read_text()
    out = sorted({(m.group(1), int(m.group(2)), int(m.group(3), 16))
                  for m in re.finditer(r'(\w+), (\d+):0x([0-9a-f]+)\b', text)})
    if not out:                       # FigureSkating.pas: `ISKATE, 0x059e`
        out = [(m.group(1), 7, int(m.group(2), 16))
               for m in re.finditer(r'^  (\w+), 0x([0-9a-f]+) ', text, re.M)]
    return out


def declared(f):
    """{8-letter name: name} of the routines a test source declares or defines."""
    files = [TEST / f'{f}.text'] + sorted(TEST.glob(f'{f}_[0-9].text'))
    if f == 'kernel':
        files += sorted(TEST.glob('kb[0-9].text'))
    if f == 'wgmain':
        files.append(TEST / 'wgglob.text')
    out = {}
    for p in files:
        for m in re.finditer(r'\b(?:PROCEDURE|FUNCTION)\s+([A-Za-z][A-Za-z0-9_]*)', p.read_text(), re.I):
            out.setdefault(m.group(1).upper()[:8], m.group(1))
    return out


def jt_entries():
    return [l.split() for l in (ROOT / 'tools/link/jumptable.txt').read_text().splitlines()
            if l.strip() and not l.startswith('#')]


def original_codes():
    h, disk, tags = B.dc42_read(IMAGE)
    fs = B.MFS(disk, tags)
    app = next(e for *_, e in fs.entries() if e['name'] == 'WinterGames')
    r = B.rsrc_parse(fs.read_fork(app['rstblk'], app['rlglen']))
    return {x[0]: x[3] for rt, lst in r['types'] if rt == b'CODE' for x in lst}


def norm(name):
    return name.upper().replace('%', '_')


def main():
    args = [a for a in sys.argv[1:] if not a.startswith('--')]
    out_image = args[0] if args else None
    glob_json = json.load(open(ROOT / 'docs/globals.json'))['globals']
    gtab = {g[2].upper(): g[0] for g in glob_json}
    qd = gtab['QD']
    for n, o in QD.items():
        gtab.setdefault(n.upper(), qd + o)

    # --- the pieces of each segment: compiled modules and assembly
    pieces = {}            # seg -> list of dicts: start(expected), code, kind, ...
    for f, unit, segs, src, glob_src, args in UNITS:
        ren = renames(args, src)
        decl = declared(f)
        lay = Layout()
        layout = {'own': lay.globals((TEST / f'{glob_src}.text').read_text())}
        names = banners(src)
        mods = obj_modules(TEST / f'{f}.obj', unit)
        for mod in mods:
            short = mod['name']
            full = ren.get(short, short)
            cand = [b for b in names if b[0].upper() == full.upper()] or \
                   [b for b in names if b[0].upper()[:8] == full.upper()[:8]
                    and b[0].lower() not in ren.values()]
            if f == 'wgmain':
                cand = [('Main', 1, 0)]
            if len(cand) != 1:
                sys.exit(f'{f}: cannot place module {short} ({full}): {cand}')
            name, seg, off = cand[0]
            mod['d3'] = save_d3(mod)
            if mod['d3'] and '-v' in sys.argv:
                print(f'  D3 saved in {f} {short}')
            pieces.setdefault(seg, []).append(dict(kind='pascal', name=name, short=short,
                                                   unit=f, ren=ren, decl=decl, layout=layout, at=off,
                                                   mod=mod, code=bytearray(mod['code'])))
    asm = {}
    for name, seg in ASM:
        data, labels = assemble(name)
        asm[seg] = (name, data, labels)

    # --- lay each segment out: pieces end to end in banner order; in CODE 1, 3 and 4
    # the assembly source spans the segment, and the compiled routines take the place
    # of the instructions at their offset
    layout_seg, symbols = {}, {}
    segs = sorted(set(pieces) | set(asm))
    for seg in segs:
        ps = sorted(pieces.get(seg, []), key=lambda p: p['at'])
        if seg in asm and asm[seg][0] in ('MainSegment.a', 'SoundDriver.a', 'Kernel.a'):
            name, data, labels = asm[seg]
            body = bytearray(data)
            for p in ps:
                a, n = p['at'], len(p['code'])
                p['base'] = a
            layout_seg[seg] = (body, ps)
            for l, o in labels.items():
                symbols.setdefault(norm(l), (seg, o))
        else:
            body = bytearray()
            if seg in asm and asm[seg][0] != 'SetupTail.a':     # a head
                name, data, labels = asm[seg]
                body += data
                for l, o in labels.items():
                    symbols.setdefault(norm(l), (seg, o))
            for p in ps:
                if p['at'] != len(body):
                    sys.exit(f'CODE {seg}: {p["name"]} would start at 0x{len(body):x}, '
                             f'its source says 0x{p["at"]:x}')
                p['base'] = len(body)
                body += p['code']
            if seg in asm and asm[seg][0] == 'SetupTail.a':     # a tail
                name, data, labels = asm[seg]
                for l, o in labels.items():
                    symbols.setdefault(norm(l), (seg, len(body) + o))
                body += data
            layout_seg[seg] = (body, ps)
        for p in ps:
            symbols[norm(p['name'])] = (seg, p['base'])
    # a routine compiled under its MacsBug name is called by its other name and the other
    # way round: docs/symbols.json holds both ([name, MacsBug name])
    for v in json.load(open(ROOT / 'docs/symbols.json')).values():
        if isinstance(v, list):
            a, b = norm(v[0]), norm(v[1])
            if b in symbols:
                symbols.setdefault(a, symbols[b])
            elif a in symbols:
                symbols.setdefault(b, symbols[a])
    # 8-letter names that are unique
    by8 = {}
    for k, v in symbols.items():
        by8.setdefault(k[:8], set()).add(v)

    if '--write-jumptable' in sys.argv:
        # one-time: name the entries of the game's jump table, in its order
        c0 = original_codes()[0]
        n = struct.unpack('>I', c0[8:12])[0] // 8
        rev = {}
        for k, v in symbols.items():
            rev.setdefault(v, k)
        for p in pieces_all(pieces):           # prefer the routines' own spelling
            rev[(q_seg(pieces, p), p['base'])] = p['name']
        lines = ['# The jump table of CODE 0, in order: segment and routine. The order is the',
                 '# linker\'s and is not in the sources; tools/link_game.py builds CODE 0 and the',
                 '# segment headers from this list (written by link_game.py --write-jumptable).']
        for i in range(n):
            off, _, seg, _ = struct.unpack('>HHHH', c0[16 + 8 * i:24 + 8 * i])
            lines.append(f'{seg:2} {rev[(seg, off)]}')
        (ROOT / 'tools/link/jumptable.txt').write_text('\n'.join(lines) + '\n')
        print(f'wrote tools/link/jumptable.txt, {n} entries')
        return

    # --- the jump table
    jt = []
    for seg, name in jt_entries():
        tgt = symbols.get(norm(name))
        if tgt is None or tgt[0] != int(seg):
            sys.exit(f'jump table: {name} is not a routine of CODE {seg}: {tgt}')
        jt.append(tgt)
    jt_slot = {t: 32 + 8 * i + 2 for i, t in enumerate(jt)}

    # --- fill the linker fields
    problems = []
    for seg in segs:
        body, ps = layout_seg[seg]
        for p in ps:
            code, mod, base = p['code'], p['mod'], p['base']
            local = {q['short']: (seg, q['base']) for q in ps if q['unit'] == p['unit']}
            for ref, offs in mod['refs']:
                tgt = None
                for q in pieces_all(pieces):
                    if q['unit'] == p['unit'] and q['short'] == ref:
                        tgt = (q_seg(pieces, q), q['base'])
                if tgt is None:
                    full = norm(p['ren'].get(ref) or p['decl'].get(ref, ref))
                    tgt = symbols.get(full)
                    if tgt is None and len(by8.get(full[:8], ())) == 1:
                        tgt = next(iter(by8[full[:8]]))
                if tgt is None:
                    problems.append(f'CODE {seg} {p["name"]}: call to {ref} not resolved')
                    continue
                for o in offs:
                    op = int.from_bytes(code[o - 2:o], 'big')
                    if tgt[0] == seg:
                        disp = tgt[1] - (base + o)
                    else:
                        if tgt not in jt_slot:
                            problems.append(f'CODE {seg} {p["name"]}: {ref} in CODE {tgt[0]} '
                                            f'has no jump-table entry')
                            continue
                        a5 = C.PC_TO_A5.get(op)
                        if a5 is None:
                            problems.append(f'CODE {seg} {p["name"]}+{o:x}: opcode {op:04x}')
                            continue
                        code[o - 2:o] = a5.to_bytes(2, 'big')
                        disp = jt_slot[tgt]
                    code[o:o + 2] = struct.pack('>h', disp)
            for o, u in zip(mod['globals'], mod['gunits']):
                lay = p['layout']['own']
                uo = struct.unpack('>h', bytes(code[o:o + 2]))[0]
                op = int.from_bytes(code[o - 2:o], 'big')
                # LEA of an array whose index starts above 0: the compiler takes the
                # address of element 0, below the array (players[i] is players-36+36*i)
                hit = [(n, s, uo - s0) for n, (s0, s, arr) in lay.items()
                       if isinstance(arr, tuple) and arr[0] and uo == s0 - arr[0] * arr[1]
                       and scaled(code, o + 2, arr[1])]
                if op & 0xF1FF == 0x41ED and not hit:
                    # a set operation takes the address just past the set (%_DIFF, IN)
                    hit = [(n, s, uo - s0) for n, (s0, s, arr) in lay.items()
                           if arr == 'set' and uo == s0 + s]
                if not hit or op & 0xF1FF != 0x41ED:
                    hit = [(n, s, uo - s0) for n, (s0, s, arr) in lay.items() if s0 <= uo < s0 + s]
                if not hit:     # LEA just past the end of a set (%_DIFF)
                    hit = [(n, s, uo - s0) for n, (s0, s, arr) in lay.items() if uo == s0 + s]
                if len(hit) != 1:
                    problems.append(f'CODE {seg} {p["name"]}+{o:x}: unit offset {uo} is {hit}')
                    continue
                n, s, delta = hit[0]
                g = gtab.get(ALIAS.get(n, n).upper())
                if g is None:
                    problems.append(f'CODE {seg} {p["name"]}: global {n} has no A5 offset')
                    continue
                code[o:o + 2] = struct.pack('>h', g + START.get(n, 0) + delta)
            body[base:base + len(code)] = code
    for x in problems:
        print('  ' + x)

    # --- CODE resources
    orig = original_codes()
    built = {}
    jtbytes = b''.join(struct.pack('>HHHH', off, 0x3F3C, s, 0xA9F0) for s, off in jt)
    below = -min(g[0] for g in glob_json)
    built[0] = struct.pack('>IIII', 32 + len(jtbytes), below, len(jtbytes), 32) + jtbytes
    for seg in range(1, max(orig) + 1):
        first = next((i for i, t in enumerate(jt) if t[0] >= seg), len(jt))
        count = sum(1 for t in jt if t[0] == seg)
        body = layout_seg[seg][0] if seg in layout_seg else b''
        built[seg] = struct.pack('>HH', first * 8, count) + bytes(body)
    same = 0
    for seg in sorted(orig):
        a, b = built.get(seg, b''), orig[seg]
        if a == b:
            same += 1
            print(f'CODE {seg:2}  {len(a):5} bytes  identical')
        else:
            n = next((i for i in range(min(len(a), len(b))) if a[i] != b[i]), min(len(a), len(b)))
            print(f'CODE {seg:2}  {len(a):5} bytes  DIFFERS at 0x{n:x} (game {len(b)} bytes): '
                  f'{a[n:n + 8].hex()} / {b[n:n + 8].hex()}')
    print(f'{same} of {len(orig)} CODE resources identical; {len(problems)} link problems')
    if out_image:
        write_image(built, out_image)


def write_image(built, path):
    """The unprotected image with every resource fork of the game rebuilt: the CODE
    resources from the linker, the rest from the Rez sources. The files keep their dates,
    so identical resources give an identical image."""
    header, disk, tags = B.dc42_read(IMAGE)
    fs = B.MFS(disk, tags)
    forks = rez_game.build_forks(built)
    game = rez_game.image_forks(set(forks))
    for name, fork in forks.items():
        print(f'{name:12} {len(fork):6} bytes  '
              + ('identical' if fork == game[name] else 'DIFFERS'))
        put_fork(fs, name, fork)
    fs.flush_map()
    B.dc42_write(path, header, disk, tags, 'Winter Games')
    same = open(path, 'rb').read() == open(IMAGE, 'rb').read()
    print(f'wrote {path}' + (', identical to the unprotected image' if same else ''))


def put_fork(fs, name, fork):
    """Write a resource fork into the image. One of the same length goes over the old one in
    place, so the rest of its last block keeps the bytes the disk had there."""
    e = next(e for *_, e in fs.entries() if e['name'] == name)
    if len(fork) != e['rlglen']:
        fs.rewrite_rsrc(name, fork, mfs_mtime(fs, name))
        return
    for i, n in enumerate(fs.chain(e['rstblk'])):
        chunk = fork[i * fs.alblksiz:(i + 1) * fs.alblksiz]
        o = fs.blk_off(n)
        fs.disk[o:o + len(chunk)] = chunk


def mfs_mtime(fs, name):
    """The file's modification date, from its MFS directory entry."""
    for sec, p, ln, e in fs.entries():
        if e['name'] == name:
            return struct.unpack('>I', fs.disk[sec * 512 + p + 46:sec * 512 + p + 50])[0]
    raise KeyError(name)


def scaled(code, k, stride):
    """Is an index multiplied by stride (MULS/MULU #stride) within the next 8 words?"""
    for j in range(k, min(k + 16, len(code) - 3), 2):
        w = int.from_bytes(code[j:j + 2], 'big')
        if w & 0xF1FF in (0xC1FC, 0xC0FC) and int.from_bytes(code[j + 2:j + 4], 'big') == stride:
            return True
    return False


def pieces_all(pieces):
    return [q for ps in pieces.values() for q in ps]


def q_seg(pieces, q):
    return next(s for s, ps in pieces.items() if q in ps)


if __name__ == '__main__':
    main()
