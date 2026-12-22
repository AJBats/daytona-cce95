#!/usr/bin/env python3
"""Check that the race program still means the same with its functions moved.

For the race program as it was before its code caves went. The addresses
below are that build's: tools/driving_test.py is the check now.

usage: check_moves.py [--extracted DIR] [--built DIR] [--tools PREFIX] [--fit] [phase ...]

Builds src/race with 4 bytes added in front of every 8th function (phase 0-7
picks which), then compares it with the unmoved build: every instruction that
tools/cave_check.py finds live must be the same one, with its
branch or literal at the moved target, and every pointer into the program must
follow what it points at. Needs CCE's files in extracted/cce and ours in
build/cce_files. It also wants every file of src/race to start where the code
before it has ended: nothing could go between two that one runs through. It
doesn't run anything: tools/race_compare.py does.

--fit makes builds for that boot. CCE's variables start right after the
program, so it can't grow: these leave out five dead functions (DROPPED) to make
room for the padding, and end at the usual size. Every function past the pinned
block then sits at a new address. They go to build/moves/fit<phase>.bin, with the
.elf make disc RACE= takes the new addresses from.
"""
import argparse
import bisect
import os
import re
import struct
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import build_race  # noqa: E402
import cave_check  # noqa: E402

BASE, PINNED, END = 0x06028000, 0x06029810, 0x06051608
RACE = 'DAYTONA/RACE.BIN'
# The addresses here are the first build's from source.
# Words that look like pointers and are data
LOOKALIKES = {0x0602CE4C, 0x0604CA18, 0x0604FEA8, 0x06050004, 0x060500AC}
# Tables cave_check.py's trace takes for code
TABLES = [(0x06035314, 0x0603533C), (0x0604D1CC, 0x0604D380), (0x0604D3C0, 0x0604D438), (0x0604F684, END)]
# 060353EA's bra to steering_choice_gains_hook (060363E8) is 4 bytes from its limit: no room between them
TIGHT = (0x060353EA, 0x0603631C)
CACHE_THROUGH = 0x20000000
# CCE functions nothing calls, branches to, points at or loads from
DROPPED = (0x0602A8F8, 0x0602AB90, 0x0603DB12, 0x0603FD20, 0x0603FDD8)


def target(w, pc):
    h = w >> 12
    if h == 8 and w >> 8 & 15 in (9, 11, 13, 15):
        return pc + 4 + 2 * ((w & 255) - 256 * (w >> 7 & 1))
    if h in (0xA, 0xB):
        return pc + 4 + 2 * ((w & 4095) - 4096 * (w >> 11 & 1))
    if h == 9:
        return pc + 4 + 2 * (w & 255)
    if h == 0xD or w >> 8 == 0xC7:
        return (pc & ~3) + 4 + 4 * (w & 255)
    return None


def runs_on(code, at, live):
    """Whether live code just before at goes on into it, or at is a branch's delay slot."""
    def never_back(w):      # bra, rts, rte, jmp, braf: a bsr or jsr comes back
        return w >> 12 == 0xA or w in (0x000B, 0x002B) or w & 0xF0FF in (0x402B, 0x0023)

    def delayed(w):         # what has a delay slot
        return never_back(w) or w >> 12 == 0xB or w & 0xF0FF in (0x400B, 0x0003) or w >> 8 in (0x8D, 0x8F)
    word = lambda x: struct.unpack_from('>H', code, x - BASE)[0]
    if at - 2 not in live:
        return False
    return delayed(word(at - 2)) or not (at - 4 in live and never_back(word(at - 4)))


def build(master, out, tools):
    subprocess.run([sys.executable, os.path.join(ROOT, 'tools', 'build_race.py'), '--tools', tools,
                    '--master', master, '--out', out], check=True, stdout=subprocess.DEVNULL)
    return open(out, 'rb').read()


