#!/usr/bin/env python3
"""The arcade's dance of the GAME OVER letters: checks that src/race/hud/game_over_letters.c has every one of its targets.

usage: game_over_letters.py DIR       DIR: the arcade's program and data, as tools/i960dis.py takes them

The arcade (00223EC8 to 00224200) gives each letter a target: its place across, its depth, how fast it goes there (0: it stays) and two
angles. 57.5 times a second a letter goes an eighth of the way there and a quarter of the turn. A list says from which step on
which eight targets hold: 0280EF08 when time runs out, 0280EFB0 when the race is done. The first step has 0280F098. The C file has the
same by rule, read from its tables here. docs/game_over.md has what it looks like and when.
"""
import os
import re
import struct
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SOURCE = os.path.join(ROOT, 'src', 'race', 'hud', 'game_over_letters.c')
DATA = 0x02000000
LISTS = (0x0280EF08, 0x0280EFB0)
END = 10000
DEPTH = 0.6


def targets(data, at):
    """[(step, [(across, depth, speed, turn, spin) of the eight letters])]"""
    out = []
    while True:
        step, where = struct.unpack_from('<iI', data, at - DATA)
        if step == END:
            return out
        out.append((step, [struct.unpack_from('<3f2h', data, where - DATA + 16 * n) for n in range(8)]))
        at += 8


def numbers(text, name):
    body = re.search(r'\b%s(?:\[\d\])+ = (\{.*?\});' % name, text, re.S).group(1)
    return [int(v, 0) for v in re.findall(r'-?(?:0x[0-9A-Fa-f]+|\d+)', body)]


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    data = open(os.path.join(sys.argv[1], 'main_data.bin'), 'rb').read()
    text = open(SOURCE).read()
    home, turned = numbers(text, 'HOME'), numbers(text, 'TURNED')
    swap, swap_turned = numbers(text, 'SWAP'), numbers(text, 'SWAP_TURNED')
    wrong = 0

    def same(step, n, what, ours, arcade, near=0):
        nonlocal wrong
        if abs(ours - arcade) > near:
            wrong += 1
            print(f'from step {step}, letter {n}: {what} is {ours} here and {arcade} there')

    for done, at in enumerate(LISTS):
        for step, eight in targets(data, at):
            for n, (across, depth, speed, turn, spin) in enumerate(eight):
                x, a, b, held = home[n], 0, 0, False
                if step < 337:
                    if done:
                        if step < 215 + 15 * n:
                            x, b = -x, -0x8000
                    elif step >= 215 + 15 * n:
                        a = turned[n]
                    held = step < 27 * n or step >= 215 and not done
                elif step < 412:
                    second = step == 362
                    if done:
                        x, a = home[swap[8 * second + n]], swap_turned[8 * second + n]
                    else:
                        b = 0x7FFF if second else 0x4000
                same(step, n, 'whether it stays', held, speed == 0)
                same(step, n, 'the turn', a, turn)
                same(step, n, 'the spin', b, spin)
                if not held:
                    same(step, n, 'the place', x, round(across * 65536), 1)
                    same(step, n, 'the depth', DEPTH, depth, 0.016)     # a letter that crosses passes just before or behind another
    sys.exit(f'{wrong} targets differ' if wrong else print('every target of both dances is as in the arcade'))


if __name__ == '__main__':
    main()
