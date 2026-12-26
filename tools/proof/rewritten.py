"""Files of the race program that do something else than the before's on purpose, in the driving itself.

The proof can't hold them to the before. So the race is built a second time from the same source, but with these
files as they were (OLD_COMMIT): the held build, and that is what is proven, whole. Then the real program is held to
the held build, byte for byte, in all but these files:

- each file's own bytes are written down in rewritten_bytes.txt, with labels where an address goes, and so is how far
  into the file every label in it is. A pointer or a branch into the file has to lead to that place, whatever the build
  says its label is at;
- a label outside these files that they point to counts by its place in the held build, not by its name, and the old file
  has to point to it too, as that is what the proof held to the before;
- everything else has to be the held build's, moved by as much as the files before it grew. A word may differ only
  where the linker or the assembler put an address or a branch, and then both have to lead to the same place.

So one more change in these files fails here, and one anywhere else fails in the proof. The drives run the real
program. What these files do otherwise is proven by nothing: that was looked at and raced (OPEN_ISSUES.md, GitHub 15). DIFFERENCES has what is meant to differ.

usage: rewritten.py --write    writes rewritten_bytes.txt from the source as it is, for a change that was looked at
"""
import bisect
import collections
import hashlib
import os
import re
import subprocess
import sys

import numpy as np

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from proof import changed, main_before, race, variables  # noqa: E402

OLD_COMMIT = '873e2f588d27af65162c9fae83e39a726e63df5d'
WHY = 'each car keeps its own ground record and input counts: two CPUs step two cars at once (GitHub 15); and the Gallop\'s grip limits follow quicker'
# What a player can get from it that the before didn't give, and why that is meant
DIFFERENCES = (
    ('restart', 'a restart from the pause menu starts with clean pedal and steering history; the before carried the last '
                'race\'s over. CCE\'s original starts clean too: that was tested on its disc'),
    ('two players', 'the slow release of the gas and the grid\'s pedals count per player, where both cars shared one count: '
                    'either car\'s pedal can be a step off the before\'s. And each car has its own ground record, where the '
                    'two CPUs, a car each, wrote to one: its pitch can differ from the before\'s'),
    ('the Gallop', 'its grip limits follow by 0.0852 of the way a tick, the before\'s by 0.0421 (src/race/car/grip_filter.s). The '
                   'drives give the before that number too, for this car alone'),
    ('ghost', 'the ghost\'s car drives as it was recorded; before, it and the player\'s car changed each other\'s'),
)
# (file, SHA-1 of its old text, its first label, the first label behind it), in the program's order
FILES = (
    ('src/race/car/car_setup.s', 'f12848ac2bcb6af94bf46fb0efcab092d5cb5de6', 'car_setup', 'autopilot_step'),
    ('src/race/car/grip_filter.s', '43789ea80ad7b5f88518e773d2ce0373ed2e1101', 'grip_filter_grip_filter', 'grip_events'),
    ('src/race/input/steer_hold.s', '937abf2eaa33486adc94fb28b26c1f6529720f24', 'steer_hold_steer_hold', 'grid_input_pad'),
    ('src/race/input/throttle.s', 'e6811fca3936911cdebeedc1f4c32f28fbfd2958', 'throttle_throttle', 'brake_button'),
    ('src/race/input/grid_pedals.s', 'd7a1597b6aa90a830441ff4ee051d6c65df22f80', 'grid_pedals_grid_throttle', 'car_hits_wall'),
    ('src/race/car/ground_pitch.s', 'acab9d91d699ef4ef17ae1aab436a47aa9b63d27', 'ground_pitch_pitch', 'car_from_autopilot'),
)
# What the files keep from tick to tick, or between two of their calls: nothing else reads it, and the drives leave
# the writes to it out. In the before: steer_hold's two slots, throttle's count, grid_pedals' two, ground_pitch's
# record. Now: a label and its bytes.
KEPT_BEFORE = ((0x0603C5B8, 16), (0x06032AA8, 2), (0x06037650, 4), (0x0603C3A0, 20))
KEPT_NOW = (('PLAYER_INPUT_STATE', 16),)

