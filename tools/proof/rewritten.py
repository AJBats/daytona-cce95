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

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from proof import main_before, race  # noqa: E402

OLD_COMMIT = '873e2f588d27af65162c9fae83e39a726e63df5d'
WHY = 'each car keeps its own ground record and input counts: two CPUs step two cars at once (GitHub 15)'
# What a player can get from it that the before didn't give, and why that is meant
DIFFERENCES = (
    ('restart', 'a restart from the pause menu starts with clean pedal and steering history; the before carried the last '
                'race\'s over. CCE\'s original starts clean too: that was tested on its disc'),
    ('two players', 'the slow release of the gas and the grid\'s pedals count per player, where both cars shared one count: '
                    'either car\'s pedal can be a step off the before\'s. And each car has its own ground record, where the '
                    'two CPUs, a car each, wrote to one: its pitch can differ from the before\'s'),
    ('ghost', 'the ghost\'s car drives as it was recorded; before, it and the player\'s car changed each other\'s'),
)
# (file, SHA-1 of its old text, its first label, the first label behind it), in the program's order
FILES = (
    ('src/race/car/car_setup.s', 'f12848ac2bcb6af94bf46fb0efcab092d5cb5de6', 'car_setup', 'autopilot_step'),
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
    ('the label place_corners, which car_setup calls, an instruction late', 'proof', 'src/race/car/place_corners.s',
     'place_corners:\n    mov.l r14, @-r15\n', '    mov.l r14, @-r15\nplace_corners:\n'),
)

BYTES = os.path.join(ROOT, 'tools', 'proof', 'rewritten_bytes.txt')
OUT = os.path.join(ROOT, 'build', 'proof', 'held')
TOOLS = race.SH


class Build:
    """A linked race program (.bin, .elf) and where in it the linker put addresses (its .o)."""

    def __init__(self, program, obj, data=None):
        self.data = data or open(program, 'rb').read()
        self.code = frozenset()     # where its instructions are, of the held build: what the proof has walked
        self.labels = race.race_syms.elf_labels(os.path.splitext(program)[0] + '.elf')
        self.at = collections.defaultdict(set)
        for name, a in self.labels.items():
            self.at[a].add(name)
        sizes = subprocess.run([TOOLS + 'objdump', '-h', obj], check=True, capture_output=True, text=True).stdout
        size = {m[1]: int(m[2], 16) for m in re.finditer(r'^ *\d+ (\.\w+) +([0-9a-f]+)', sizes, re.M)}
        self.text_end = race.BASE + size['.text']
        self.tables = self.labels['program_end'] - size['.tables']
        self.end = self.labels['program_end']
        relocs = subprocess.run([TOOLS + 'objdump', '-r', obj], check=True, capture_output=True, text=True).stdout
        self.addresses, base = set(), None
        for line in relocs.splitlines():
            m = re.match(r'RELOCATION RECORDS FOR \[(\.\w+)\]', line)
            if m:
                base = {'.text': race.BASE, '.tables': self.tables}[m[1]]
                continue
            f = line.split()
            if len(f) == 3 and re.fullmatch('[0-9a-f]{8}', f[0]):
                if f[1] != 'R_SH_DIR32':
                    raise SystemExit(f'rewritten: a {f[1]} at {f[0]}, which this doesn\'t know')
                self.addresses.add(base + int(f[0], 16))

    def read(self, a, n):
        return self.data[a - race.BASE:a - race.BASE + n]

    def long(self, a):
        return int.from_bytes(self.read(a, 4), 'big')

    def name(self, a):
        """A label for an address, or the nearest one before it and how far on."""
        names = sorted(self.at.get(a, ()), key=lambda n: (n.startswith('.'), n))
        return names[0] if names else None


def assemble(out, overlays, src=ROOT):
    """The race program's source, with the files in the overlay folders in place of its own: its .o."""
    subprocess.run([TOOLS + 'as', '-big', '-L', *(x for d in [*overlays, src] for x in ('-I', d)),
                    os.path.join(src, 'src', 'race', 'race.s'), '-o', out], check=True, cwd=overlays[0])
    return out


