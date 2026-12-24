#!/usr/bin/env python3
"""Build the sound driver, build/sound/sound.bin (DAYTONA/SDDRVS.TSK), from its source, src/sound.

usage: build_sound.py [--expect SHA1] [--check PREFIX]

The sound CPU is a 68000. Python alone assembles it (tools/m68k_as.py). --check also has the GNU binutils for the 68000 do it, by
their path and prefix (m68k-linux-gnu-), and fails if they make a different file. build/sound/sound.map gets every label.
"""
import argparse
import hashlib
import os
import re
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import m68k_as  # noqa: E402
from build_race import ROOT  # noqa: E402

SOURCE = 'src/sound/sound.s'
OUT = os.path.join('build', 'sound')
LIMIT = 0x6F00                  # the engine's memory, which the race writes


def labels():
    """Every label of the driver, name to its address in sound memory: for the code that tone bank 0 brings."""
    return m68k_as.assemble(SOURCE, ROOT)[1]


def gnu(prefix):
    # GNU makes 0x0(a4) into (a4) unless it's told the size of the zero
    lines = [re.sub(r'(?<![\w)])0x0\((a[0-7])\)', r'(0x0.w,\1)', line) for _, _, line in m68k_as.read(SOURCE, ROOT)]
    with tempfile.TemporaryDirectory() as tmp:
        s, o, b = (os.path.join(tmp, 'sound' + x) for x in ('.s', '.o', '.bin'))
        open(s, 'w').write('\n'.join(lines) + '\n')
        subprocess.run([prefix + 'as', '-m68000', '--register-prefix-optional', s, '-o', o], check=True)
        subprocess.run([prefix + 'ld', '-Ttext=0', '-e', '0', '--oformat', 'binary', o, '-o', b], check=True)
        return open(b, 'rb').read()


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--expect', help='fail unless the result has this SHA-1')
    ap.add_argument('--check', metavar='PREFIX', help='compare with what the GNU assembler makes')
    a = ap.parse_args()
    data, names = m68k_as.assemble(SOURCE, ROOT)
    if len(data) > LIMIT:
        sys.exit(f'the driver ends at {len(data):X}, past {LIMIT:X} where the engine has its memory')
    out = os.path.join(ROOT, OUT)
    os.makedirs(out, exist_ok=True)
    open(os.path.join(out, 'sound.bin'), 'wb').write(data)
    with open(os.path.join(out, 'sound.map'), 'w') as f:
        f.writelines(f'{at:04X} {name}\n' for name, at in sorted(names.items(), key=lambda x: x[1]))
    sha = hashlib.sha1(data).hexdigest()
    print(f'{os.path.join(out, "sound.bin")}: {len(data)} bytes, sha1 {sha}')
    if a.expect and sha != a.expect:
        sys.exit(f'expected {a.expect}')
    if a.check:
        if gnu(a.check) != data:
            sys.exit('the GNU assembler makes a different file')
        print('the GNU assembler makes the same file')


if __name__ == '__main__':
    main()
