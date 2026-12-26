"""Where the race's variables are, by name: a program that grew, or that keeps some of them elsewhere, has them at other
places than the before (docs/driving_proof.md).

variables_before.json has each label of src/race/ram.s and where the before had it. The build that is proven is linked with
all its variables at APART, where nothing else is. So an address there can only be a variable's, and is one the source
names. The proof reads it as the before's address of the same label. An address of the before's variables that is in the
program as a number is one that would not move with them: the proof takes it for something else, which fails.

usage: variables.py --write    writes variables_before.json from build/race/race.elf. That needs a build that has them where the
                               before did: for labels that got new names, or new ones between the old
"""
import bisect
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from proof import race  # noqa: E402
from proof.prove import c, mk  # noqa: E402

RECORD = os.path.join(ROOT, 'tools', 'proof', 'variables_before.json')
APART = 0x4A051608              # no word of the program reads as a place from there on
APART_END = 0x4A060000
UNCACHED = 0x20000000


def before():
    """{label: where the before had it}"""
    return json.load(open(RECORD))


class Linked:
    """The variables of a build linked with them APART."""

    def __init__(self, labels):
        self.names, was = {}, before()
        for name, a in labels.items():
            if APART <= a < APART_END and name and not name.startswith('.'):       # a section has no name
                self.names.setdefault(a, set()).add(name)
        self.at = sorted(self.names)
        self.was = [{was[n] for n in self.names[a] if n in was} for a in self.at]
        self.ends = {a: b for a, b in zip(sorted(set(was.values())), sorted(set(was.values()))[1:])}

    def label(self, v):
        """(the labels at or before an address of a variable, how far past them it is)"""
        i = bisect.bisect_right(self.at, v) - 1
        return (self.names[self.at[i]], v - self.at[i]) if i >= 0 else (set(), 0)

    def value(self, v):
        """A constant of the program, as the before's."""
        a = v & ~UNCACHED
        if race.END <= a < race.VARIABLES_END:
            return mk('x', 1, ('a variable\'s address as a number', v))
        if not APART <= a < APART_END:
            return c(v)
        i = bisect.bisect_right(self.at, a) - 1
        if i >= 0 and len(self.was[i]) == 1:
            was, = self.was[i]
            if a - self.at[i] <= max(self.ends.get(was, was) - was - 1, 0):
                return c(was + a - self.at[i] | v & UNCACHED)
        return mk('x', 1, ('a variable the before hasn\'t got', v))


def stretches(labels):
    """[(the before's first, how many bytes, where the program with these labels has them)], and the labels it lacks."""
    was, out = before(), []
    at = sorted(was.items(), key=lambda x: x[1])
    ends = sorted(set(was.values()))
    lacks = [n for n, _ in at if n not in labels]
    for name, a in at:
        if name not in labels or a >= race.VARIABLES_END:
            continue
        end = next((e for e in ends[bisect.bisect_right(ends, a):]), race.VARIABLES_END)
        if out and out[-1][0] + out[-1][1] == a and out[-1][2] + out[-1][1] == labels[name]:
            out[-1][1] += end - a
        elif not out or a >= out[-1][0] + out[-1][1]:
            out.append([a, end - a, labels[name]])
    return [tuple(x) for x in out], lacks


def pairs(labels):
    """{an address of the before's variables: where the program with these labels has it}, byte by byte."""
    return {a + i: to + i for a, n, to in stretches(labels)[0] for i in range(n)}


def main():
    if sys.argv[1:] != ['--write']:
        raise SystemExit(__doc__)
    labels = race.race_syms.elf_labels(os.path.join(ROOT, 'build', 'race', 'race.elf'))
    if (labels['race_ram'], labels['race_ram_end']) != (race.END, race.VARIABLES_END):
        raise SystemExit('the build in build/race hasn\'t got its variables where the before did')
    names = {n: a for n, a in labels.items() if race.END <= a <= race.VARIABLES_END and re.fullmatch(r'[A-Za-z_]\w*', n)
             and n != 'program_end'}
    with open(RECORD, 'w', newline='\n') as f:
        json.dump(dict(sorted(names.items(), key=lambda x: (x[1], x[0]))), f, indent=0)
        f.write('\n')


if __name__ == '__main__':
    main()
