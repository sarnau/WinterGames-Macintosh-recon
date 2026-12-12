#!/usr/bin/env python3
"""Build extracted/lisaem/test/kernel.text, a version of docs/source/Kernel.pas that the
real Lisa Pascal compiler accepts on its own (no Mac interface units on the Lisa).

kernel_head.text supplies what the USES units and the main program would: the Mac types,
the globals, the Toolbox traps as INLINE, and the routines of other segments. The rest is
Kernel.pas itself, with comments and indentation removed so that it types in faster, and
with these mechanical changes:
  - DrawSpriteSaveUnder is renamed DrwSprSv: Lisa Pascal only looks at the first 8
    characters of a name, and DrawSprite would clash with it (both are assembly routines
    here, only declared);
  - the routines of other segments declared in kernel_head.text get EXTERNAL bodies;
  - other names that clash in their first 8 characters are renamed (see rename8);
  - with --v326, for Lisa Pascal 3.26, which lacks what the game's compiler had: BAND is
    an external function (the game has it inline), and FormatScore and DrawScore are left
    out (3.26 functions cannot return a string).

Usage: python3 -I tools/make_kernel_test.py [--v326]
  By default for Pascal V3.76 of the Workshop 3.9 update, the compiler installed in
  extracted/lisaem/workshop-profile.dc42. --v326 makes the version Lisa Pascal 3.26
  (Workshop 3.0) accepts: BAND external, FormatScore and DrawScore left out.
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / 'docs/source/Kernel.pas'
TEST = ROOT / 'extracted/lisaem/test'


def strip_comments(text):
    out, i, n = [], 0, len(text)
    while i < n:
        if text.startswith('{$', i):              # compiler option: keep
            j = text.index('}', i) + 1
            out.append(text[i:j]); i = j
        elif text[i] == '{':
            i = text.index('}', i) + 1
        elif text.startswith('(*', i):
            i = text.index('*)', i) + 2
        elif text[i] == "'":                      # string literal
            j = text.index("'", i + 1) + 1
            out.append(text[i:j]); i = j
        else:
            out.append(text[i]); i += 1
    return ''.join(out)


def squeeze(text):
    """Collapse runs of white space, but not inside string constants."""
    def one(line):
        return re.sub(r"'[^']*'|\s+", lambda m: m.group(0) if m.group(0)[0] == "'" else ' ',
                      line).strip()
    lines = [one(l) for l in text.splitlines()]
    return '\n'.join(l for l in lines if l) + '\n'


KEYWORDS = {'implementation', 'procedure', 'interface', 'function', 'external',
            'otherwise', 'downto', 'packed'}


def rename8(text):
    """Make every name unique in its first 8 characters, as Lisa Pascal sees it."""
    names = sorted(set(re.findall(r"\b[A-Za-z][A-Za-z0-9_]*\b", text)))
    groups = {}
    for n in names:
        if n.lower() not in KEYWORDS:
            groups.setdefault(n[:8].lower(), set()).add(n.lower())
    taken = set(groups)
    renames = {}
    for key, members in groups.items():
        for k, n in enumerate(sorted(members)[1:], 1):
            alias = '%s%d' % (n[:7 - len(str(k)) + 1], k)
            while alias[:8].lower() in taken:
                k += 10
                alias = '%s%d' % (n[:6], k)
            taken.add(alias[:8].lower())
            renames[n] = alias
    if renames:
        print('renamed:', ', '.join('%s->%s' % kv for kv in sorted(renames.items())))
    return re.sub(r"'[^']*'|\b[A-Za-z][A-Za-z0-9_]*\b",
                  lambda m: m.group(0) if m.group(0)[0] == "'" else
                  renames.get(m.group(0).lower(), m.group(0)), text)


def drop_routine(text, name, keep=False):
    """Remove a routine's body (up to the next top-level one) and, unless keep, its
    declaration; a kept one gets an EXTERNAL body instead."""
    if not keep:
        text = re.sub(r'^(?:PROCEDURE|FUNCTION) %s\b[^\n]*\n' % name, '', text, count=1,
                      flags=re.M)
    decl = re.search(r'^(PROCEDURE|FUNCTION) %s\b' % name, text, re.M)
    m = re.search(r'^(?:PROCEDURE|FUNCTION) %s\b' % name, text[decl.end():] if keep else text,
                  re.M)
    if m:
        base = decl.end() if keep else 0
        nxt = re.search(r'^(?:PROCEDURE|FUNCTION) (?!Append)\w+', text[base + m.end():], re.M)
        stub = '%s %s; EXTERNAL;\n' % (decl.group(1), name) if keep else ''
        text = text[:base + m.start()] + stub + text[base + m.end() + nxt.start():]
    return text


def main():
    src = SRC.read_text()
    native = '--v326' not in sys.argv[1:]
    head = (TEST / 'kernel_head.text').read_text()
    if native:
        head = head.replace('FUNCTION BAND(a, b: LongInt): LongInt;\n', '')
    a = src.index('\nPROCEDURE ShowAltPage;')
    b = src.index('\nIMPLEMENTATION')
    decls = src[a:b]
    body = src[b:]
    ext = re.findall(r'^(?:PROCEDURE|FUNCTION)\s+(\w+)',
                     head[head.index('PROCEDURE BlockMove'):], re.M)
    externals = ''.join('%s %s; EXTERNAL;\n' % (
        'FUNCTION' if re.search(r'FUNCTION\s+%s\b' % n, head) else 'PROCEDURE', n)
        for n in ext)
    body = body.replace('\nIMPLEMENTATION\n', '\nIMPLEMENTATION\n' + externals, 1)
    text = head + strip_comments(decls) + strip_comments(body)
    text = text.replace('DrawSpriteSaveUnder', 'DrwSprSv')
    text = squeeze(text)
    if not native:
        text = drop_routine(text, 'FormatScore')
        text = drop_routine(text, 'DrawScore', keep=True)
    text = rename8(text)
    # Lisa Pascal allows no include file in the interface section: the main file holds
    # everything up to IMPLEMENTATION and the externals; the routines follow in include
    # files of about 2500 bytes (whole routines), kb1.text, kb2.text, ...
    # the routines start with StopInt (4:0x0) and the {$D+} that gives it its MacsBug name
    first = re.compile(r'\n(?:\{\$D\+\}\n)?PROCEDURE StopInt;').search(
        text, text.index('\nIMPLEMENTATION\n')).start() + 1
    head_part, rest = text[:first], text[first:]
    starts = [m.start() for m in re.finditer(r'^(?:PROCEDURE|FUNCTION) \w+[(:;]', rest, re.M)
              if not rest[m.start():].startswith(('PROCEDURE AppendChar', 'PROCEDURE AppendDigit',
                                                  'PROCEDURE Append2Digits'))]
    starts[0] = 0                     # the first chunk keeps a {$D+} in front of StopInt
    starts.append(len(rest))
    parts, chunk = [], 0
    for i in range(len(starts) - 1):
        if starts[i + 1] - starts[chunk] > 2500 or i == len(starts) - 2:
            parts.append(rest[starts[chunk]:starts[i + 1]])
            chunk = i + 1
    names = ['kb%d' % i for i in range(1, len(parts) + 1)]
    for name, part in zip(names, parts):
        (TEST / (name + '.text')).write_text(part)
        print('%-7s %5d bytes' % (name, len(part)))
    # on the Lisa, kbN.text goes into slot gN (tools/lisa_slots.py put ... gN kbN.text) and
    # kernel.text into slot g6: the main file includes the slots by their names
    main_text = head_part + ''.join('{$I g%d.text}\n' % (k + 1) for k in range(len(names)))
    (TEST / 'kernel.text').write_text(main_text)
    print('kernel  %5d bytes' % len(main_text))
    assert head_part + ''.join(parts) == text


if __name__ == '__main__':
    main()
