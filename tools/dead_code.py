#!/usr/bin/env python3
"""Finds the source files of a program that nothing can reach, and holds the answer against a recording of the game.

usage: dead_code.py [name ...] [--recording DIR --recorded TREE] [--why FILE]      (every program by default)

A program's source is one assembly (src/<name>/<name>.s), a function or a block of data a file, and every address in it is
a label (make moved tests that). So what a file can get to is what its text names. A file is live if
- the program is entered there: its first file; a label another program names (main_<label>, MAIN_<label>), or that C code,
  a patch or a tool names (tools/*.py, src/*.c, src/*.ld, patches), or tools/race_syms.py's NAMES and PATCHED;
- a live file names one of its labels: a call, a branch, a constant, a word in a table, a jump offset (.2byte a - b). That
  the naming instruction itself is reached isn't asked, so error paths, modem play and rare events count as much as
  anything that runs;
- the file before it is live and its code runs on into it, or ends with a branch that takes the next instruction along;
- a number anywhere in the source, of any program, in our C code, in the disc's boot files or in the modem library
  (GAMEINFO/XBLIBNET.BIN, which runs at 06002F00), is an address in it;
- it is in KEEP: what a link cable or a modem could want, and what is of interest though nothing leads to it.
A data file that nothing at all names, dead code neither, is not called dead but "data, unnamed": code may read past the end
of what stands before it.

A second opinion comes from the built program, by tools/cave_check.py, which knows nothing of files or labels: the dead files'
bytes are wiped, the rest is traced, and nothing in it may branch, load or point into them.

--recording is build/ram_map/merged, --recorded a checkout of the commit it was made with (its programs built): a dead file
that ran, or was read or written by anything but itself, is a mistake of this tool's, and it exits with 1.
--why prints how a file is reached, from the entry on.
"""
import argparse
import bisect
import glob
import os
import re
import struct
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import cave_check  # noqa: E402
import race_syms  # noqa: E402
from build_prog import BASES, OVERLAY  # noqa: E402
from build_race import ROOT, TOOLS  # noqa: E402
from file_edges import is_data, runs_on  # noqa: E402

PROGRAMS = ('race', 'main', 'menu', 'name', 'backup', 'result2p', 'ending')
BOOT = [os.path.join('extracted', 'cce', *f) for f in
        (('IP.BIN',), ('DAYT_IP.BIN',), ('0',), ('GAMEINFO', 'XBLIBNET.BIN'), ('GAMEINFO', 'GAMEINFO.BIN'))]
# kept though nothing reaches it
KEEP = ((r'/link/|serial|xband|link_(digits|number)', 'the link cable and the modem'),
        (r'debug_|stop_forever', 'a debugging aid'),
        (r'pit_camera', 'cut from the game: a camera for the pit stop'),
        (r'show_course_picture|course_picture_fade', 'cut from the game: a picture of the course before the race'),
        (r'save_output_setting', 'cut from the game: stereo or mono kept in the console'))
SWEEP = 16
WORD = re.compile(r'[A-Za-z_.][\w.]*')
NUMBER = re.compile(r'(?<![\w.])(0x[0-9A-Fa-f]+|0[0-9A-Fa-f]{7}|\d+)[uUlL]*(?![\w.])')


def text(path):
    """A file without comments and strings."""
    s = re.sub(r'/\*.*?\*/', '', open(path, encoding='utf-8').read(), flags=re.S)
    if path.endswith('.s') and os.path.basename(os.path.dirname(path)) == 'src':
        s = re.sub(r';.*', '', s)       # our own assembler's comments (tools/sh2asm.py)
    return re.sub(r'"[^"\n]*"', lambda m: m[0] if '.s"' in m[0] else '""', s)


def included(name, root=ROOT):
    master = open(os.path.join(root, 'src', name, name + '.s'), encoding='utf-8').read()
    return re.findall(r'^\s*\.include "(src/.*?\.s)"', re.sub(r'/\*.*?\*/', '', master, flags=re.S), re.M)


