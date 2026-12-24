#!/usr/bin/env python3
"""Build one of the game's programs, build/<name>/<name>.bin, from its source, src/<name>.

usage: build_prog.py <name> [--tools PREFIX] [--expect SHA1] [--define NAME] [--out FOLDER]

  main is DAYTONA/0, menu DAYTONA/SLCT.BIN, name DAYTONA/NAME.BIN, backup DAYTONA/BKUP.BIN,
  result2p DAYTONA/RESULT2P.BIN and ending DAYTONA/ENDING.BIN; tuning is DAYTONA/CMVDATA.BIN, the race's
  tables. The race program has a tool of its own, tools/build_race.py.

Assembles src/<name>/<name>.s, which includes the rest, and links it with src/overlay.ld, with the
SH-2 binutils (PREFIX: their path and prefix; tools/sh-gcc's by default). It needs no file from
CCE's disc. The others need the main program built first, for where things are in it (tools/main_syms.py). The .elf beside the .bin holds every label.
"""
import argparse
import hashlib
import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import main_syms  # noqa: E402
from build_race import ROOT, TOOLS  # noqa: E402
from race_syms import elf_labels  # noqa: E402

# where a program runs; the others all at OVERLAY, one at a time
BASES = {'main': 0x06005200, 'tuning': 0x002DC000}
ALONE = 'main', 'tuning'           # these name nothing in the main program
ROOM = {'tuning': 0x5000}          # the race's sign pictures are loaded right after it
OVERLAY = 0x06028000


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('name')
    ap.add_argument('--tools', default=TOOLS)
    ap.add_argument('--define', help='a name the source tests with .ifdef (VDP1_LATE in src/main)')
    ap.add_argument('--out', help='build/<name> by default')
    ap.add_argument('--expect', help='fail unless the result has this SHA-1')
    a = ap.parse_args()
    base = BASES.get(a.name, OVERLAY)
    out = a.out or os.path.join(ROOT, 'build', a.name)
    os.makedirs(out, exist_ok=True)
    stem = os.path.join(out, a.name)
    # what the program calls and reads in the main program, by label
    names = [] if a.name in ALONE else [main_syms.linker_names(stem + '_main.ld')]
    for cmd in ([a.tools + 'as', '-big', '-L', *(['--defsym', f'{a.define}=1'] if a.define else []), '-I', ROOT, os.path.join(ROOT, 'src', a.name, a.name + '.s'), '-o', stem + '.o'],
                [a.tools + 'ld', f'--defsym=program_base={base:#x}', '-T', os.path.join(ROOT, 'src', 'overlay.ld'), stem + '.o', *names, '-o', stem + '.elf'],
                [a.tools + 'objcopy', '-O', 'binary', stem + '.elf', stem + '.bin']):
        r = subprocess.run(cmd)
        if r.returncode:
            sys.exit(r.returncode)
    data = open(stem + '.bin', 'rb').read()
    data = data[:elf_labels(stem + '.elf')['program_end'] - base]      # the assembler rounds the end up
    if len(data) > ROOM.get(a.name, len(data)):
        sys.exit(f'{len(data)} bytes, and there is room for {ROOM[a.name]}')
    open(stem + '.bin', 'wb').write(data)
    sha = hashlib.sha1(data).hexdigest()
    print(f'{stem}.bin: {len(data)} bytes, sha1 {sha}')
    if a.expect and sha != a.expect:
        sys.exit(f'expected {a.expect}')


if __name__ == '__main__':
    main()
