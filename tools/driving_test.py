#!/usr/bin/env python3
"""Check that the race program still does exactly what it did before the cleanups (docs/driving_proof.md).

usage: driving_test.py [race.bin] [--files DIR] [--break [N]] [--jobs N] [--all]

The before is commit 69686d8's race program, SHA-1 c3647619..., built from git. race.bin (build/race/race.bin
by default; its .elf and .o beside it) is held to it in five ways:
1. Proof: from every place the rest of the game enters the race program, both do the same reads, writes and
   branches, for any input, wherever each keeps its code (tools/proof/prove.py). Changes made on purpose
   outside the driving are taken back for it first (tools/proof/on_purpose.py). Files that change the driving on
   purpose are the old ones for it (tools/proof/rewritten.py), and the program as it is is held to that build byte
   for byte, but for those files, whose own bytes are written down.
2. Patches: all 59 changes to CCE's race program are in what was proven.
3. Data: the files the driving reads (car tuning, the ground of each course) in DIR (build/cce_files by default)
   are the before's, the ground before tools/ground_split.py cut its squares; cut, it gives the same piece
   everywhere it was tried. And so is the source of what the race calls in the main program (tools/proof/main_before.py).
4. Driving: both drive the car on a race's memory, every car, controller and gearbox, and every write to
   memory is the same (tools/proof/drive.py), but for what the rewritten files keep for themselves. It shares no
   code with the proof.
5. Computer's cars: stepped early (src/race/ai/ai_early.s) they do the same as in CCE's order, on every course
   (tools/proof/rivals.py).

--break checks the test itself: two caves really cleaned up have to pass, the same with a mistake in it has to
fail, and so has the program with a bit flipped, N times (400 by default), in the changes' code. So has any bit
flipped where the program is changed on purpose, and mistakes in the source, in the rewritten files and beside them.
The mistakes put in the before don't depend on today's program: once caught, they are only made again when the test's own
code, or the memory the drives start from, has changed (--all: every time).

A branch that changes other files of the race on purpose, the computer's cars or the drawing, lists them in
tools/proof/changed.txt (tools/proof/changed.py). Nothing is proven of those, and each run names them.

Exits with 1 if anything differs or couldn't be checked.
"""
import argparse
import bisect
import collections
import contextlib
import copy
import ctypes
import functools
import glob
import hashlib
import io
import json
import multiprocessing
import os
import pickle
import random
import struct
import sys
import time

os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')      # numpy sets memory aside for each of its threads, in every worker
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import ground_split  # noqa: E402
from proof import breaks, changed, cleanup, drive, main_before, on_purpose, race, rewritten, rivals, variables  # noqa: E402

# What the driving reads besides the race program, at the before
DATA = {
    # the cars' tuning: the before's (df1f139a...) but for the top of Max's and the Wolf's automatic curve (src/tuning/cars.s)
    'CMVDATA.BIN': 'aaa0cab19d79be1af783675536a216c148190806',
    'CS0_COL.BIN': '01a88ff7ac64f8a76319192a3515a70be7f06f50',      # each course's ground and walls
    'CS1_COL.BIN': '5610d10a2e3987b4083cef063ea2964823384a47',
    'CS12_COL.BIN': 'aa57add244baf98d10aa2c4ca994edcd3a9370e3',
    'CS2_COL.BIN': 'c1b7636747bf044b78b2e6db135da8625bafdba2',
    'CS3_COL.BIN': '6d54fe54856372ac643b5a7ae931356a6adabf86',
    'CS4_COL.BIN': '5b9809d7861599db3b6547fa9aed6f3063895039',
}
TICKS = 100
EACH = 250 << 20        # the memory a worker takes, bytes
# In the patches, read by nothing: two fillers between constants, and a pointer left over
UNUSED = ((0x06035720, 0x06035722), (0x0604DCAC, 0x0604DCB0), (0x0603E4F0, 0x0603E4F4))

# Flipped bits that do change something, where the drives don't go: a return to somewhere else, a value handed over
# on the stack, a register a function returns; numbers that read as instructions, a function only an object calls
UNDRIVEN = ((0x06029B78, 5), (0x0603CAF4, 12), (0x06045C22, 12), (0x0603C6FE, 7), (0x0603CB22, 10), (0x0602F7DE, 5),
            (0x06043F0E, 2), (0x06043FA2, 3), (0x06045CFE, 1), (0x06040FD4, 0))


class Name:
    """An address of a build as label+offset."""

    def __init__(self, labels):
        end = labels.get('program_end', race.END)
        at = sorted((v, k) for k, v in labels.items() if race.BASE <= v < end and not k.startswith(('.L', 'proof_')))
        self.at, self.names = [v for v, _ in at], [k for _, k in at]

    def __call__(self, a):
        i = bisect.bisect_right(self.at, a) - 1
        return f'{self.names[i]}+{a - self.at[i]:X}' if i >= 0 else f'{a:08X}'