class Source:
    """One program: its files in order, where each lies, what each names."""

    def __init__(self, name, root=ROOT, placed=False):
        self.name, self.root = name, os.path.abspath(root)
        root = self.root
        self.files = included(name, root)
        self.text = {f: text(os.path.join(root, f)) for f in self.files}
        self.home = {}
        for f in self.files:
            for m in re.finditer(r'^\s*([A-Za-z_.][\w.]*):|^\s*\.set ([A-Za-z_]\w*),', self.text[f], re.M):
                self.home[m[1] or m[2]] = f
        self.body = {f: [x for x in (l.strip() for l in t.splitlines()) if x] for f, t in self.text.items()}
        if placed:
            self.places()

    def places(self):
        """Where each file lies, by assembling the program with a label before each; the build must be this source's."""
        out = os.path.join(self.root, 'build', 'dead_code')
        os.makedirs(out, exist_ok=True)
        stem = os.path.join(out, f'{self.name}{os.getpid()}')
        master = open(os.path.join(self.root, 'src', self.name, self.name + '.s'), encoding='utf-8').read()
        n = iter(range(len(self.files)))
        marked = re.sub(r'^(\s*\.include "src/.*?\.s")', lambda m: f'zz_{next(n)}:\n{m[1]}', master, flags=re.M) + '\nzz_end:\n'
        open(stem + '.s', 'w', encoding='utf-8').write(marked)
        r = subprocess.run([TOOLS + 'as', '-big', '-L', '-I', self.root, stem + '.s', '-o', stem + '.o'], cwd=self.root, capture_output=True,
                           text=True)
        if r.returncode:
            sys.exit(r.stderr[:2000])
        nm = subprocess.run([TOOLS + 'nm', stem + '.o'], check=True, capture_output=True, text=True).stdout
        os.remove(stem + '.s')
        os.remove(stem + '.o')
        rel = {}
        for line in nm.splitlines():
            p = line.split()
            if len(p) == 3:
                rel[p[2]] = (int(p[0], 16), p[1].lower())
        elf = race_syms.elf_labels(os.path.join(self.root, 'build', self.name, self.name + '.elf'))
        base = {}       # section letter: how far the linker moved it, from labels both have
        for label, (at, kind) in rel.items():
            if label in elf and not label.startswith('zz_') and kind in 'tbrd':
                base.setdefault((kind, at < 0), elf[label] - at)
        self.at = []
        self.extra = []     # files only a test build has (.ifdef)
        for i, f in enumerate(self.files):
            if f'zz_{i}' not in rel:
                self.extra.append(f)
                continue
            at, kind = rel[f'zz_{i}']
            self.at.append((elf_at(rel, elf, at, kind), f))
        self.end = elf.get('program_end') or max(elf.values())
        starts = sorted(a for a, _ in self.at)
        self.size = {}
        for a, f in self.at:
            after = [b for b in starts if b > a]
            same = [g for b, g in self.at if b == a]
            self.size[f] = (after[0] if after else self.end) - a if same[-1] == f else 0
        self.size.update(dict.fromkeys(self.extra, 0))
        self.sorted = sorted((a, f) for a, f in self.at if self.size[f])
        self.elf = elf

    def file_at(self, address):
        i = bisect.bisect(self.sorted, (address, '~')) - 1
        if i < 0:
            return None
        a, f = self.sorted[i]
        return f if a <= address < a + self.size[f] else None

    def data_only(self, f):
        code = [x for x in self.body[f] if not x.startswith(('.global', '.balign', '.set', '.section')) and not x.endswith(':')]
        return bool(code) and all(is_data(x) or x.startswith('.fill') for x in code)


def elf_at(rel, elf, at, kind):
    """The linked address of a place in the object file, from the nearest label of its section that both have."""
    if kind == 'a':
        return at
    near = min((l for l, (a, k) in rel.items() if k == kind and l in elf and not l.startswith('zz_')),
               key=lambda l: abs(rel[l][0] - at))
    return elf[near] + at - rel[near][0]