# Mistakes in the source that --break puts in, one at a time: (what, what has to notice it by itself, file, text, the
# text with the mistake)
GRID, HOLD, BEHIND = 'src/race/input/grid_pedals.s', 'src/race/input/steer_hold.s', 'src/race/ai/car_from_autopilot.s'
TRIGGER, STATE = '  /* the analog trigger */\n    mov.l @(KEYS_%s_TRIGGER_PTR, r13), r2\n', 'PLAYER_INPUT_STATE:\n    .4byte 0, 0'
LATE = '    mov.l @(KEYS_%s_TRIGGER_PTR, r13), r2\n%s:\n'
SLIPS = (
    ('ground_pitch with its record 4 bytes too short', 'comparison', 'src/race/car/ground_pitch.s', 'add #-20, r15',
     'add #-16, r15'),
    ('throttle counting in the brake\'s place', 'comparison', 'src/race/input/throttle.s', 'add #4, r6', 'add #6, r6'),
    ('steer_hold without the player in its place', 'comparison', HOLD, '    add r3, r2  /*', '    nop  /*'),
    ('grid_pedals with another count for the brake', 'comparison', GRID, 'mov #6, r6', 'mov #5, r6'),
    ('car_setup clearing half of it', 'comparison', 'src/race/car/car_setup.s',
     '    mov.l r13, @(4, r2)\n    mov.l .L_MIRRORED', '    nop\n    mov.l .L_MIRRORED'),
    ('PLAYER_INPUT_STATE a player short', 'comparison', HOLD, '    .4byte 0, 0  /* player 2 or the ghost */\n', ''),
    # the same bytes, a label moved
    ('grid_pedals_grid_athrottle an instruction late', 'comparison', GRID,
     'grid_pedals_grid_athrottle:' + TRIGGER % 'GAS', LATE % ('GAS', 'grid_pedals_grid_athrottle')),
    ('grid_pedals_grid_abrake an instruction late', 'comparison', GRID,
     'grid_pedals_grid_abrake:' + TRIGGER % 'BRAKE', LATE % ('BRAKE', 'grid_pedals_grid_abrake')),
    ('grid_pedals_grid_brake an instruction late', 'comparison', GRID,
     re.compile(r'(grid_pedals_grid_brake:).*\n(    mov #KEYS_BRAKE, r2.*\n)'), r'\2\1\n'),
    ('PLAYER_INPUT_STATE 8 bytes late', 'comparison', HOLD, STATE, '    .4byte 0, 0\nPLAYER_INPUT_STATE:'),
    ('PLAYER_INPUT_STATE 4 bytes early', 'comparison', HOLD, re.compile(r'(    \.4byte throttle_throttle.*\n)((?:.*\n)*?)'
     r'PLAYER_INPUT_STATE:\n'), r'PLAYER_INPUT_STATE:\n\1\2'),
    ('a new label in throttle', 'comparison', 'src/race/input/throttle.s', 'throttle_release:', 'throttle_release:\nthrottle_new:'),
    # outside the files
    ('brake_button, beside them, a step too quick', 'proof', 'src/race/input/brake_button.s', 'add #27, r4', 'add #28, r4'),
    ('car_from_autopilot, behind them, copying from the wrong player', 'proof', BEHIND, '    neg r13, r13\n', '    nop\n'),
    ('the label car_from_autopilot an instruction late', 'comparison', BEHIND, 'car_from_autopilot:\n    mov.l r14, @-r15\n',
     '    mov.l r14, @-r15\ncar_from_autopilot:\n'),
    # a place that would not move with the variables, or moves with another
    ('a variable of the scraping sound written as a number', 'proof', 'src/race/car/scrape_effects_step.s',
     '    .4byte CONTACT_SOUND_WAIT_A\n', '    .4byte 0x060527CC + 4\n'),
    ('the scraping sound with the other side\'s variable', 'proof', 'src/race/car/scrape_effects_step.s',
     '    .4byte CONTACT_SOUND_WAIT_A\n', '    .4byte CONTACT_SOUND_WAIT_B\n'),
    # race.s itself, against what it was
    ('code between two files', 'comparison', changed.MASTER, '    .include "src/race/car/place_corners.s"',
     '    mov r1, r2\n    .balign 4\n    .include "src/race/car/place_corners.s"'),
    ('the label place_corners, which car_setup calls, an instruction late', 'proof', 'src/race/car/place_corners.s',
     'place_corners:\n    mov.l r14, @-r15\n', '    mov.l r14, @-r15\nplace_corners:\n'),
)