def held(overlays=(), out=OUT):
    """The race program with the files as they were, as a Build. overlays: folders with other files to take."""
    old = os.path.join(out, 'old')
    for path, sha, *_ in FILES:
        text = race.git('show', f'{OLD_COMMIT}:{path}')
        if hashlib.sha1(text).hexdigest() != sha:
            raise SystemExit(f'rewritten: {path} at {OLD_COMMIT[:7]} is not the one written down')
        os.makedirs(os.path.dirname(os.path.join(old, path)), exist_ok=True)
        with open(os.path.join(old, path), 'wb') as f:
            f.write(text)
    obj = assemble(os.path.join(out, 'race.o'), [old, *overlays])
    return Build(main_before.relink(os.path.join(out, 'race.bin'), os.path.join(out, 'linked.bin')), obj)


def written_down():
    """({file: its bytes as text}, {file: {label: how far into the file it is}})"""
    out, places, name = {}, {}, None
    for line in open(BYTES):
        line = line.split('#')[0].strip()
        if line.endswith(':'):
            name = line[:-1]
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


def spelled(text, address):
    """The bytes of a text with {label} or {label+n} where an address goes. address: (label, n) -> it."""
    return bytes.fromhex(''.join(re.sub(r'\{([\w.]+)(\+\d+)?\}', lambda m: address(m[1], int(m[2] or 0)).to_bytes(4, 'big').hex(),
                                        text).split()))


