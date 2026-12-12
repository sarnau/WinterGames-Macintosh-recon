#!/usr/bin/env python3
"""Build a test version of one of the docs/source files (other than Kernel.pas, see
make_kernel_test.py) that the real Lisa Pascal compiler accepts on its own, as a unit.

The files in docs/source are routines only: what they use from elsewhere is in a comment
block. The test supplies it: the types, globals and Toolbox traps of
extracted/lisaem/test/kernel_head.text (everything before its external routines), plus a
per-file head, NAME_head.text, in three parts:
  {%TYPES}  more types, added to the kernel's
  {%VARS}   more globals
  {%IMPL}   declarations after IMPLEMENTATION: other segments' routines as EXTERNAL, more
            traps as INLINE
The routines follow unchanged, without comments; names that clash in their first 8
characters are renamed (see make_kernel_test.rename8).

Usage: python3 -I tools/make_unit_test.py [--program] [--names] UNITNAME docs/source/FILE.pas [START END]
  START, END: compile only the lines between the one holding START and the one holding END
  A unit of more than LIMIT bytes is split: UNITNAME.text keeps the declarations and goes
  into slot g4, the routines go into UNITNAME_1.text, _2, ... for slots g1, g2, ..., which
  the main file includes.
  --names:   compile with {$D+}, which puts each routine's MacsBug name after its code
             (CODE 7 kept these names)
  --program: make a PROGRAM instead of a unit; the part taken from FILE is then the main
             program's BEGIN ... END. (Main.pas). The globals go into wgglob.text, a unit
             to be compiled from slot g5 first: the program USES g5.OBJ
  writes extracted/lisaem/test/UNITNAME.text (lower case), using unitname_head.text.
"""
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from make_kernel_test import TEST, strip_comments, squeeze, rename8   # noqa: E402


def parts(text):
    out, key = {}, None
    for line in text.splitlines(keepends=True):
        if line.startswith('{%') and line.rstrip().endswith('}'):
            key = line.strip()[2:-1]
            out[key] = ''
        elif key:
            out[key] += line
    return out


def cut(text, start=None, end=None):
    if start:
        text = text[text.index('\n', text.index(start)) + 1:]
    if end:
        text = text[:text.rindex('\n', 0, text.index(end))]
    return text


def main():
    program = sys.argv[1] == '--program'
    if program:
        del sys.argv[1]
    names = sys.argv[1] == '--names'
    if names:
        del sys.argv[1]
    unit, src = sys.argv[1], Path(sys.argv[2])
    # optional: only the part of the source after the line holding argv[3] and before the
    # line holding argv[4] (Main.pas has two compilation units)
    part = sys.argv[3:5]
    kernel = (TEST / 'kernel_head.text').read_text()
    extra = parts((TEST / ('%s_head.text' % unit.lower())).read_text())
    decls = kernel[kernel.index('CONST\n'):kernel.index('PROCEDURE BlockMove')]
    decls = decls.replace('\nVAR\n', '\n' + extra.get('TYPES', '') + 'VAR\n', 1)
    first_trap = decls.index('\nPROCEDURE ', decls.index('\nVAR\n'))
    decls = decls[:first_trap + 1] + extra.get('VARS', '') + decls[first_trap + 1:]
    body = strip_comments(cut(src.read_text(), *part))
    body = re.sub(r'^(?=(?:PROCEDURE|FUNCTION) )', MARK + '\n', body, flags=re.M)
    if program:
        # the globals go into a unit of their own, as in the game, where they belong to
        # units and the linker places them; the program USES its object file, which the
        # compiler writes as g5.OBJ when the unit is compiled from slot g5
        glob = rename8(squeeze('{$D-}\n{$R-}\n{$X-}\nUNIT WGGlob;\nINTERFACE\n' + decls +
                               'IMPLEMENTATION\nEND.\n'))
        (TEST / 'wgglob.text').write_text(glob)
        print('wgglob.text  %d bytes' % len(glob))
        text = ('{$D-}\n{$R-}\n{$X-}\nPROGRAM %s;\nUSES {$U g5.OBJ} WGGlob;\n' % unit +
                extra.get('IMPL', '') + body + '\n')
    else:
        text = ('{$D-}\n{$R-}\n{$X-}\nUNIT %s;\nINTERFACE\n' % unit + decls +
                'IMPLEMENTATION\n' + extra.get('IMPL', '') + body + '\nEND.\n')
    if names:
        text = text.replace('{$D-}', '{$D+}', 1)
    text = rename8(squeeze(text))
    out = TEST / ('%s.text' % unit.lower())
    if len(text) > LIMIT and not program:
        text = split(text, unit.lower())
    text = text.replace(MARK + '\n', '')
    out.write_text(text)
    print('%s  %d bytes' % (out.name, len(text)))


LIMIT = 12000   # a slot holds 13 pages of 1 KB; a text file needs a little room besides
MARK = '(*@*)'  # put before each top-level routine; nested ones are indented in the source


def split(text, name):
    """A unit too big for one slot: the main file keeps everything up to the first routine
    and includes the routines from slots g1, g2, ... (the main file goes into g4). The cuts
    fall between top-level routines, at the marks."""
    first = text.index(MARK)
    tail = text[first:text.rindex('END.')]
    pieces = [MARK + p for p in tail.split(MARK) if p]
    parts, cur = [], ''
    for p in pieces:
        if cur and len(cur) + len(p) > LIMIT:
            parts.append(cur)
            cur = ''
        cur += p
    parts.append(cur)
    inc = ''
    for k, part in enumerate(parts, 1):
        part = part.replace(MARK + '\n', '')
        (TEST / ('%s_%d.text' % (name, k))).write_text(part)
        print('%s_%d.text  %d bytes  (slot g%d)' % (name, k, len(part), k))
        inc += '{$I g%d.text}\n' % k
    return text[:first] + inc + 'END.\n'

if __name__ == '__main__':
    main()