BYTES = os.path.join(ROOT, 'tools', 'proof', 'rewritten_bytes.txt')
OUT = os.path.join(ROOT, 'build', 'proof', 'held')
TOOLS = race.SH


BRANCHES = {'bra': 0xA000, 'bsr': 0xB000}      # out of a file, into another


class Build:
    """A linked race program (.bin, .elf), where in it the linker put addresses (its .o), and where in it each source
    file is (spans, from the marks that master() makes)."""

    def __init__(self, program, obj, data=None):
        self.data = data or open(program, 'rb').read()
        self.code = frozenset()     # where its instructions are, of the held build: what the proof has walked
        self.switches = {}          # and its switch tables, as the proof found them
        self.labels = race.race_syms.elf_labels(os.path.splitext(program)[0] + '.elf')
        self.at = collections.defaultdict(set)
        for name, a in self.labels.items():
            if not name.startswith('proof_'):
                self.at[a].add(name)
        self.tables_section, self.sections = None, {}
        elf = subprocess.run([TOOLS + 'objdump', '-h', os.path.splitext(program)[0] + '.elf'], check=True, capture_output=True,
                             text=True).stdout
        for m in re.finditer(r'^ *\d+ (\.\w+) +([0-9a-f]+) +([0-9a-f]+)', elf, re.M):
            self.sections[m[1]] = int(m[3], 16), int(m[2], 16)
        self.text_end = race.BASE + self.sections['.text'][1]
        self.tables = self.sections['.tables'][0]
        lo, n = self.sections.get('.rodata', (self.text_end, 0))
        self.constants = lo, lo + n     # of C code: they stand behind the code, away from their file
        self.end = self.labels['program_end']
        relocs = subprocess.run([TOOLS + 'objdump', '-r', obj], check=True, capture_output=True, text=True).stdout
        self.addresses, base = set(), None
        for line in relocs.splitlines():
            m = re.match(r'RELOCATION RECORDS FOR \[(\.\w+)\]', line)
            if m:
                base = self.sections[m[1]][0]
                continue
            f = line.split()
            if len(f) == 3 and re.fullmatch('[0-9a-f]{8}', f[0]):
                if f[1] != 'R_SH_DIR32':
                    raise SystemExit(f'rewritten: a {f[1]} at {f[0]}, which this doesn\'t know')
                self.addresses.add(base + int(f[0], 16))
        self.gaps = False           # whether tools/move_prog.py put gaps between its files
        self.spans = []             # [(first, end, file)], in the program's order

    def read(self, a, n):
        return self.data[a - race.BASE:a - race.BASE + n]

    def long(self, a):
        return int.from_bytes(self.read(a, 4), 'big')

    def name(self, a):
        """A label for an address, or the nearest one before it and how far on."""
        names = sorted(self.at.get(a, ()), key=lambda n: (n.startswith('.'), n))
        return names[0] if names else None

    def mark(self, files, labels=None):
        """Takes the marks out of the labels (another link's, if given): files as master() numbered them."""
        labels = labels or self.labels
        for i, f in enumerate(files):
            lo, hi = labels[f'proof_file_{i}'], labels[f'proof_end_{i}']
            if race.BASE <= lo < hi <= self.end:
                self.spans.append((lo, hi, f))
        self.spans.sort()
        return self


def master(text, out, level=None, without=()):
    """Writes race.s's text to out with a mark before and after each file it takes. level: {file: 0 or 2}, so that each
    starts as far from a multiple of 4 as in the other build: what the assembler puts in between depends on it. Files in
    without are left out. The files, in the marks' order."""
    files, lines = [], []
    tables = False
    for line in text.splitlines():
        m = changed.INCLUDE.match(line)
        tables |= '.section .tables' in line
        if not m:
            lines.append(line)
            continue
        if m[1] in without:
            continue
        if level is not None and files and not tables and m[1] in level:
            lines.append('    .balign 4' + ('\n    nop' if level[m[1]] else ''))
        lines += [f'proof_file_{len(files)}:', line, f'proof_end_{len(files)}:']
        files.append(m[1])
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, 'w', newline='\n') as f:
        f.write('\n'.join(lines) + '\n')
    return files