class Compared:
    """The real program held to the held build. bad: what is wrong. where(): a held address -> the real one's."""

    def __init__(self, was, now):
        self.was, self.now, self.bad = was, now, []
        self.texts, places = written_down()
        # where the files' labels have to be in the real program: by what is written down, not by the program itself
        self.places = {n: now.labels.get(first, 0) + far for path, _, first, _ in FILES for n, far in places[path].items()}
        try:
            self.parts = self.lay_out()
        except KeyError as e:
            self.parts = []
            self.bad.append(f'{e.args[0]} is gone')
            return
        self.starts = [p[0] for p in self.parts]
        self.moved = 0
        for lo, hi, at, name in self.parts:
            if name is None:
                self.same_bytes(lo, hi, at)
        self.own_labels(places)
        self.own_bytes()

    def lay_out(self):
        """[(first, end, first in the real one, None or a file's name)]: the program from one end to the other."""
        out, a, b = [], race.BASE, race.BASE
        for path, _, first, behind in FILES:
            for lo, at, name in ((self.was.labels[first], self.now.labels[first], None),
                                 (self.was.labels[behind], self.now.labels[behind], path)):
                if name is None and lo - a != at - b:
                    self.bad.append(f'{a:08X} to {path}: {lo - a:,} bytes became {at - b:,}')
                out.append((a, lo, b, name))
                a, b = lo, at
        for lo, at in ((self.was.text_end, self.now.text_end), (self.was.end, self.now.end)):
            if lo - a != at - b:
                self.bad.append(f'{a:08X} to {lo:08X}: {lo - a:,} bytes became {at - b:,}')
            out.append((a, lo, b, None))
            a, b = self.was.tables, self.now.tables
        for build, end in ((self.was, self.was.text_end), (self.now, self.now.text_end)):
            if any(build.read(end, build.tables - end)):
                self.bad.append(f'{end:08X}: the filler before the tables isn\'t zero')
        if len(self.now.data) != self.now.end - race.BASE:
            self.bad.append(f'the program is {len(self.now.data):,} bytes, not {self.now.end - race.BASE:,}')
        return out

    def where(self, a):
        """Where a place of the held build is in the real one, or None: in the files, only what has a label."""
        if not race.BASE <= a < self.was.end:
            return a
        i = bisect.bisect_right(self.starts, a) - 1
        lo, hi, at, name = self.parts[i]
        if name is None:
            return at + a - lo if a < hi else None
        to = {self.places[n] for n in self.was.at.get(a, ()) if n in self.places}
        return to.pop() if len(to) == 1 else None

    def same_bytes(self, lo, hi, at):
        was, now, d = self.was, self.now, at - lo
        held_to = [a for a in was.addresses if lo <= a < hi]
        if {a + d for a in held_to} != {a for a in now.addresses if at <= a < hi + d}:
            self.bad.append(f'{lo:08X} to {hi:08X}: the addresses in it aren\'t in the same places')
        done = set()
        for a in held_to:
            v, w = was.long(a), now.long(a + d)
            done.update((a, a + 2))
            self.moved += v != w
            uncached = v & 0x20000000
            to = self.where(v - uncached)
            if to is None or to + uncached != w:
                self.bad.append(f'{a:08X}, now {a + d:08X}: the address {v:08X} became {w:08X}')
        x, y = was.read(lo, hi - lo), now.read(at, hi - lo)
        for o in range(0, len(x), 2):
            a, v, w = lo + o, x[o:o + 2], y[o:o + 2]
            if a in done:
                continue
            to, new_to = leads(v, a), leads(w, a + d)
            out = to is not None and not lo <= to[1] < hi and race.BASE <= to[1] < was.text_end and a in was.code
            fits = out and new_to == (to[0], self.where(to[1]))
            if v != w:
                self.moved += 1
                if not fits:
                    self.bad.append(f'{a:08X}, now {a + d:08X}: {v.hex()} became {w.hex()}')
            elif out and not fits:
                self.bad.append(f'{a:08X}, now {a + d:08X}: {v.hex()} leads elsewhere now')

    def own_labels(self, places):
        """Every label in the files is where it is written down to be, and there is no other."""
        for path, _, first, behind in FILES:
            lo, hi, want = self.now.labels[first], self.now.labels[behind], places[path]
            have = {n for a in range(lo, hi) for n in self.now.at.get(a, ())}
            for n in sorted(have - want.keys()):
                self.bad.append(f'{path}: the label {n}, {self.now.labels[n] - lo:X} into it, isn\'t written down')
            for n, far in want.items():
                a = self.now.labels.get(n)
                if a != lo + far:
                    self.bad.append(f'{path}: the label {n} should be {far:X} into it, and is '
                                    + ('gone' if a is None else f'at {a:08X}, {a - lo:+X}'))

    def own_bytes(self):
        for (lo, hi, at, name) in self.parts:
            if name is None:
                continue
            old = {self.was.long(a) for a in self.was.addresses if lo <= a < hi}

            def address(label, n):
                if label in self.places:
                    return self.places[label] + n
                a = self.was.labels[label] + n
                if a not in old:
                    self.bad.append(f'{name}: it points to {label}, and the file it was before didn\'t')
                return self.where(a) or 0

            end = self.now.labels[next(behind for path, *_, behind in FILES if path == name)]
            have = self.now.read(at, end - at)
            try:
                want = spelled(self.texts[name], address)
            except KeyError as e:
                self.bad.append(f'{name}: {e.args[0]} is gone')
                continue
            if have != want:
                i = next((i for i, (v, w) in enumerate(zip(have, want)) if v != w), min(len(have), len(want)))
                self.bad.append(f'{name}+{i:X}, at {at + i:08X}: not the bytes written down for it '
                                f'({want[i & ~1:][:4].hex()} became {have[i & ~1:][:4].hex()})')

    def file_ranges(self):
        """[(first, end)] of the files in the real program."""
        return [(self.now.labels[first], self.now.labels[behind]) for _, _, first, behind in FILES]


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


def describe(build):
    """rewritten_bytes.txt for a build."""
    out = ['# The files in rewritten.py as they are in the program: how far into each its labels are (at, hex), and its',
           '# bytes. {label}: an address, the place written down for the label, or the held build\'s outside the files.',
           '# rewritten.py --write makes this; a change in it needs the look that the file\'s change needs.']
    for path, _, first, behind in FILES:
        lo, hi, words = build.labels[first], build.labels[behind], []
        a = lo
        while a < hi:
            if a in build.addresses:
                v, back = build.long(a), 0
                while build.name(v - back) is None:
                    back += 1
                words.append('{' + build.name(v - back) + (f'+{back}' if back else '') + '}')
                a += 4
            else:
                words.append(build.read(a, 2).hex())
                a += 2
        out += ['', path + ':']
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
    program = os.path.join(ROOT, 'build', 'race', 'race.bin')
    linked = main_before.relink(program, os.path.join(ROOT, 'build', 'proof', 'race.bin'))
    with open(BYTES, 'w', newline='\n') as f:
        f.write(describe(Build(linked, os.path.splitext(program)[0] + '.o')))


if __name__ == '__main__':
    main()