def say(ok, text):
    print(('ok    ' if ok else 'FAIL  ') + text, flush=True)
    return ok


def itself():
    """The instructions of the before the proof goes through when both programs are the before."""
    p = race.prove(race.before()[0], race.before_labels())
    return p.a_seen if not p.failures else None


def check_proof(new, labels, pool):
    t = time.time()
    every = pool.apply_async(itself)
    p = race.prove(new, labels, variables=variables.Linked(labels))
    every = every.get()
    missing = every - p.a_seen if every else {0}
    ok = say(not (p.failures or missing),
             f'proof: {len(p.a_seen):,} instructions and {len(p.map):,} bytes of data do the same; '
             f'{sum(a != b for a, b in p.pairs):,} of {len(p.pairs):,} places have moved ({time.time() - t:.0f} s)')
    name = Name(labels)
    for where, why in p.failures[:20]:
        a, _, b = where.partition('/')
        print(f'      before {a}' + (f', now {b} ({name(int(b, 16))})' if b else '') + f': {why}')
    if len(p.failures) > 20:
        print(f'      and {len(p.failures) - 20} more')
    if missing and not p.failures:
        print(f'      {len(missing):,} instructions were never compared, the first at {min(missing):08X}')
    return p, ok


def compared(p):
    """The before's bytes that are in the proof: code, constants, data, switch tables."""
    seen = set(p.map)
    seen.update(a + i for a in p.a_seen for i in (0, 1))
    seen.update(a + i for a, n in p.a_lits.items() for i in range(n))
    seen.update(x for lo, hi in p.a_tables.items() for x in range(lo, hi))
    return seen


def check_patches(p):
    """Each byte the patches changed is in the proof, or is one nothing reaches."""
    seen = compared(p)
    lines = race.patch_lines()
    old, _ = race.before()
    names = {n for *_, n in lines}
    lost = [(s, n) for s, e, new, n in lines if old[s - race.BASE:e - race.BASE] != new]
    every = {a for s, e, _, _ in lines for a in range(s, e)}
    out = sorted(every - seen)
    unknown = [a for a in out if not known_unused(old, a)]
    ok = say(not lost and not unknown and len(names) == 59,
             f'patches: all {len(names)} are in the before, and {len(every) - len(out):,} of their {len(every):,} '
             f'bytes in the proof; nothing reaches the other {len(out)}')
    for a in unknown[:10]:
        print(f'      {a:08X} is not in the proof')
    return ok


def known_unused(old, a):
    """Filler nothing runs or reads: a nop, or one of the few other words in UNUSED."""
    return old[(a & ~1) - race.BASE:][:2] == b'\0\x09' or any(lo <= a < hi for lo, hi in UNUSED)


def check_ground(job):
    """What is wrong with a course's ground file, or None: it has to be the before's, cut, and to give the same."""
    path, name, want = job
    uncut = os.path.join(ground_split.UNCUT, name)
    if not os.path.exists(uncut):
        return f'{uncut} is missing: make disc'
    old, new = open(uncut, 'rb').read(), open(path, 'rb').read()
    if hashlib.sha1(old).hexdigest() != want:
        return f'{uncut} is not the before\'s'
    try:
        cut = ground_split.split(name, old)[0]
    except SystemExit as e:
        return str(e)
    if cut != new or open(os.path.join(ground_split.CUT, name), 'rb').read() != new:
        return f'{path} is not {uncut} as tools/ground_split.py cuts it'
    if why := other_pieces(old, new):
        return f'{path}: {why}'
    try:
        ground_split.check(old, new, random.Random(name))
    except AssertionError as e:
        return f'{path} gives another piece: {e}'


def other_pieces(old, new):
    """What the cut ground has otherwise than the uncut one before the lists, or None: the pieces have to be the same
    bytes. Shares nothing with ground_split.py, which made the cut one."""
    grids, load, pieces = 0x8000, 0x00220000, 0x8000
    first, now = (min(p for p, in struct.iter_unpack('>I', d[:grids]) if p) - load for d in (old, new))
    if now < first:
        return f'its lists begin at {now:X}, among the pieces, which end at {first:X}'
    at = next((i for i in range(pieces, first) if old[i] != new[i]), None)
    return None if at is None else f'the piece at {at:X} is another'