def symbols(elf, tools):
    nm = subprocess.run([tools + 'nm', elf], check=True, capture_output=True, text=True).stdout
    return {p[2]: int(p[0], 16) for p in map(str.split, nm.splitlines())}


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--extracted', default='extracted/cce')
    ap.add_argument('--built', default='build/cce_files')
    ap.add_argument('--tools', default=build_race.TOOLS)
    ap.add_argument('--fit', action='store_true')
    ap.add_argument('phases', nargs='*', type=int, default=[])
    a = ap.parse_args()
    out = os.path.join(ROOT, 'build', 'moves')
    os.makedirs(out, exist_ok=True)
    master = os.path.join(ROOT, 'src', 'race', 'race.s')
    text = open(master, encoding='utf-8').read().split('\n')
    old = build(master, os.path.join(out, 'unmoved.bin'), a.tools)
    names = [m[1] for l in text if (m := re.match(r'\s*\.include "src/race/\w+/(\w+)\.s"', l))]
    old_at = symbols(os.path.join(out, 'unmoved.elf'), a.tools)
    starts = [old_at[n] for n in names]

    ours = cave_check.outside_names(a.extracted, a.built)[1][RACE]
    live = sorted(x for x in cave_check.Traced([old], BASE, ours).code
                  if not any(lo <= x < hi for lo, hi in TABLES))
    ends = dict(zip(starts, starts[1:] + [END]))
    dropped = DROPPED if a.fit else ()
    for at in dropped:
        assert not any(at <= x < ends[at] for x in live), f'{at:08X} is live'
    cut = [n for n, s in zip(names, starts) if s >= PINNED and runs_on(old, s, set(live))]
    print(f'{len(names)} files, {len(cut)} start in the middle of running code{": " if cut else ""}{", ".join(cut)}')
    failed = bool(cut)
    for phase in a.phases or range(8):
        lines, k, grown = [], 0, 0
        for l in text:
            m = re.match(r'\s*\.include "src/race/\w+/(\w+)\.s"', l)
            if m:
                k += 1
                at = old_at[m[1]]
                if (at >= PINNED and k % 8 == phase or a.fit and at == PINNED) and not TIGHT[0] < at <= TIGHT[1]:
                    lines += [f'moved_{k}:', '    .space 4']
                    grown += 4
                if at in dropped:
                    # what follows keeps its place in the 4-byte word
                    size = ends[at] - at
                    grown -= size & ~3
                    lines += [f'    .global {m[1]}', f'{m[1]}:'] + ['    .space 2'] * (size % 4 // 2)
                    continue
            lines.append(l)
        if a.fit:
            assert grown <= 0, f'{grown} bytes too long'
            lines += ['moved_end:', f'    .space {-grown}']
        stem = f'{"fit" if a.fit else "moved"}{phase}'
        moved = os.path.join(out, stem + '.s')
        open(moved, 'w', encoding='utf-8').write('\n'.join(lines) + '\n')
        new = build(moved, os.path.join(out, f'{stem}.bin'), a.tools)
        sym = symbols(os.path.join(out, f'{stem}.elf'), a.tools)
        now = [sym[n] for n in names]

        def to(v):
            i = bisect.bisect_right(starts, v) - 1
            return now[i] + v - starts[i]

        bad = []
        for pc in live:
            w, = struct.unpack_from('>H', old, pc - BASE)
            x, = struct.unpack_from('>H', new, to(pc) - BASE)
            t = target(w, pc)
            if w != x if t is None else (w >> 12 != x >> 12 or target(x, to(pc)) != to(t)):
                bad.append(f'{pc:08X}: {w:04X} became {x:04X}')
        ptrs = 0
        for at in range(BASE, END - 3, 4):
            v, = struct.unpack_from('>I', old, at - BASE)
            through, v = v & CACHE_THROUGH, v & ~CACHE_THROUGH
            if PINNED <= v < END and at not in LOOKALIKES:
                ptrs += 1
                y, = struct.unpack_from('>I', new, to(at) - BASE)
                if y != to(v) | through:
                    bad.append(f'{at:08X}: pointer {v | through:08X} became {y:08X}, expected {to(v) | through:08X}')
        still = [n for n, s, t in zip(names, starts, now) if s >= PINNED and s == t and s not in dropped]
        if a.fit and (len(new) != len(old) or still):
            bad.append(f'{len(new)} bytes; not moved: {", ".join(still)}')
        print(f'{stem}: {sum("moved_" in l for l in lines) - a.fit} places padded, {len(live)} live instructions, '
              f'{ptrs} pointers, {len(bad)} wrong')
        for b in bad[:20]:
            print('  ' + b)
        failed |= bool(bad)
    sys.exit(failed)


if __name__ == '__main__':
    main()
