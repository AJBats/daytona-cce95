#!/usr/bin/env python3
"""Build a program with everything in it moved, to test that its source has every address right.

usage: move_prog.py <name> [--seed N] [--most BYTES] [--tools PREFIX]

Writes build/<name>_moved/<name>.bin and .elf: src/<name> with 4 to 60 bytes (--most) put in front of each file after the
first. They hold FFFF, which is no instruction, so code that goes where something was stops the program at
once, with the crash screen. An address the source has as a number still leads to the old place, and shows.
Where the assembler can't reach over the bytes, because the two files share constants or branch to each
other, none are put; how many is printed. Of tuning, which has no room for more, the files change places. The
race's variables, right behind its tables, move with them. The result is for a test disc: make moved, or make disc MENU=build/menu_moved/menu.bin
"""
import argparse
import os
import random
import re
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import main_syms  # noqa: E402
import tuning_syms  # noqa: E402
from build_prog import ALONE, BASES, OVERLAY, ROOM  # noqa: E402
from build_race import ROOT, TOOLS  # noqa: E402
from race_syms import elf_labels  # noqa: E402


# what stands past a program's end and doesn't move with it: where, and what of the program's own is before it
WALLS = {'main': (0x0601B000, 2, 'the race\'s drawing lists'),
         'result2p': (0x0609B000, 0x9C, 'our pictures\' code (tools/name_pictures.py)')}


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('name')
    ap.add_argument('--seed', type=int, default=1)
    ap.add_argument('--most', type=int, default=60, help='the most bytes between two files, 60 unless given')
    ap.add_argument('--tools', default=TOOLS)
    a = ap.parse_args()
    base = BASES.get(a.name, OVERLAY)
    lines = open(os.path.join(ROOT, 'src', a.name, a.name + '.s')).read().splitlines()
    files = [i for i, line in enumerate(lines) if '.include' in line]
    if a.name == 'race':    # what the main program enters by address stays, and the names have no bytes
        files = files[next(n for n, i in enumerate(files) if 'race/pause_step.s' in lines[i]):]
    rnd = random.Random(a.seed)
    pads = {i: 4 * rnd.randint(1, a.most // 4) for i in files[1:]}
    if a.name in ROOM:      # no room for bytes in between: its files the other way round
        pads = dict.fromkeys(files, 0)
        for i, line in zip(files, [lines[i] for i in files][::-1]):
            lines[i] = line
    out = os.path.join(ROOT, 'build', a.name + '_moved')
    os.makedirs(out, exist_ok=True)
    stem = os.path.join(out, a.name)
    at = {re.search(r'"(.*)"', lines[i])[1]: n for n, i in enumerate(files)}
    while True:
        text = []
        for i, line in enumerate(lines):
            if pads.get(i):
                text += ['    .balign 4, 0xFF', f'    .fill {pads[i] // 2}, 2, 0xFFFF']
            text.append(line)
        open(stem + '.s', 'w').write('\n'.join(text) + '\n')
        r = subprocess.run([a.tools + 'as', '-big', '-L', '-I', ROOT, stem + '.s', '-o', stem + '.o'],
                           capture_output=True, text=True)
        # a branch or a constant too far away, or a branch the assembler made longer: less in between
        bad = {at[f] for f in re.findall(r'(src/\S+\.s):\d+: (?:Error|Warning: overflow)', r.stderr) if f in at}
        if not bad:
            break
        for n in bad:
            left = [i for i in range(len(files)) if pads.get(files[i])]
            if not left:
                sys.exit(r.stderr[:3000])
            pads[files[min(left, key=lambda i: abs(i - n - .5))]] = 0
    if r.returncode:
        sys.exit(r.stderr[:3000])
    names = [] if a.name in ALONE else [main_syms.linker_names(stem + '_main.ld')]
    script = 'overlay.ld'
    if a.name == 'race':
        script = os.path.join('race', 'race.ld')
        names.append(tuning_syms.linker_names(stem + '_tuning.ld'))
    for cmd in ([a.tools + 'ld', f'--defsym=program_base={base:#x}', '-T', os.path.join(ROOT, 'src', script), stem + '.o', *names, '-o', stem + '.elf'],
                [a.tools + 'objcopy', '-O', 'binary', stem + '.elf', stem + '.bin']):
        subprocess.run(cmd, check=True)
    data = open(stem + '.bin', 'rb').read()
    data = data[:elf_labels(stem + '.elf')['program_end'] - base]
    open(stem + '.bin', 'wb').write(data)
    if len(data) > ROOM.get(a.name, len(data)):
        sys.exit(f'{len(data)} bytes, and there is room for {ROOM[a.name]}')
    wall, own, what = WALLS.get(a.name, (0, 0, ''))
    if wall and base + len(data) + own > wall:
        sys.exit(f'{len(data)} bytes run into {what} at {wall:08X}: use a smaller --most')
    if a.name in ROOM:
        print(f'{stem}.bin: {len(data)} bytes; its {len(files)} files the other way round')
        return
    kept = [lines[i].split('"')[1] for i in files[1:] if not pads[i]]
    names = [os.path.basename(k)[:-2] for k in kept]
    print(f'{stem}.bin: {len(data)} bytes; {len(files) - 1 - len(kept)} files moved apart, '
          f'{len(kept)} beside the one before: {" ".join(names[:30])}{" ..." if names[30:] else ""}')


if __name__ == '__main__':
    main()