def check_data(files, pool):
    d = os.path.join(files, 'DAYTONA')
    bad, ground = [], []
    for name, want in DATA.items():
        path = os.path.join(d, name)
        if not os.path.exists(path):
            bad.append(f'{path} is missing: make disc, or --files')
            continue
        if name in ground_split.FILES:
            ground.append((path, name, want))
            continue
        data = open(path, 'rb').read()
        if hashlib.sha1(data).hexdigest() != want:
            bad.append(f'{path} is not the before\'s')
    bad += filter(None, pool.map(check_ground, ground, 1))
    say(not bad, f'data: the {len(DATA)} files the driving reads are the before\'s, but for the cuts in the ground\'s '
                 f'{len(ground)}, which give the same pieces')
    for b in bad:
        print('      ' + b)
    return not bad


def check_main(path):
    """What the race program calls in the main program is the before's (tools/proof/main_before.py)."""
    mine, bad = main_before.check(path)
    say(not bad, f'main program: the {len(mine)} files of src/main the race can get to are the before\'s, but for '
                 f'{len(mine & main_before.CHANGED.keys())} that don\'t touch the race' if not bad else
        'main program: changed where the race can get to: ' + ', '.join(bad[:10]))
    return not bad


def moved(p, where, labels):
    """An address in the before's program or variables -> the one in the program as it is. where: from the build that was
    proven; labels: the program's."""
    pairs = dict(p.map)
    pairs.update((a, min(b)) for a, b in p.pointers.items())
    pairs.update(p.pairs)
    return {a: where(b) for a, b in pairs.items()} | variables.pairs(labels)


# --- what the workers share: written to a file once, and read by each of them once

def share(name, *values):
    path = os.path.join(ROOT, 'build', 'proof', f'share_{name}_{time.time_ns()}.pickle')
    for old in os.listdir(os.path.dirname(path)):
        if old.startswith(f'share_{name}_'):
            os.remove(os.path.join(os.path.dirname(path), old))
    with open(path, 'wb') as f:
        pickle.dump(values, f, pickle.HIGHEST_PROTOCOL)
    return path


@functools.lru_cache(3)
def shared(path):
    with open(path, 'rb') as f:
        return pickle.load(f)


def one_drive(job):
    path, n, ram, setup = job
    old, new, pairs, kept = shared(path)
    return drive.scenario((old, new, pairs, ram, *setup, n, TICKS, True, kept))


def one_order(job):
    path, course, seed = job
    old, new, labels, pairs = shared(path)
    return rivals.order((old, new, labels, pairs, course, seed))


def one_alone(job):
    path, course = job
    _, new, labels, pairs = shared(path)
    return rivals.alone((new, labels, pairs, course))