def assemble(out, overlays, source=None):
    """The race program's source, with the files in the overlay folders in place of its own: its .o. source: race.s, or
    another text of it."""
    os.makedirs(os.path.dirname(out), exist_ok=True)
    subprocess.run([TOOLS + 'as', '-big', '-L', *(x for d in [*overlays, ROOT] for x in ('-I', d)),
                    source or os.path.join(ROOT, changed.MASTER), '-o', out], check=True, cwd=os.path.dirname(out))
    return out


def order(program):
    """(race.s's text for a build, whether it is one tools/move_prog.py made: that has it beside the program)"""
    beside = os.path.splitext(program)[0] + '.s'
    moved = os.path.basename(os.path.dirname(program)).endswith('_moved') and os.path.exists(beside)
    return open(beside if moved else os.path.join(ROOT, changed.MASTER)).read(), moved


def built(text, out, overlays=()):
    """The race program from the source here, with race.s's text, as a Build with its files marked."""
    files = master(text, os.path.join(out, 'marked.s'))
    obj = assemble(os.path.join(out, 'marked.o'), overlays, os.path.join(out, 'marked.s'))
    return Build(main_before.relink(obj, os.path.join(out, 'marked.bin')), obj).mark(files)


def real(program, out, overlays=()):
    """The program as it is, as a Build with its files marked: the bytes of program, linked with the main program's labels
    where they were. Its source has to be the one here."""
    text, moved = order(program)
    stem = os.path.splitext(program)[0]
    now = Build(main_before.relink(program, os.path.join(out, 'race.bin')), stem + '.o')
    marked = built(text, out, overlays)
    if marked.data != now.data:
        raise SystemExit(f'{program} isn\'t what the source here makes: make race')
    now.spans, now.gaps = marked.spans, moved
    return now


def old_file(path, sha, commit, folder):
    """Puts a file as it was at a commit in a folder, from git the first time."""
    to = os.path.join(folder, path)
    if sha and os.path.exists(to) and hashlib.sha1(open(to, 'rb').read()).hexdigest() == sha:
        return
    text = race.git('show', f'{commit}:{path}')
    if sha and hashlib.sha1(text).hexdigest() != sha:
        raise SystemExit(f'rewritten: {path} at {commit[:7]} is not the one written down')
    os.makedirs(os.path.dirname(to), exist_ok=True)
    with open(to, 'wb') as f:
        f.write(text)


def held(now, overlays=(), out=OUT, source=None):
    """The race program with the files as they were, as a Build, with its variables APART. now: the program as it is, for
    how its files stand. overlays: folders with other files to take."""
    old = os.path.join(out, 'old')
    for path, sha, *_ in FILES:
        old_file(path, sha, OLD_COMMIT, old)
    commit, listed = changed.read()
    folders, new = [old, *overlays], set()
    text = source or open(os.path.join(ROOT, changed.MASTER)).read()
    if listed:
        was = os.path.join(out, 'was_' + commit)
        there = set(race.git('ls-tree', '--full-tree', '-r', '--name-only', commit, 'src/race').decode().split('\n'))
        for path in listed.keys() & there - {f[0] for f in FILES}:
            if not os.path.exists(os.path.join(was, path)):
                old_file(path, None, commit, was)
        new = listed.keys() - there
        if changed.MASTER in listed:
            text = open(os.path.join(was, changed.MASTER)).read()
        folders.append(was)
    level = {f: lo % 4 for lo, _, f in now.spans}
    files = master(text, os.path.join(out, 'race.s'), level, new)
    obj = assemble(os.path.join(out, 'race.o'), folders, os.path.join(out, 'race.s'))
    return Build(main_before.relink(os.path.join(out, 'race.bin'), os.path.join(out, 'linked.bin'), variables.APART), obj).mark(files)


def written_down():
    """({(file, level): its bytes as text}, {(file, level): {label: how far into the file it is}}): level is how far from a
    multiple of 4 the file starts, 0 or 2."""
    out, places, name = {}, {}, None
    for line in open(BYTES):
        line = line.split('#')[0].strip()
        if line.endswith(':'):
            path, level = line[:-1].split()
            name = path, int(level)
            out[name], places[name] = '', {}
        elif line.startswith('at '):
            _, far, *labels = line.split()
            for label in labels:
                if label in places[name]:
                    raise SystemExit(f'rewritten: {label} is written down twice')
                places[name][label] = int(far, 16)
        elif line:
            out[name] += ' ' + line
    return out, places