def outside(root=ROOT):
    """(names in tools, C code, linker scripts and patches; {program: main program's labels it names})"""
    words = {}
    here = os.path.basename(__file__)
    for pattern in ('tools/*.py', 'tools/proof/race.py', 'src/*.c', 'src/*.h', 'src/*.s', 'src/*.ld', 'src/race/*.ld', 'src/bot/*',
                    'patches/**/*.*', 'stickviz/*.*'):
        for path in glob.glob(os.path.join(root, pattern), recursive=True):
            if os.path.basename(path) == here or not os.path.isfile(path):
                continue
            s = open(path, encoding='utf-8', errors='replace').read()
            if not path.endswith('.py'):
                s = re.sub(r'/\*.*?\*/', '', s, flags=re.S)
            # tools write another program's label as result2p.set_nbg0_scroll (tools/prog_syms.py)
            for w in {x for w in WORD.findall(s) for x in (w, *w.split('.'))}:
                words.setdefault(w, os.path.relpath(path, root).replace(os.sep, '/'))
    return words


def numbers(sources, root=ROOT):
    """{address: where a number like it stands}: in every program's source, our C code, the boot files, the modem library."""
    out = {}
    texts = [(f, s.text[f]) for s in sources.values() for f in s.files]
    texts += [(os.path.relpath(p, root).replace(os.sep, '/'), text(p)) for q in ('src/*.c', 'src/*.h', 'src/*.s', 'src/bot/*', 'src/tuning/**/*.s')
              for p in glob.glob(os.path.join(root, q), recursive=True)]
    for f, t in texts:
        for m in NUMBER.finditer(t):
            v = int(m[1], 10 if m[1].isdigit() and m[1][0] != '0' else 16) & 0xDFFFFFFF
            if 0x06005200 <= v < 0x060A0000:
                out.setdefault(v, set()).add(f)
    for name in BOOT:
        d = open(os.path.join(root, name), 'rb').read()
        for i in range(0, len(d) - 3, 2):
            v = struct.unpack_from('>I', d, i)[0] & 0xDFFFFFFF
            if 0x06005200 <= v < 0x060A0000 and not v & 1:
                out.setdefault(v, set()).add(f'{name}+{i:X}')
    return out


def reach(s, sources, words, raw, keep=()):
    """{file: (the file or the thing outside that reaches it, by what)}; keep: files kept for another reason"""
    why = {}
    todo = []

    def mark(f, by, what):
        if f and f not in why:
            why[f] = (by, what)
            todo.append(f)

    code = [f for f in s.files if s.size[f]]
    mark(code[0], 'the entry', '')
    for f in s.files:
        if not s.size[f]:
            mark(f, 'a test build' if f in s.extra else 'no bytes', '')
    for _, (_, label) in race_syms.NAMES.items() if s.name == 'race' else ():
        mark(s.home.get(label), 'race_syms.NAMES', label)
    for _, (label, _) in race_syms.PATCHED.items() if s.name == 'race' else ():
        mark(s.home.get(label), 'race_syms.PATCHED', label)
    for w, path in words.items():
        for x in {w, w.removeprefix('MAIN_') if s.name == 'main' else w, w.removeprefix('RACE_VAR_')}:
            if len(x) > 3 and x in s.home:
                mark(s.home[x], path, x)
    if s.name == 'main':
        for other in sources.values():
            if other is not s:
                for f in other.files:
                    for w in WORD.findall(other.text[f]):
                        if w.startswith('main_') and w[5:] in s.home:
                            mark(s.home[w[5:]], f, w[5:])
    lo = s.sorted[0][0]
    for v, places in raw.items():
        # the overlays share their addresses: a number in one's source is about itself, one elsewhere about any
        for where in places:
            if lo <= v < s.end and (s.name == 'main' or where in s.text or not re.match(
                    r'src/(%s)/' % '|'.join(p for p in PROGRAMS if p != 'main'), where)):
                mark(s.file_at(v), where, f'the number {v:08X}')
    for f, what in keep:
        mark(f, 'KEEP', what)
    order = [f for _, f in s.sorted]
    after = dict(zip(order, order[1:]))
    while todo:
        f = todo.pop()
        for w in WORD.findall(s.text[f]):
            if w in s.home and s.home[w] != f:
                mark(s.home[w], f, w)
        # numeric local labels and .-relative places can't leave a file; running on can
        if runs_on(s.body[f]) and f in after:
            mark(after[f], f, runs_on(s.body[f]))
    return why