def start_drives(old, now, pairs, pool):
    """The drives, begun: for drives()."""
    rams, bad = drive.rams(), drive.wrong()
    if bad:
        return bad, None, 0, 0
    paths = [share(name, on_purpose.driving_put_in(old, car), now.data, pairs, (rewritten.KEPT_BEFORE, rewritten.kept(now.labels)))
             for name, car in (('drives', None), ('drives_gallop', on_purpose.GALLOP))]
    setups = [(car, pad, gears) for car in range(11) for pad in range(3) for gears in range(2)]
    todo = [(paths[s[0] == on_purpose.GALLOP], i, rams[(i + i // len(rams)) % len(rams)], s) for i, s in enumerate(setups)]
    return None, pool.imap_unordered(one_drive, todo), len(todo), time.time()


def drives(begun, p):
    wrong, results, count, t = begun
    if wrong:
        return say(False, f'driving: the moments in {drive.RAM} can\'t be used ({"; ".join(wrong)}): driving_test.py --states DIR')
    ran, read, writes, ticks, bad = set(), set(), 0, 0, []
    for name, n, why, w, places, bytes_ in results:
        ran.update(places)
        read.update(bytes_)
        ticks, writes = ticks + n, writes + w
        if why:
            bad.append(f'{name}: {why}')
    ok = say(not bad, f'driving: {count - len(bad)} of {count} drives the same, {ticks:,} ticks, '
                      f'{writes:,} writes ({time.time() - t:.0f} s)')
    for b in bad[:10]:
        print('      ' + b)
    unknown = sorted(read - compared(p))
    ok &= say(not unknown, f'reads: all {len(read):,} bytes of the program they read are in the proof' if not unknown
              else f'reads: the proof never compared {", ".join(f"{a:08X}" for a in unknown[:20])}')
    return ok


def rivals_against(old, c, now, pairs):
    """What the computer's cars are held to: (the before's program, None), or (None, the files in changed.txt they go
    through), and then the program is held to itself."""
    ran = rivals.steps(now.data, pairs, 't7')
    own = [f for lo, hi, f in c.not_held() if any(lo <= a < hi for a in ran)]
    return (None, own) if own else (old, None)


def start_rivals(old, now, pairs, pool):
    """The computer's cars' races, begun: for check_rivals()."""
    if bad := rivals.wrong():
        return bad, None, None, 0
    path = share('rivals', old, now.data, now.labels, pairs)
    orders = pool.map_async(one_order, [(path, c, s) for s in range(rivals.SEEDS) for c in rivals.COURSES], 1)
    return None, orders, pool.map_async(one_alone, [(path, c) for c in rivals.COURSES], 1), time.time()


def check_rivals(begun, own, now, pairs):
    """The computer's cars stepped early do as they do in CCE's order."""
    bad, orders, alone, t = begun
    if bad:
        return say(False, f'computer\'s cars: the races in {rivals.RAM} can\'t be used ({"; ".join(bad)}): '
                          'docs/driving_proof.md says how to make them')
    orders, alone = orders.get(), alone.get()
    bad = [f'{n}: {why}' for n, _, _, why in orders if why]
    ok = say(not bad, f'computer\'s cars: early or in CCE\'s order, the same memory in {sum(o[1] for o in orders):,} ticks of '
                      f'{len(rivals.COURSES)} courses, {sum(o[2] for o in orders):,} steps ({time.time() - t:.0f} s)')
    if own:
        print(f'      held to themselves, not to the before\'s: they go through {", ".join(own)}, changed on purpose')
    touch = [f'{c}: {why}' for c, _, why in alone if why]
    ok &= say(not touch, f'computer\'s cars: none of {sum(a[1] for a in alone):,} steps touches another computer\'s car')
    count, wrong = rivals.refusals(now.data, now.labels, pairs)
    ok &= say(not wrong, f'computer\'s cars: stepped early only when they may be, in {count} cases')
    for b in (bad + touch + wrong)[:10]:
        print('      ' + b)
    return ok


# Mistakes in ai_early.s: (what, a label before it, how the instruction starts, the wrong one)
RIVAL_SLIPS = (('the cars left not noted', 'ai_early_frame_end', '10d2', '0009'),
               ('every second car the master\'s', 'ai_early_cars', 'c803', 'c801'),
               ('ai_early_start_slave an instruction late', 'ai_early_start_slave', 'c7', '0009'),
               ('r9 not given back', 'ai_early_frame_end', '69f6', '60f6'),
               ('gbr not given back', 'ai_early_frame_end', '4f17', '60f6'),
               ('r14 lost in the wait', 'ai_early_course_wait', '4f26', '6ef6'),
               ('the second player\'s race let in', 'ai_early_may', '4001', '4009'))


def check_rival_breaks(old, now, pairs, pool):
    """Mistakes in ai_early.s are caught, and a race that isn't its course's."""
    new, labels, ok, todo = now.data, now.labels, True, []
    for what, label, right, wrong in RIVAL_SLIPS:
        broken, at = bytearray(new), labels[label] - race.BASE
        at = next(k for k in range(at, at + 0x100, 2) if new[k:k + 2].hex().startswith(right))
        broken[at:at + 2] = bytes.fromhex(wrong)
        todo.append((what, bytes(broken), True))
    for flag in (*rivals.NO, 'mode'):       # each flag's address is another's
        at, other = (labels['.L_ai_early_' + n] - race.BASE for n in (flag, 'paused' if flag != 'paused' else 'restart'))
        todo.append((f'{flag} not asked about', new[:at] + new[other:other + 4] + new[at + 4:], False))
    noticed = {what: rivals.refusals(broken, labels, pairs)[1] for what, broken, _ in todo}
    driven = {}                             # the ones only a race shows, all begun at once
    for what, broken, drive_too in todo:
        if drive_too and not noticed[what]:
            path = share('slip' + str(len(driven)), old, broken, labels, pairs)
            driven[what] = pool.map_async(one_order, [(path, c, 0) for c in rivals.COURSES], 1)
    for what, *_ in todo:
        why = noticed[what] or [o[3] for o in driven[what].get() if o[3]] if what in driven else noticed[what]
        ok &= say(bool(why), f'break: computer\'s cars with {what} are ' + (f'caught: {why[0]}' if why else 'UNNOTICED'))
    ram = rivals.load('t7')
    count, first = rivals.COUNT & 0xFFFFF, rivals.FIRST & 0xFFFFF
    taken = [w for w, course, r in (
        ('Three Seven\'s race for Seaside', 'sea', ram),
        ('a race with one car counted', 't7', ram[:count] + b'\1' + ram[count + 1:]),
        ('a race with no car in the row', 't7', ram[:first] + bytes(4) + ram[first + 4:])) if not rivals.isnt(course, r)]
    return ok & say(not taken, 'break: a race of another course or without its cars is refused' if not taken
                    else f'break: UNNOTICED: {", ".join(taken)}')


def try_cleanup(slip):
    new, labels = cleanup.cleaned(slip)
    p = race.prove(new, labels, stop=1 if slip else 200)
    return slip, [f'{a}: {b}' for a, b in p.failures[:1]]


def check_on_purpose(new, labels):
    """One more bit changed in a place that is changed on purpose has to be refused, each of them."""
    through, count = [], 0
    for at, n in on_purpose.places(new, labels):
        for i in range(8 * n):
            broken = bytearray(new)
            broken[at - race.BASE + i // 8] ^= 1 << i % 8
            count += 1
            if not on_purpose.take_back(bytes(broken), labels)[2]:
                through.append(f'{at + i // 8:08X} bit {i % 8}')
    return say(not through, f'break: each of the {count:,} bits of the places changed on purpose is held' if not through
               else f'break: UNNOTICED where the program is changed on purpose: {", ".join(through[:10])}')


def check_rewritten(was, now):
    """The program as it is, held to the build that is proven (tools/proof/rewritten.py)."""
    c = rewritten.Compared(was, now)
    say(not c.bad, f'rewritten: {len(rewritten.FILES)} files do something else on purpose, and have the bytes written '
                   f'down for them; the rest is the build that is proven, with {c.moved:,} addresses and branches moved'
        if not c.bad else f'rewritten: {len(c.bad)} places are neither the build that is proven nor what is written down')
    print(f'      {rewritten.WHY}')
    for name, what in rewritten.DIFFERENCES:
        print(f'      meant to differ, {name}: {what}')
    for b in c.bad[:10]:
        print('      ' + b)
    return c


def check_changed():
    """The files in changed.txt are as they were when they were looked at. Names each: nothing here is proven of them."""
    commit, files = changed.read()
    if not files:
        return True
    stale = changed.stale()
    say(not stale, f'NOT PROVEN: {len(files)} files are changed on purpose (tools/proof/changed.txt), and are the ones that were '
                   f'looked at; the proof has them as at {commit}' if not stale else
        f'changed on purpose, and again since that was looked at: {", ".join(stale)}. tools/proof/changed.py --add')
    whys = collections.defaultdict(list)
    for f, (_, why) in files.items():
        whys[why].append(f)
    for why, names in whys.items():
        print(f'      {why}: {", ".join(names)}')
    return not stale


def check_variables(labels):
    """Says where the variables are."""
    there, lacks = variables.stretches(labels)
    away = [s for s in there if s[0] != s[2]]
    say(True, f'variables: {sum(n for _, n, _ in there):,} bytes, ' + ('where the before had them' if not away else
        f'{sum(n for _, n, _ in away):,} of them elsewhere, held to the before by their names') +
        (f'; {len(lacks)} are gone' if lacks else ''))


def flipped(now, at, bit):
    data = bytearray(now.data)
    data[at - race.BASE] ^= 1 << bit
    broken = copy.copy(now)
    broken.data = bytes(data)
    return broken


def through(job):
    """The flipped bits of a list that the comparison with the proven build doesn't notice."""
    path, flips = job
    was, now, c = shared(path)
    return [f'{a:08X} bit {b}' for a, b in flips if not rewritten.Compared(was, flipped(now, a, b), c).bad]


def slipped(job):
    """The source with a mistake in it, checked as the driving test does: (what, what has to notice it, {what noticed:
    how})"""
    text_of, now, (what, by_what, path, text, by) = job
    # a folder of its own, by the mistake: another's file in it would be a second mistake
    out = os.path.join(rewritten.OUT, 'slip_' + hashlib.sha1(repr((what, path, text, by)).encode()).hexdigest()[:10])
    over = os.path.join(out, 'over')
    source = text_of if path == changed.MASTER else open(os.path.join(ROOT, path)).read()
    wrong, count = text.subn(by, source) if hasattr(text, 'subn') else (source.replace(text, by), source.count(text))
    if count != 1:
        return what, by_what, {'nothing': f'the text to change is {count} times in {path}'}
    os.makedirs(os.path.dirname(os.path.join(over, path)), exist_ok=True)
    with open(os.path.join(over, path), 'w', newline='\n') as f:
        f.write(wrong)
    if path == changed.MASTER:
        now, over = rewritten.built(wrong, out), []
    else:
        gaps, over = now.gaps, [over]
        now = rewritten.built(text_of, out, over)
        now.gaps = gaps
    was = rewritten.held(now, over, out)
    held, _, bad = on_purpose.take_back(was.data, was.labels)
    p = race.prove(held, was.labels, variables=variables.Linked(was.labels))
    was.code, was.switches = p.b_seen, p.b_tables
    found = {'proof': bad or [f'{a}: {b}' for a, b in p.failures], 'comparison': rewritten.Compared(was, now).bad}
    return what, by_what, {k: v[0] for k, v in found.items() if v}


def check_rewritten_breaks(count, was, now, c, text, pool):
    t = time.time()
    path = share('flips', was, now, c)
    inside = [(a, b) for lo, hi in c.file_ranges() for a in range(lo, hi) for b in range(8)]
    own = {a for a, _ in inside} | {a for lo, hi, _ in c.not_held() for a in range(lo, hi)}
    rng = random.Random(count)
    rest = [a for a in range(race.BASE, now.end) if a not in own]
    outside = [(rng.choice(rest), rng.randrange(8)) for _ in range(count)]
    loose = set(changed.read()[1])
    slips = [s for s in rewritten.SLIPS if s[2] not in loose or s[2] == changed.MASTER]
    results = pool.imap(slipped, [(text, now, s) for s in slips])
    ok = True
    for flips, what in ((inside, 'bits of the rewritten files\' bytes, every one,'),
                        (outside, 'random bits of the rest of the program')):
        missed = sum(pool.map(through, [(path, flips[i::40]) for i in range(40)]), [])
        ok &= say(not missed, f'break: {len(flips):,} {what} are held' if not missed else
                  f'break: UNNOTICED: {", ".join(missed[:10])}')
    for what, by_what, found in results:
        ok &= say(by_what in found, f'break: {what} is caught by the {by_what}: {found[by_what]}' if by_what in found
                  else f'break: {what} went UNNOTICED by the {by_what}; {found or "nothing noticed"}')
    if len(slips) < len(rewritten.SLIPS):
        print(f'      {len(rewritten.SLIPS) - len(slips)} mistakes weren\'t made: their files are in changed.txt')
    print(f'      ({time.time() - t:.0f} s)')
    return ok


def check_longer(was, now, p, text, pool):
    """The program with so much more in it that its variables move does the same; with one of their addresses left it doesn't."""
    more = max(now.labels['race_ram'] - now.end, 0) + 0x400
    tables = '    .section .tables, "a"\n'
    if text.count(tables) != 1:
        return say(False, f'break: race.s has {text.count(tables)} times {tables.strip()}')
    longer = rewritten.built(text.replace(tables, f'    .space {more}\n' + tables), os.path.join(rewritten.OUT, 'longer'))
    longer.gaps = now.gaps
    c = rewritten.Compared(was, longer)
    far = longer.labels['race_ram'] - now.labels['race_ram']
    why = c.bad or ([] if far > 0 else ['its variables didn\'t move'])
    if not why:
        path = share('longer', on_purpose.driving_put_in(race.before()[0]), longer.data, moved(p, c.where, longer.labels),
                     (rewritten.KEPT_BEFORE, rewritten.kept(longer.labels)))
        why = [f'{x[0]}: {x[2]}' for x in pool.map(one_drive, [(path, i, drive.rams()[2 * i], s) for i, s in enumerate(
            ((0, 0, 0), (4, 2, 1), (8, 1, 0)))], 1) if x[2]]
    ok = say(not why, f'break: the program with {more:,} bytes more and its variables {far:,} further on passes' if not why
             else f'break: the program with {more:,} bytes more fails: {why[0]}')
    name = 'CONTACT_SOUND_WAIT_A'
    at = next(a for a in sorted(longer.addresses) if longer.long(a) == longer.labels[name])
    data = bytearray(longer.data)
    data[at - race.BASE:at - race.BASE + 4] = now.labels[name].to_bytes(4, 'big')
    left = copy.copy(longer)
    left.data = bytes(data)
    bad = rewritten.Compared(was, left, c).bad
    return ok & say(bool(bad), 'break: the same with one variable\'s address left where it was is ' +
                    (f'caught: {bad[0]}' if bad else 'UNNOTICED'))


def check_data_breaks():
    """One height changed in each course's ground is caught, and moments that are missing or the same."""
    missed = []
    for name in ground_split.FILES:
        old, new = (open(os.path.join(d, name), 'rb').read() for d in (ground_split.UNCUT, ground_split.CUT))
        n = next(iter(ground_split.squares(old)))[0]                # a list; its first piece
        at = 0x8000 + 52 * struct.unpack_from('>H', old, n + 2)[0] + 51
        if not other_pieces(old, new[:at] + bytes([new[at] ^ 1]) + new[at + 1:]):
            missed.append(name)
    ok = say(not missed, 'break: one height changed in a course\'s ground is ' +
             ('caught, in each of them' if not missed else f'UNNOTICED in {", ".join(missed)}'))
    names = drive.rams()
    moments = {n: race.unzip(os.path.join(drive.RAM, n + '.gz')) for n in names}
    missed = [what for what, m in (('one is missing', {n: moments[n] for n in names[1:]}),
                                   ('two are the same', {**moments, 'sea_30': moments['sea_10']}),
                                   ('all are the same', dict.fromkeys(names, moments['sea_10']))) if not drive.faults(m)]
    return ok & say(not missed, 'break: a moment that is missing or there twice is ' +
                    ('caught' if not missed else f'UNNOTICED: {", ".join(missed)}'))


def check_before_breaks(count, jobs, pool):
    """What the proof and the drives notice with mistakes in the before itself: the program as it is has no part in it."""
    t, ok = time.time(), True
    cleaned = pool.imap(try_cleanup, [None, *cleanup.SLIPS])
    lines = race.patch_lines()
    p = race.prove(race.before()[0], race.before_labels())
    words = sorted({a & ~1 for s, e, _, _ in lines for a in range(s, e)} & p.a_seen)
    rng = random.Random(count)
    todo = [(rng.choice(words), rng.randrange(16)) for _ in range(count)]
    for slip, why in cleaned:
        if slip is None:
            ok &= say(not why, 'break: two caves cleaned up for real pass')
        else:
            ok &= say(bool(why), f'break: the same with {slip} is caught' if why else
                      f'break: the same with {slip} went UNNOTICED')
    same, through = [], []
    with multiprocessing.Pool(jobs, breaks.start) as flipping:
        known = flipping.imap_unordered(breaks.flips, [[x] for x in UNDRIVEN])
        for part in flipping.imap_unordered(breaks.flips, [todo[i:i + 10] for i in range(0, count, 10)]):
            same += [(a, b) for a, b, why in part if why is None]
        for part in known:
            through += [f'{a:08X} bit {b}' for a, b, why in part if why is None]
    ok &= say(not through, f'break: {len(UNDRIVEN)} flipped bits the drives can\'t notice are caught' if not through
              else f'break: UNNOTICED: {", ".join(through)}')
    # A bit that makes no difference (in a filler instruction, say) can't be caught by anyone: the drives, which
    # know nothing of the proof, have to find it harmless too.
    unlike = [f'{a:08X} bit {b}: {why}' for a, b, why in pool.imap_unordered(harmless, same) if why]
    ok &= say(not unlike, f'break: of {count} flipped bits in the changes\' code {count - len(same)} are caught; the '
                          f'other {len(same)} change nothing, and drive the same ({time.time() - t:.0f} s)')
    for u in unlike:
        print('      the proof missed ' + u)
    return ok


def once(what, do):
    """do(), or what it printed the last time if that was all right and nothing it depends on has changed since."""
    code = [os.path.join(ROOT, 'tools', f) for f in ('driving_test.py', 'cave_check.py', 'race_syms.py', 'ground_split.py')]
    code += glob.glob(os.path.join(ROOT, 'tools', 'proof', '*.py')) + glob.glob(os.path.join(drive.RAM, '*.gz'))
    code += glob.glob(os.path.join(ground_split.UNCUT, '*.BIN'))
    key = hashlib.sha1(f'{what} {sys.version}'.encode())
    for f in sorted(code):
        key.update(os.path.basename(f).encode() + hashlib.sha1(open(f, 'rb').read()).digest())
    path = os.path.join(ROOT, 'build', 'proof', 'kept.json')
    kept = json.load(open(path)) if os.path.exists(path) else {}
    if kept.get(what, {}).get('key') == key.hexdigest():
        print(kept[what]['text'] + f'      (from {kept[what]["when"]}: nothing it depends on has changed)', flush=True)
        return True
    text = io.StringIO()
    with contextlib.redirect_stdout(text):
        ok = do()
    print(text.getvalue(), end='', flush=True)
    if ok:
        kept[what] = {'key': key.hexdigest(), 'when': time.strftime('%Y-%m-%d %H:%M'), 'text': text.getvalue()}
        with open(path, 'w') as f:
            json.dump(kept, f, indent=1)
    return ok


def workers():
    """How many workers: three quarters of the CPU's threads, if there is memory for them."""
    most = max(1, (os.cpu_count() or 2) * 3 // 4)
    if os.name != 'nt':
        return most

    class Memory(ctypes.Structure):
        _fields_ = [('size', ctypes.c_ulong), ('load', ctypes.c_ulong)] + [(n, ctypes.c_ulonglong) for n in (
            'all', 'free', 'all_paged', 'free_paged', 'all_virtual', 'free_virtual', 'extended')]
    m = Memory()
    m.size = ctypes.sizeof(m)
    ctypes.windll.kernel32.GlobalMemoryStatusEx(ctypes.byref(m))
    return max(2, min(most, int((m.free - 2**30) / EACH)))


def harmless(flip):
    """What the drives say about a flipped bit: (address, bit, what differs or None)."""
    old, _ = race.before()
    a, bit = flip
    new = bytearray(old)
    new[a - race.BASE + (bit < 8)] ^= 1 << bit % 8
    where = {x: x for x in range(race.BASE, race.VARIABLES_END)}
    rams = drive.rams()
    for i, (car, pad, gears) in enumerate(((0, 0, 0), (4, 2, 1), (8, 1, 0))):
        why = drive.scenario((old, bytes(new), where, rams[(a // 2 + i) % len(rams)], car, pad, gears, i, 40, False,
                              ((), ())))[2]
        if why:
            return a, bit, why
    return a, bit, None


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('race', nargs='?', default=os.path.join(ROOT, 'build', 'race', 'race.bin'))
    ap.add_argument('--files', default=os.path.join(ROOT, 'build', 'cce_files'))
    ap.add_argument('--break', dest='breaks', nargs='?', type=int, const=400)
    ap.add_argument('--states', help='make the drives\' starting memory from the bot\'s save states in DIR '
                                     '(build/bot), and stop')
    ap.add_argument('--rivals', help='keep the races with computer\'s cars from the save states in DIR, one a course '
                                     '(t7, dino, sea, np, desert .mcs), and stop')
    ap.add_argument('--disc', help='with --rivals: make the states that DIR hasn\'t got first, from boot with this disc\'s .cue')
    ap.add_argument('--jobs', type=int, default=0)
    ap.add_argument('--all', action='store_true', help='make every mistake again')
    a = ap.parse_args()
    bot = os.path.join(os.path.dirname(os.path.dirname(drive.RAM)), 'bot')
    try:
        if not os.path.isdir(drive.RAM) and not a.states and os.path.isdir(os.path.join(bot, drive.COURSES['desert'][0])):
            drive.keep(bot)
        if a.states:
            drive.keep(a.states)
            print(f'{len(drive.rams())} in {drive.RAM}')
        if a.rivals:
            if a.disc:
                rivals.make(a.disc, a.rivals)
            rivals.keep(a.rivals)
            print(f'{len(rivals.COURSES)} in {rivals.RAM}')
    except (OSError, ValueError) as e:
        raise SystemExit(f'nothing kept: {e}')
    if a.states or a.rivals:
        return
    new = open(a.race, 'rb').read()
    print(f'{a.race}: {len(new):,} bytes, SHA-1 {hashlib.sha1(new).hexdigest()}')
    race.before()                           # built once, before the workers all want it
    a.jobs = a.jobs or workers()
    with multiprocessing.Pool(a.jobs) as pool:
        ok = check(a, pool)
    print('PASS: the driving is the before\'s, but for the two slide kinds in on_purpose.py, the Gallop\'s grip and the rewritten files' + (
        ' and the ones in tools/proof/changed.txt' if changed.read()[1] else '') if ok else 'FAIL')
    sys.exit(not ok)


def check(a, pool):
    # the program with the main program where it was for the before, and the build that is proven
    now = rewritten.real(a.race, os.path.join(ROOT, 'build', 'proof', 'now'))
    was = rewritten.held(now)
    ok = check_changed()
    held, whys, bad = on_purpose.take_back(was.data, was.labels)
    ok &= say(not bad, f'on purpose: {len(whys)} places are not the before\'s, by tools/proof/on_purpose.py; the proof '
                       f'takes them back first' if not bad else 'on purpose: ' + '; '.join(bad))
    for why in whys:
        print('      ' + why)
    p, proven = check_proof(held, was.labels, pool)
    was.code, was.switches = p.b_seen, p.b_tables
    check_variables(now.labels)
    c = check_rewritten(was, now)
    ok &= proven and not c.bad
    old, _ = race.before()
    if p.failures or c.bad:
        ok &= check_data(a.files, pool) & check_main(a.race)
        ok = say(False, 'patches and driving: not checked, the lines above say where to look')
    else:
        pairs = moved(p, c.where, now.labels)
        against, own = rivals_against(old, c, now, pairs)
        races, driven = start_rivals(against, now, pairs, pool), start_drives(old, now, pairs, pool)
        ok &= check_data(a.files, pool) & check_main(a.race) & check_patches(p)
        ok &= drives(driven, p) & check_rivals(races, own, now, pairs)
    if a.breaks is not None:
        ok &= check_on_purpose(was.data, was.labels)
        ok &= check_data_breaks()
        text = rewritten.order(a.race)[0]
        ok &= check_rewritten_breaks(a.breaks, was, now, c, text, pool)
        ok &= check_longer(was, now, p, text, pool)
        of_before = functools.partial(check_before_breaks, a.breaks, a.jobs, pool)
        ok &= of_before() if a.all else once(f'{a.breaks} mistakes in the before', of_before)
        if not p.failures and not c.bad and not rivals.wrong():
            ok &= check_rival_breaks(against, now, pairs, pool)
    return ok


if __name__ == '__main__':
    main()
