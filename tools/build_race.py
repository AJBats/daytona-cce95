#!/usr/bin/env python3
"""Build the race program, build/race/race.bin (DAYTONA/RACE.BIN), from src/race.

usage: build_race.py [--tools PREFIX] [--master FILE] [--out FILE] [--expect SHA1]

Every function is assembly, in the form saturn-daytona-cce-re's compiler takes it: this
turns the files into one GNU assembler file and assembles and links it with the SH-2
binutils (PREFIX: their path and prefix; tools/sh-gcc's by default). It needs no file
from CCE's disc. The .elf beside the .bin holds every label, where tools/race_syms.py
looks addresses up.

What it translates:
  int FUN_x(void) asm { ... }     a global label and the body
  __entry_alias__(FUN_x);         a second global label
  .L_pool_x:                      aligned to 4
  .dispatch_table L / .case T     16-bit offsets from the braf or bsrf that
                                  uses the table (the instruction + 4)
"""
import argparse
import hashlib
import os
import re
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TOOLS = os.path.join(ROOT, 'tools', 'sh-gcc', 'bin', 'sh2eb-elf-')


def strip_comments(text):
    text = re.sub(r'/\*.*?\*/', lambda m: '\n' * m[0].count('\n'), text, flags=re.S)
    return re.sub(r'//.*', '', text)


def master(path):
    """The files race.c includes, and functions written in it (tools/check_moves.py's padding)."""
    out = []
    for line in strip_comments(open(path, encoding='utf-8').read()).split('\n'):
        m = re.match(r'#include "(.+)"', line)
        if m:
            out.append((m[1], strip_comments(open(os.path.join(ROOT, m[1]), encoding='utf-8').read())))
        elif line.strip():
            out.append((os.path.basename(path), line))
    return out


def translate(chunks):
    out = []
    lines = [(f, n, l.strip()) for f, t in chunks for n, l in enumerate(t.split('\n'), 1)]
    lines = [x for x in lines if x[2]]
    anchor = {}                         # line index after which an anchor label goes
    for i, (f, n, s) in enumerate(lines):
        if s.startswith('.dispatch_table'):
            label = s.split()[1]
            uses = [j for j, x in enumerate(lines) if re.match(r'mova\s+' + re.escape(label) + r'\s*,', x[2])]
            if len(uses) != 1:
                sys.exit(f'{f}:{n}: {len(uses)} mova instructions load {label}, expected 1')
            j = uses[0]
            while not re.match(r'(braf|bsrf)\b', lines[j][2]):
                j += 1
            anchor.setdefault(j + 1, f'.L_anchor_{j}')   # after the delay slot
            lines[i] = (f, n, f'.dispatch_table {label} {anchor[j + 1]}')
    base = None
    for i, (f, n, s) in enumerate(lines):
        if m := re.match(r'(?:int|void)\s+(\w+)\s*\(void\)\s*(asm|__naked__)\s*\{$', s):
            out.append(f'\t.global {m[1]}\n{m[1]}:')
        elif s in ('}', 'asm {'):
            pass
        elif m := re.match(r'__entry_alias__\((\w+)\);', s):
            out.append(f'\t.global {m[1]}\n{m[1]}:')
        elif s.startswith('.dispatch_table'):
            _, label, base = s.split()
            out.append(f'\t.balign 4\n{label}:')
        elif s.startswith('.case'):
            out.append(f'\t.2byte {s.split()[1]} - {base}')
        elif s == '.end_dispatch':
            base = None
        elif re.match(r'[.\w]+:$', s):
            out.append(('\t.balign 4\n' if s.startswith('.L_pool_') else '') + s)
        elif re.match(r'\.(4byte|2byte|byte|space)\b|[a-z][\w./]*(\s|$)', s) and not s.endswith((';', '{')):
            out.append('\t' + s)
        else:
            sys.exit(f'{f}:{n}: not assembly: {s}')
        if i in anchor:
            out.append(anchor[i] + ':')
    return '\t.text\n' + '\n'.join(out) + '\n'


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--tools', default=TOOLS)
    ap.add_argument('--master', default=os.path.join(ROOT, 'src', 'race', 'race.c'))
    ap.add_argument('--out', default=os.path.join(ROOT, 'build', 'race', 'race.bin'))
    ap.add_argument('--expect', help='fail unless the result has this SHA-1')
    a = ap.parse_args()
    os.makedirs(os.path.dirname(os.path.abspath(a.out)), exist_ok=True)
    stem = os.path.splitext(a.out)[0]
    with open(stem + '.s', 'w', newline='\n') as f:
        f.write(translate(master(a.master)))
    for cmd in ([a.tools + 'as', '-big', '-L', stem + '.s', '-o', stem + '.o'],
                [a.tools + 'ld', '-T', os.path.join(ROOT, 'src', 'race', 'race.ld'), stem + '.o',
                 '-o', stem + '.elf'],
                [a.tools + 'objcopy', '-O', 'binary', stem + '.elf', a.out]):
        r = subprocess.run(cmd)
        if r.returncode:
            sys.exit(r.returncode)
    data = open(a.out, 'rb').read()
    sha = hashlib.sha1(data).hexdigest()
    print(f'{a.out}: {len(data)} bytes, sha1 {sha}')
    if a.expect and sha != a.expect:
        sys.exit(f'expected {a.expect}')
    if a.expect:
        print('byte-identical')


if __name__ == '__main__':
    main()