def traced(s, dead):
    """Where the built program without the dead files still leads into them: [(what, from file, into file)]."""
    data = bytearray(open(os.path.join(s.root, 'build', s.name, s.name + '.bin'), 'rb').read())
    base = BASES.get(s.name, OVERLAY)
    for a, f in s.sorted:
        if f in dead:
            n = min(s.size[f], len(data) - (a - base))
            data[a - base:a - base + n] = b'\xff' * n
    extra = {s.elf[label] for _, label in race_syms.NAMES.values() if label in s.elf} if s.name == 'race' else ()
    p = cave_check.Program(bytes(data), base, extra)
    found = set()
    for kind, table in (('branches', p.branches), ('loads', p.loads), ('takes the address of a table', p.tables)):
        for at, froms in table.items():
            if s.file_at(at) in dead:
                found |= {(kind, s.file_at(pc[0] if isinstance(pc, tuple) else pc), s.file_at(at)) for pc in froms}
    for i in range(0, len(data) - 3, 2):
        v = struct.unpack_from('>I', data, i)[0] & 0xDFFFFFFF
        if s.file_at(v) in dead and (not i & 3 or base + i not in p.code):
            f = s.file_at(base + i)
            if f and s.data_only(f) and max(data[max(i - 16, 0):i + 20]) < 0x40:
                continue        # a picture: a colour number a byte
            found.add((f'the word {v:08X} at {base + i:08X}', s.file_at(base + i), s.file_at(v)))
    return sorted(found, key=str), len(p.code)


def built(s):
    return open(os.path.join(s.root, 'build', s.name, s.name + '.bin'), 'rb').read()


