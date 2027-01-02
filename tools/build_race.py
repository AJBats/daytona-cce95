#!/usr/bin/env python3
"""Build the race program, build/race/race.bin (DAYTONA/RACE.BIN), from src/race.

usage: build_race.py [--tools PREFIX] [--master FILE] [--out FILE] [--expect SHA1]

Assembles src/race/race.s, which includes the rest, and links it with src/race/race.ld,
with the SH-2 binutils (PREFIX: their path and prefix; tools/sh-gcc's by default). It
needs no file from CCE's disc, only the builds of the main program and of CMVDATA.BIN's
tables, for where things are in them (tools/main_syms.py, tools/tuning_syms.py). The .elf beside the .bin holds every label, where
tools/race_syms.py looks addresses up.
"""
import argparse
import hashlib
import os
import re
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import main_syms  # noqa: E402
import tuning_syms  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TOOLS = os.path.join(ROOT, 'tools', 'sh-gcc', 'bin', 'sh2eb-elf-')
# C files of src/race, compiled to assembly that race.s includes, so that it still assembles as one
C_FILES = {'src/race/ai/arcade_ai.c': 'build/race/arcade_ai.s',
           'src/race/sound/coach.c': 'build/race/coach.s',
           'src/race/sound/arcade_lines.c': 'build/race/arcade_lines.s',
           'src/race/hud/game_over_letters.c': 'build/race/game_over_letters.s'}


def compile_c(tools=TOOLS):
    for source, out in C_FILES.items():
        out = os.path.join(ROOT, out)
        os.makedirs(os.path.dirname(out), exist_ok=True)
        subprocess.run([tools + 'gcc', '-m2', '-mb', '-Os', '-Wall', '-Werror', '-fomit-frame-pointer', '-ffreestanding',
                        '-fno-asynchronous-unwind-tables', '-fno-ident', '-S', os.path.join(ROOT, source), '-o', out],
                       env=dict(os.environ, PATH=os.path.dirname(tools) + os.pathsep + os.environ['PATH']), check=True)
        # GCC numbers its labels from .L1 in every file, and race.s takes them all in
        with open(out) as f:
            text = f.read()
        # It names the source with its folder where the C has asm in it. The file is to be the same wherever it is compiled
        text = text.replace(os.path.join(ROOT, source), source)
        with open(out, 'w') as f:
            f.write(re.sub(r'\.L(?=\d)', '.L_%s_' % os.path.basename(out)[:-2], text))


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--tools', default=TOOLS)
    ap.add_argument('--master', default=os.path.join(ROOT, 'src', 'race', 'race.s'))
    ap.add_argument('--out', default=os.path.join(ROOT, 'build', 'race', 'race.bin'))
    ap.add_argument('--expect', help='fail unless the result has this SHA-1')
    a = ap.parse_args()
    os.makedirs(os.path.dirname(os.path.abspath(a.out)), exist_ok=True)
    stem = os.path.splitext(a.out)[0]
    compile_c(a.tools)
    for cmd in ([a.tools + 'as', '-big', '-L', '-I', ROOT, a.master, '-o', stem + '.o'],
                [a.tools + 'ld', '-T', os.path.join(ROOT, 'src', 'race', 'race.ld'), stem + '.o',
                 main_syms.linker_names(stem + '_main.ld'), tuning_syms.linker_names(stem + '_tuning.ld'),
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