def spelled(text, at, address, branch):
    """The bytes, from at, of a text with {label} or {label+n} where an address goes, and bsr{label} or the like where
    code goes on in another file. address: (label, n) -> it. branch: the same, to a label the old file's code goes to."""
    out = bytearray()
    for w in text.split():
        m = re.fullmatch(r'(\w*)\{([\w.]+)(?:\+(\d+))?\}', w)
        if not m:
            out += bytes.fromhex(w)
        elif m[1]:
            out += aimed(BRANCHES[m[1]].to_bytes(2, 'big'), at + len(out), branch(m[2])) or bytes(2)
        else:
            out += address(m[2], int(m[3] or 0)).to_bytes(4, 'big')
    return bytes(out)


class Compared:
    """The real program held to the held build, file by file. bad: what is wrong. where(): a held address -> the real
    one's."""

    def __init__(self, was, now, expected=None):
        """expected: another Compared's of the same two, when only bytes of now were changed since."""
        self.was, self.now, self.bad = was, now, []
        if expected:
            for k in ('texts', 'places', 'parts', 'starts', 'moved', 'want', 'image', 'loose', 'linked'):
                setattr(self, k, getattr(expected, k))
            self.bad = list(expected.structure)
            self.look()
            return
        level = {f: lo % 4 for lo, _, f in now.spans}
        texts, places = ({f: x for (f, n), x in d.items() if level.get(f) == n} for d in written_down())
        self.texts = texts
        self.linked = variables.Linked(was.labels)
        self.loose = set(changed.read()[1]) - {f[0] for f in FILES}
        # where the files' labels have to be in the real program: by what is written down, not by the program itself
        self.places = {n: now.labels.get(first, 0) + far for path, _, first, _ in FILES
                       for n, far in places.get(path, {}).items()}
        self.moved = 0
        # the bytes the real program has to have, by place; for a word nothing runs, one of two
        self.want = {}
        self.parts = self.lay_out()
        self.starts = [p[0] for p in self.parts]
        try:
            for lo, hi, at, end, name in self.parts:
                if name not in self.loose and name not in self.texts:
                    self.same_bytes(lo, hi, at, name)
            self.own_labels(places)
            self.own_bytes()
        except KeyError as e:
            self.bad.append(f'{e.args[0]} is gone')
        self.image = self.expect()
        self.structure = list(self.bad)
        self.look()

    def lay_out(self):
        """[(first, end, the real one's first and end, file)]: every file that is in both, by the held build's order."""
        was, now = self.was, self.now
        have = {f: (lo, hi) for lo, hi, f in now.spans}
        before = {f: (lo, hi) for lo, hi, f in was.spans}
        for f in sorted(have.keys() - before.keys() - self.loose):
            self.bad.append(f'{f} is new, and not in tools/proof/changed.txt')
        for f in sorted(before.keys() - have.keys() - self.loose):
            self.bad.append(f'{f} is gone')
        out = []
        for lo, hi, f in was.spans:
            if f not in have:
                continue
            at, end = have[f]
            if f not in self.loose and f not in self.texts and hi - lo != end - at:
                self.bad.append(f'{f}: {hi - lo:,} bytes became {end - at:,}')
            out.append((lo, hi, at, end, f))
        self.bad += [f'{f} runs on into the file behind it, and another could stand there' for lo, hi, f in was.spans
                     if f not in self.loose and runs_on(was, lo, hi)]
        for build in (was, now):
            lo, hi = build.constants
            if any(build.read(build.text_end, lo - build.text_end) + build.read(hi, build.tables - hi)):
                self.bad.append(f'{build.text_end:08X}: the filler before the tables isn\'t zero')
            if lo < hi and (build is was or not any(f.startswith('build/') for f in self.loose)):
                self.bad.append(f'{lo:08X}: {hi - lo} bytes of constants of C code, and no C file in tools/proof/changed.txt')
        if len(now.data) != now.end - race.BASE:
            self.bad.append(f'the program is {len(now.data):,} bytes, not {now.end - race.BASE:,}')
        for path, _, _, behind in FILES:        # what stands before the label behind a rewritten file is no code
            a = now.labels.get(behind)
            lo = next((lo for lo, hi, _ in now.spans if a is not None and lo <= a < hi), None)
            if lo is None or now.read(lo, a - lo).strip(b'\0\x09'):
                self.bad.append(f'{path}: something stands before {behind}, behind it')
        return out

    def where(self, a):
        """Where a place of the held build is in the real one, or None: in the files that differ, only what has a label."""
        if variables.APART <= a < variables.APART_END:
            names, past = self.linked.label(a)
            to = {self.now.labels[n] for n in names if n in self.now.labels}
            return to.pop() + past if len(to) == 1 else None
        if not race.BASE <= a < self.was.end:
            return a
        i = bisect.bisect_right(self.starts, a) - 1
        if i >= 0:
            lo, hi, at, _, name = self.parts[i]
            if a < hi and name not in self.texts and name not in self.loose:
                return at + a - lo
        for places in (self.places, self.now.labels):
            to = {places[n] for n in self.was.at.get(a, ()) if n in places}
            if to:
                return to.pop() if len(to) == 1 else None
        return None

    def same_bytes(self, lo, hi, at, file):
        """What the real program has to have for a file that didn't change: its bytes, with the addresses moved."""
        was, now, d = self.was, self.now, at - lo
        held_to = [a for a in was.addresses if lo <= a < hi]
        if {a + d for a in held_to} != {a for a in now.addresses if at <= a < hi + d}:
            self.bad.append(f'{file}: the addresses in it aren\'t in the same places')
        words = {a: was.read(a, 2) for a in range(lo, hi, 2)}
        for table, (base, cases) in was.switches.items():       # distances to the cases, which can be in other files
            for a, to in zip(range(table, table + 2 * len(cases), 2), cases):
                if lo <= a < hi:
                    far, new = to - base, [self.where(x) for x in (base, to)]
                    if far & 0xFFFF != int.from_bytes(words[a], 'big') or None in new:
                        self.bad.append(f'{a:08X}, in {file}: a switch whose case at {to:08X} isn\'t found')
                        continue
                    self.moved += new[1] - new[0] != far
                    words[a] = (new[1] - new[0] & 0xFFFF).to_bytes(2, 'big')
        done = set()
        for a in held_to:
            v = was.long(a)
            done.update((a, a + 2))
            uncached = v & variables.UNCACHED
            to = self.where(v - uncached)
            if to is None:
                self.bad.append(f'{a:08X}, now {a + d:08X}: the address {v:08X}, in {file}, leads to no known place')
                continue
            to += uncached
            self.moved += v != to
            words[a], words[a + 2] = to.to_bytes(4, 'big')[:2], to.to_bytes(4, 'big')[2:]
        for a, v in words.items():
            other = None
            if a not in done:
                to = leads(v, a)
                if to is not None and not lo <= to[1] < hi and race.BASE <= to[1] < was.text_end:
                    there = self.where(to[1])
                    new = there and aimed(v, a + d, there)
                    if a in was.code:
                        if not new:
                            self.bad.append(f'{a:08X}, now {a + d:08X}: {v.hex()}, in {file}, leads to no known place')
                            continue
                        self.moved += new != v
                        v = new
                    else:           # nothing runs it, or it is a number
                        other = new
            self.want[a + d] = (v, other or v, a, file)

    def expect(self):
        """want as arrays, for look(): each word of the real program, the other one it may be, and whether it is held. What
        stands between two files has to be filler: tools/move_prog.py's is FF, which stops the Saturn if it is run."""
        gap = b'\xff\xff' if self.now.gaps else b'\0\x09'
        spans = [*self.now.spans, (self.now.end, self.now.end, None)]
        a = race.BASE
        for lo, hi, f in spans:
            for x in range(a, lo, 2):
                if self.now.constants[0] <= x < self.now.constants[1]:
                    continue
                zero = self.now.text_end <= x < self.now.tables
                self.want[x] = bytes(2), bytes(2) if zero else gap, x, 'what is between two files'
            a = hi
        words = [np.zeros((self.now.end - race.BASE) // 2, '>u2') for _ in range(2)]
        for x, (v, w, *_) in self.want.items():
            k = (x - race.BASE) // 2
            words[0][k], words[1][k] = int.from_bytes(v, 'big'), int.from_bytes(w, 'big')
        held = np.zeros(len(words[0]), bool)
        held[[(x - race.BASE) // 2 for x in self.want]] = True
        return *words, held

    def look(self):
        """Holds the real program's bytes to what they have to be."""
        must, other, held = self.image
        have = np.frombuffer(self.now.data[:2 * len(must)], '>u2')
        if len(have) != len(must):
            self.bad.append(f'the program is {len(self.now.data):,} bytes')
            return
        for k in np.nonzero(held & (have != must) & (have != other))[0]:
            b = race.BASE + 2 * int(k)
            v, _, a, file = self.want[b]
            self.bad.append(f'{a:08X}, now {b:08X}, in {file}: {v.hex()} became {self.now.read(b, 2).hex()}' if a else
                            f'{file}, at {b:08X}: not the bytes written down for it ({v.hex()} became {self.now.read(b, 2).hex()})')

    def own_labels(self, places):
        """Every label in the files is where it is written down to be, and there is no other."""
        for path, _, first, behind in FILES:
            lo, want = self.now.labels[first], places[path]
            hi = self.end_of(path)
            have = {n for a in range(lo, hi) for n in self.now.at.get(a, ())}
            for n in sorted(have - want.keys()):
                self.bad.append(f'{path}: the label {n}, {self.now.labels[n] - lo:X} into it, isn\'t written down')
            for n, far in want.items():
                a = self.now.labels.get(n)
                if a != lo + far:
                    self.bad.append(f'{path}: the label {n} should be {far:X} into it, and is '
                                    + ('gone' if a is None else f'at {a:08X}, {a - lo:+X}'))

    def end_of(self, path):
        return next(end for *_, end, f in self.parts if f == path)

    def own_bytes(self):
        for (lo, hi, at, end, name) in self.parts:
            if name not in self.texts:
                continue
            old = {self.was.long(a) for a in self.was.addresses if lo <= a < hi}
            gone_to = {to[1] for a in range(lo, hi, 2) if (to := leads(self.was.read(a, 2), a)) and to[0] in (0xA, 0xB)}

            def address(label, n):
                if label in self.places:
                    return self.places[label] + n
                a = self.was.labels[label] + n
                if a not in old:
                    self.bad.append(f'{name}: it points to {label}, and the file it was before didn\'t')
                return self.where(a) or 0

            def branch(label):
                a = self.was.labels[label]
                if a not in gone_to:
                    self.bad.append(f'{name}: it goes on to {label}, and the file it was before didn\'t')
                return self.where(a) or 0

            try:
                first = self.now.labels[next(first for path, _, first, _ in FILES if path == name)]
                words = spelled(self.texts[name], first, address, branch)
                if len(words) != end - first:
                    self.bad.append(f'{name} is {end - first:,} bytes, and {len(words):,} are written down')
                for k in range(0, min(len(words), end - first), 2):
                    self.want[first + k] = words[k:k + 2], words[k:k + 2], None, f'{name}+{k:X}'
                for k in range(at, first, 2):
                    self.want[k] = b'\0\x09', bytes(2), None, f'{name}, before its first label'
            except KeyError as e:
                self.bad.append(f'{name}: {e.args[0]} is gone')

    def file_ranges(self):
        """[(first, end)] of the rewritten files in the real program."""
        return [(self.now.labels[first], self.end_of(path)) for path, _, first, _ in FILES]

    def not_held(self):
        """[(first, end, file)] of the files in changed.txt in the real program, and of the constants of C code."""
        lo, hi = self.now.constants
        return [s for s in self.now.spans if s[2] in self.loose] + [(lo, hi, 'constants of C code')] * (lo < hi)


def runs_on(build, lo, hi):
    """Whether the code at a file's end goes on into what stands behind it."""
    a = hi - 2
    if a not in build.code:
        return False
    w = int.from_bytes(build.read(a - 2, 2), 'big')
    slot = a - 2 >= lo and a - 2 in build.code and (w in (0x000B, 0x002B) or w >> 12 == 0xA or w & 0xF0FF in (0x402B, 0x0023))
    return not slot


def aimed(word, a, to):
    """The instruction word, at a, made to name the place to; None if it can't reach."""
    top, n = word[0] >> 4, int.from_bytes(word, 'big')
    if top in (0xA, 0xB):
        d, bits, signed = to - a - 4, 12, True
    elif word[0] in (0x89, 0x8B, 0x8D, 0x8F):
        d, bits, signed = to - a - 4, 8, True
    elif top == 0x9:
        d, bits, signed = to - a - 4, 8, False
    else:
        d, bits, signed = to - (a & ~3) - 4, 8, False
    unit = 4 if top == 0xD or word[0] == 0xC7 else 2
    k = d // unit
    if d % unit or not (-(1 << bits - 1) <= k < 1 << bits - 1 if signed else 0 <= k < 1 << bits):
        return None
    mask = (1 << bits) - 1
    return (n & ~mask | k & mask).to_bytes(2, 'big')


def leads(word, a):
    """(what kind of instruction, the place it names) for a word that says how far off a place is, or None."""
    top, n = word[0] >> 4, int.from_bytes(word, 'big')
    if top in (0xA, 0xB):                           # bra, bsr
        return top, a + 4 + 2 * ((n & 0xFFF ^ 0x800) - 0x800)
    if word[0] in (0x89, 0x8B, 0x8D, 0x8F):         # bt, bf, bt/s, bf/s
        return word[0], a + 4 + 2 * ((n & 0xFF ^ 0x80) - 0x80)
    if top == 0x9:                                  # mov.w @(disp,PC),Rn
        return word[0], a + 4 + 2 * (n & 0xFF)
    if top == 0xD or word[0] == 0xC7:               # mov.l @(disp,PC),Rn; mova
        return word[0], (a & ~3) + 4 + 4 * (n & 0xFF)
    return None


def kept(labels):
    """The same as KEPT_BEFORE, in the real program."""
    return tuple((labels[n], size) for n, size in KEPT_NOW)


def describe(builds):
    """rewritten_bytes.txt for builds of the same source with the files starting on a multiple of 4, and 2 past one."""
    out = ['# The files in rewritten.py as they are in the program, starting on a multiple of 4 (0) and 2 past one (2): how far into',
           '# each its labels are (at, hex), and its bytes. {label}: an address, the place written down for the label, or the held',
           '# build\'s outside the files. rewritten.py --write makes this; a change in it needs the look that the file\'s change needs.']
    for path, _, first, behind in FILES:
        for level, build in builds.items():
            lo, hi, words = build.labels[first], next(hi for _, hi, f in build.spans if f == path), []
            a = lo
            while a < hi:
                if a in build.addresses:
                    v, back = build.long(a), 0
                    while build.name(v - back) is None:
                        back += 1
                    words.append('{' + build.name(v - back) + (f'+{back}' if back else '') + '}')
                    a += 4
                else:
                    w = build.read(a, 2)
                    to = leads(w, a)
                    label = to and to[0] in (0xA, 0xB) and not lo <= to[1] < hi and build.name(to[1])
                    words.append({0xA: 'bra', 0xB: 'bsr'}[to[0]] + '{' + label + '}' if label else w.hex())
                    a += 2
            out += ['', f'{path} {level}:']
            defined = re.findall(r'^([A-Za-z_.][\w.]*):', open(os.path.join(ROOT, path)).read(), re.M)
            outside = [n for n in defined if not lo <= build.labels[n] < hi]
            if outside:
                raise SystemExit(f'{path}: {", ".join(outside)} at or past its end: nothing would hold it')
            out += [f'  at {a - lo:03X} ' + ' '.join(sorted(build.at[a])) for a in range(lo, hi) if build.at.get(a)]
            line = ''
            for w in words:
                if len(line) + len(w) > 110:
                    out.append('    ' + line.strip())
                    line = ''
                line += w + ' '
            out.append('    ' + line.strip())
    return '\n'.join(out) + '\n'


def main():
    if sys.argv[1:] != ['--write']:
        raise SystemExit(__doc__)
    text, out, builds = open(os.path.join(ROOT, changed.MASTER)).read(), os.path.join(ROOT, 'build', 'proof', 'write'), {}
    os.makedirs(out, exist_ok=True)
    for level in (0, 2):
        files = master(text, os.path.join(out, 'race.s'), {f[0]: level for f in FILES})
        obj = assemble(os.path.join(out, 'race.o'), (), os.path.join(out, 'race.s'))
        builds[level] = Build(main_before.relink(obj, os.path.join(out, 'race.bin')), obj).mark(files)
    with open(BYTES, 'w', newline='\n') as f:
        f.write(describe(builds))


if __name__ == '__main__':
    main()