def recorded(name, dead, recording, tree):
    """Dead files whose bytes the recording saw run or read: [(file, kind, first, last, pc's file)]. Writes say nothing:
    loading the program writes all of it. Before the main program is there (bios, and boot by code outside it) the same
    memory held the console's own programs."""
    import numpy as np
    from ram_map_check import ROW
    old = Source(name, tree, placed=True)
    new = Source(name, placed=True)
    same = built(new) == built(old)     # then a file renamed since is where it was
    was = {os.path.basename(f): f for f in old.files}
    spans = []
    lost = []
    for f in dead:
        if same:
            a = next(x for x, y in new.at if y == f)
            spans.append((a, a + new.size[f], f))
            continue
        g = f if f in old.size else was.get(os.path.basename(f))
        if g is None:
            lost.append(f)
            continue
        a = next(x for x, y in old.at if y == g)
        spans.append((a, a + old.size[g], f))
    hits, boot, swept = [], set(), {}
    seen = 0
    for run in glob.glob(os.path.join(recording, '*.acm')):
        prog = os.path.basename(run)[:-4]
        if prog == 'bios' or name != 'main' and prog != name and not (name == 'race' and prog == 'attract'):
            continue
        data = open(run, 'rb').read()
        rows = np.frombuffer(data, ROW, struct.unpack_from('<I', data, 4)[0], 168)
        rows = rows[(rows['kind'] != 5) & (rows['kind'] != 1)]
        seen += len(rows)
        first, end = rows['first'].astype(np.int64), rows['last'].astype(np.int64) + rows['width']
        for a, b, f in spans:
            for r in rows[(end > a) & (first < b)]:
                x, y, w, st = (int(r[k]) for k in ('first', 'last', 'width', 'stride'))
                at = [v for v in range(x, y + 1, st or 1) if a - w < v < b]
                if not at:
                    continue
                by = old.file_at(int(r['pc'])) if r['pc'] else None
                # A reader that steps evenly over SWEEP files and more, code that runs among them, wants none of them: the
                # console's memory test (one long every 0x400 bytes), a loop of the race's gone astray.
                if int(r['kind']) in (0, 3) and st and len({old.file_at(v) for v in range(x, y + 1, st)}) >= SWEEP:
                    swept.setdefault((by or f'{int(r["pc"]):08X}', x, y, st), set()).add(f)
                    continue
                if prog == 'boot' and not by:
                    boot.add(f)
                    continue
                hits.append((f, 'read write constant read run'.split()[int(r['kind'])], at[0], at[-1], by or f'{int(r["pc"]):08X}', prog))
    return hits, lost, seen, len(boot), swept


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('names', nargs='*')
    ap.add_argument('--recording')
    ap.add_argument('--recorded', type=os.path.abspath)
    ap.add_argument('--why')
    ap.add_argument('--list', action='store_true', help='each dead file with its size')
    a = ap.parse_args()
    sources = {n: Source(n, placed=n in (a.names or PROGRAMS)) for n in PROGRAMS}
    words, raw, bad = outside(), numbers(sources), 0
    for name in a.names or PROGRAMS:
        s = sources[name]
        keep = [(f, what) for f in s.files for pattern, what in KEEP if re.search(pattern, f)]
        plain, why = reach(s, sources, words, raw), reach(s, sources, words, raw, keep)
        if a.why:
            f = next((x for x in s.files if a.why in x), None)
            while f in why:
                print(f'{f}: {why[f][1]} in {why[f][0]}')
                f = why[f][0]
            continue
        left = [f for _, f in s.sorted if f not in why]
        named = {s.home[w] for f in left for w in WORD.findall(s.text[f]) if w in s.home and s.home[w] != f}
        unsure = [f for f in left if s.data_only(f) and f not in named]
        dead = [f for f in left if f not in unsure]
        print(f'== {name}: {len(s.sorted)} files, {s.end - s.sorted[0][0]:,} bytes; dead: {len(dead)} files, '
              f'{sum(s.size[f] for f in dead):,} bytes')
        for f in dead if a.list else ():
            print(f'  {s.size[f]:6d}  {f}')
        for f in unsure:
            print(f'  {s.size[f]:6d}  {f}   data, unnamed')
        for f in s.files:
            if f in why and f not in plain:
                print(f'  kept ({s.size[f]}): {f}: {why[f][1] if why[f][0] == "KEEP" else why[f][1] + " in " + why[f][0]}')
            elif f in why and os.path.basename(f).startswith('unused_') and s.size[f]:
                print(f'  shares ({s.size[f]}): {f}, by {why[f][1]} in {why[f][0]}')
        into, steps = traced(s, set(dead))
        for what, one, other in into:
            print(f'  LEADS INTO DEAD CODE: {what} in {one}: {other}')
            bad += 1
        print(f'  without them: {steps:,} instructions traced, {len(into)} lead into them')
        if a.recording:
            hits, lost, seen, boot, swept = recorded(name, left, a.recording, a.recorded)
            for (by, x, y, st), files in sorted(swept.items()):
                print(f'  swept: {len(files)} of them, by {by} reading {x:08X}-{y:08X} in steps of {st}')
            for f in lost:
                print(f'  not in the recorded source: {f}')
            show = {}
            for f, kind, x, y, by, prog in hits:
                show.setdefault((f, kind, by, prog), []).append((x, y))
            for (f, kind, by, prog), places in sorted(show.items()):
                print(f'  RECORDED {kind} of {f} {min(p[0] for p in places):08X}-{max(p[1] for p in places):08X} by {by} in {prog}')
                bad += f in dead
            print(f'  recording: {seen:,} stretches of runs and reads looked at, {len(hits)} in dead files'
                  + (f'; the memory of {boot} was also run or read by the console before the program was there' if boot else ''))
    sys.exit(bool(bad))


if __name__ == '__main__':
    main()
