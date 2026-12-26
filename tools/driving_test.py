#!/usr/bin/env python3
"""Check that the race program still does exactly what it did before the cleanups (docs/driving_proof.md).

usage: driving_test.py [race.bin] [--files DIR] [--break [N]] [--jobs N]

The before is commit 69686d8's race program, SHA-1 c3647619..., built from git. race.bin (build/race/race.bin
by default; its .elf and .o beside it) is held to it in five ways:
1. Proof: from every place the rest of the game enters the race program, both do the same reads, writes and
   branches, for any input, wherever each keeps its code (tools/proof/prove.py). Changes made on purpose
   outside the driving are taken back for it first (tools/proof/on_purpose.py).
2. Patches: all 59 changes to CCE's race program are in what was proven.
3. Data: the files the driving reads (car tuning, the ground of each course) in DIR (build/cce_files by default)
   are the before's, the ground before tools/ground_split.py cut its squares; cut, it gives the same piece
   everywhere it was tried. And so is the source of what the race calls in the main program (tools/proof/main_before.py).
4. Driving: both drive the car on a race's memory, every car, controller and gearbox, and every write to
   memory is the same (tools/proof/drive.py). It shares no code with the proof.
5. Computer's cars: stepped early (src/race/ai/ai_early.s) they do the same as in CCE's order, on every course
   (tools/proof/rivals.py).

--break checks the test itself: two caves really cleaned up have to pass, the same with a mistake in it has to
fail, and so has the program with a bit flipped, N times (400 by default), in the changes' code. So has any bit
flipped where the program is changed on purpose.

Exits with 1 if anything differs or couldn't be checked.
"""
import argparse
import bisect
import hashlib
import multiprocessing
import os
import random
import struct
import sys
import time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import ground_split  # noqa: E402
from proof import breaks, cleanup, drive, main_before, on_purpose, race, rivals  # noqa: E402

# What the driving reads besides the race program, at the before
DATA = {
    'CMVDATA.BIN': 'df1f139ad888a108623880cc548f226166813f26',      # the cars' tuning
    'CS0_COL.BIN': '01a88ff7ac64f8a76319192a3515a70be7f06f50',      # each course's ground and walls
    'CS1_COL.BIN': '5610d10a2e3987b4083cef063ea2964823384a47',
    'CS12_COL.BIN': 'aa57add244baf98d10aa2c4ca994edcd3a9370e3',
    'CS2_COL.BIN': 'c1b7636747bf044b78b2e6db135da8625bafdba2',
    'CS3_COL.BIN': '6d54fe54856372ac643b5a7ae931356a6adabf86',
    'CS4_COL.BIN': '5b9809d7861599db3b6547fa9aed6f3063895039',
}
TICKS = 100
# In the patches, read by nothing: two fillers between constants, and a pointer left over
UNUSED = ((0x06035720, 0x06035722), (0x0604DCAC, 0x0604DCB0), (0x0603E4F0, 0x0603E4F4))

# Flipped bits that do change something, where the drives don't go: a return to somewhere else, a value handed over
# on the stack, a register a function returns; numbers that read as instructions, a function only an object calls
UNDRIVEN = ((0x06029B78, 5), (0x0603CAF4, 12), (0x06045C22, 12), (0x0603C6FE, 7), (0x0603CB22, 10), (0x0602F7DE, 5),
            (0x06043F0E, 2), (0x06043FA2, 3), (0x06045CFE, 1), (0x06040FD4, 0))


class Name:
    """An address of a build as label+offset."""

    def __init__(self, labels):
        at = sorted((v, k) for k, v in labels.items() if race.BASE <= v < race.END and not k.startswith('.L'))
        self.at, self.names = [v for v, _ in at], [k for _, k in at]

    def __call__(self, a):
        i = bisect.bisect_right(self.at, a) - 1
        return f'{self.names[i]}+{a - self.at[i]:X}' if i >= 0 else f'{a:08X}'


def say(ok, text):
    print(('ok    ' if ok else 'FAIL  ') + text, flush=True)
    return ok


def check_proof(new, labels):
    t = time.time()
    old, _ = race.before()
    itself = race.prove(old, race.before_labels())
    p = race.prove(new, labels)
    missing = itself.a_seen - p.a_seen
    ok = say(not (itself.failures or p.failures or missing),
             f'proof: {len(p.a_seen):,} instructions and {len(p.map):,} bytes of data do the same; '
             f'{sum(a != b for a, b in p.pairs):,} of {len(p.pairs):,} places have moved ({time.time() - t:.0f} s)')
    name = Name(labels)
    for where, why in p.failures[:20]:
        a, _, b = where.partition('/')
        print(f'      before {a}' + (f', now {b} ({name(int(b, 16))})' if b else '') + f': {why}')
    if len(p.failures) > 20:
        print(f'      and {len(p.failures) - 20} more')
    if missing and not p.failures:
        print(f'      {len(missing)} instructions were never compared, the first at {min(missing):08X}')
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
    try:
        ground_split.check(old, new, random.Random(name))
    except AssertionError as e:
        return f'{path} gives another piece: {e}'


def check_data(files):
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
    with multiprocessing.Pool(len(ground_split.FILES)) as pool:
        bad += filter(None, pool.map(check_ground, ground))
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


def moved(p):
    """An address in the before's program -> this one's."""
    pairs = dict(p.map)
    pairs.update((a, min(b)) for a, b in p.pointers.items())
    pairs.update(p.pairs)
    return pairs


def drives(old, new, p, jobs):
    pairs = moved(p)
    rams = drive.rams()
    if not rams:
        return say(False, f'driving: no memory to start from in {drive.RAM}: driving_test.py --states DIR')
    t = time.time()
    setups = [(car, pad, gears) for car in range(11) for pad in range(3) for gears in range(2)]
    todo = [(old, new, pairs, rams[(i + i // len(rams)) % len(rams)], *s, i, TICKS, True) for i, s in enumerate(setups)]
    ran, read, writes, ticks, bad = set(), set(), 0, 0, []
    with multiprocessing.Pool(jobs) as pool:
        for name, n, why, w, places, bytes_ in pool.imap_unordered(drive.scenario, todo):
            ran.update(places)
            read.update(bytes_)
            ticks, writes = ticks + n, writes + w
            if why:
                bad.append(f'{name}: {why}')
    ok = say(not bad, f'driving: {len(todo) - len(bad)} of {len(todo)} drives the same, {ticks:,} ticks, '
                      f'{writes:,} writes ({time.time() - t:.0f} s)')
    for b in bad[:10]:
        print('      ' + b)
    unknown = sorted(read - compared(p))
    ok &= say(not unknown, f'reads: all {len(read):,} bytes of the program they read are in the proof' if not unknown
              else f'reads: the proof never compared {", ".join(f"{a:08X}" for a in unknown[:20])}')
    return ok


def check_rivals(old, new, labels, pairs, jobs):
    """The computer's cars stepped early do as they do in CCE's order."""
    courses = rivals.rams()
    if len(courses) < len(rivals.COURSES):
        return say(False, f'computer\'s cars: no races to start from in {rivals.RAM}: driving_test.py --rivals DIR')
    t = time.time()
    with multiprocessing.Pool(jobs) as pool:
        orders = pool.map_async(rivals.order, [(old, new, labels, pairs, c, s) for s in range(rivals.SEEDS) for c in courses], 1)
        alone = pool.map(rivals.alone, [(new, labels, pairs, c) for c in courses], 1)
        orders = orders.get()
    bad = [f'{n}: {why}' for n, _, _, why in orders if why]
    ok = say(not bad, f'computer\'s cars: early or in CCE\'s order, the same memory in {sum(o[1] for o in orders):,} ticks of '
                      f'{len(courses)} courses, {sum(o[2] for o in orders):,} steps ({time.time() - t:.0f} s)')
    touch = [f'{c}: {why}' for c, _, why in alone if why]
    ok &= say(not touch, f'computer\'s cars: none of {sum(a[1] for a in alone):,} steps touches another computer\'s car')
    count, wrong = rivals.refusals(new, labels, pairs)
    ok &= say(not wrong, f'computer\'s cars: stepped early only when they may be, in {count} cases')
    for b in (bad + touch + wrong)[:10]:
        print('      ' + b)
    return ok


# Mistakes in ai_early.s: (what, a label before it, the instruction, the wrong one)
RIVAL_SLIPS = (('the cars left not noted', 'ai_early_frame_end', '10d2', '0009'),
               ('every second car the master\'s', 'ai_early_cars', 'c803', 'c801'),
               ('ai_early_start_slave an instruction late', 'ai_early_start_slave', 'c7', '0009'),
               ('the autopilot not asked about', '.L_ai_early_autopilot', None, None),
               ('the second player\'s race let in', 'ai_early_may', '4001', '4009'))


def check_rival_breaks(old, new, labels, pairs, jobs):
    """Mistakes in ai_early.s are caught, and a piece of ground wound the other way."""
    ok = True
    for what, label, right, wrong in RIVAL_SLIPS:
        broken, at = bytearray(new), labels[label] - race.BASE
        if right:
            at = next(k for k in range(at, at + 0x100, 2) if new[k:k + 2].hex().startswith(right))
            broken[at:at + 2] = bytes.fromhex(wrong)
        else:                   # its flag is another's
            broken[at:at + 4] = new[labels['.L_ai_early_paused'] - race.BASE:][:4]
        broken = bytes(broken)
        with multiprocessing.Pool(jobs) as pool:
            whys = [o[3] for o in pool.map(rivals.order, [(old, broken, labels, pairs, c, 0) for c in rivals.COURSES], 1)]
        caught = any(whys) or rivals.refusals(broken, labels, pairs, new)[1]
        ok &= say(bool(caught), f'break: computer\'s cars with {what} are ' + ('caught' if caught else 'UNNOTICED'))
    name = ground_split.FILES[0]
    data = bytearray(open(os.path.join(ground_split.UNCUT, name), 'rb').read())
    lists = {p for p, _ in ground_split.squares(data)}
    n = next(i for p in sorted(lists) for i in struct.unpack_from('>%dH' % struct.unpack_from('>H', data, p)[0], data, p + 2)
             if ground_split.edges(data, i)[0])
    at = ground_split.PIECES + ground_split.PIECE * n
    data[at + 4:at + 20] = data[at + 12:at + 20] + data[at + 4:at + 12]     # two corners change places
    try:
        ground_split.split(name, bytes(data))
        caught = False
    except SystemExit:
        caught = True
    return ok & say(caught, 'break: a piece of ground wound the other way is ' + ('caught' if caught else 'UNNOTICED'))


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


def check_breaks(count, jobs, new, labels):
    t = time.time()
    ok = check_on_purpose(new, labels)
    with multiprocessing.Pool(jobs) as pool:
        for slip, why in pool.imap(try_cleanup, [None, *cleanup.SLIPS]):
            if slip is None:
                ok &= say(not why, 'break: two caves cleaned up for real pass')
            else:
                ok &= say(bool(why), f'break: the same with {slip} is caught' if why else
                          f'break: the same with {slip} went UNNOTICED')
    lines = race.patch_lines()
    old, _ = race.before()
    p = race.prove(old, race.before_labels())
    words = sorted({a & ~1 for s, e, _, _ in lines for a in range(s, e)} & p.a_seen)
    rng = random.Random(count)
    todo = [(rng.choice(words), rng.randrange(16)) for _ in range(count)]
    same, through = [], []
    with multiprocessing.Pool(jobs, breaks.start) as pool:
        for part in pool.imap_unordered(breaks.flips, [todo[i:i + 10] for i in range(0, count, 10)]):
            same += [(a, b) for a, b, why in part if why is None]
        for part in pool.imap_unordered(breaks.flips, [[x] for x in UNDRIVEN]):
            through += [f'{a:08X} bit {b}' for a, b, why in part if why is None]
    ok &= say(not through, f'break: {len(UNDRIVEN)} flipped bits the drives can\'t notice are caught' if not through
              else f'break: UNNOTICED: {", ".join(through)}')
    # A bit that makes no difference (in a filler instruction, say) can't be caught by anyone: the drives, which
    # know nothing of the proof, have to find it harmless too.
    unlike = []
    if same:
        with multiprocessing.Pool(jobs) as pool:
            unlike = [f'{a:08X} bit {b}: {why}' for a, b, why in pool.imap_unordered(harmless, same) if why]
    ok &= say(not unlike, f'break: of {count} flipped bits in the changes\' code {count - len(same)} are caught; the '
                          f'other {len(same)} change nothing, and drive the same ({time.time() - t:.0f} s)')
    for u in unlike:
        print('      the proof missed ' + u)
    return ok


def harmless(flip):
    """What the drives say about a flipped bit: (address, bit, what differs or None)."""
    old, _ = race.before()
    a, bit = flip
    new = bytearray(old)
    new[a - race.BASE + (bit < 8)] ^= 1 << bit % 8
    where = {x: x for x in range(race.BASE, race.END)}
    rams = drive.rams()
    for i, (car, pad, gears) in enumerate(((0, 0, 0), (4, 2, 1), (8, 1, 0))):
        why = drive.scenario((old, bytes(new), where, rams[(a // 2 + i) % len(rams)], car, pad, gears, i, 40, False))[2]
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
    ap.add_argument('--jobs', type=int, default=max(1, (os.cpu_count() or 2) * 3 // 4))
    a = ap.parse_args()
    bot = os.path.join(ROOT, 'build', 'bot')
    if not drive.rams() and not a.states and os.path.isdir(os.path.join(bot, drive.COURSES['desert'])):
        drive.keep(bot)
    if a.states:
        drive.keep(a.states)
        print(f'{len(drive.rams())} in {drive.RAM}')
        return
    if a.rivals:
        rivals.keep(a.rivals)
        print(f'{len(rivals.rams())} in {rivals.RAM}')
        return
    new = open(a.race, 'rb').read()
    print(f'{a.race}: {len(new):,} bytes, SHA-1 {hashlib.sha1(new).hexdigest()}')
    # the same with the main program where it was for the before
    linked = main_before.relink(a.race, os.path.join(ROOT, 'build', 'proof', 'race.bin'))
    new = open(linked, 'rb').read()
    labels = race.race_syms.elf_labels(os.path.splitext(linked)[0] + '.elf')
    old, _ = race.before()
    held, whys, bad = on_purpose.take_back(new, labels)
    fits = say(not bad, f'on purpose: {len(whys)} places are not the before\'s, by tools/proof/on_purpose.py; the proof '
                        f'takes them back first' if not bad else 'on purpose: ' + '; '.join(bad))
    for why in whys:
        print('      ' + why)
    p, ok = check_proof(held, labels)
    ok &= fits
    ok &= check_data(a.files)
    ok &= check_main(a.race)
    if p.failures:
        ok = say(False, 'patches and driving: not checked, the proof says where to look')
    else:
        ok &= check_patches(p)
        ok &= drives(old, new, p, a.jobs)
        ok &= check_rivals(old, new, labels, moved(p), a.jobs)
    if a.breaks is not None:
        ok &= check_breaks(a.breaks, a.jobs, new, labels)
        if not p.failures and len(rivals.rams()) == len(rivals.COURSES):
            ok &= check_rival_breaks(old, new, labels, moved(p), a.jobs)
    print('PASS: the driving is the before\'s' if ok else 'FAIL')
    sys.exit(not ok)


if __name__ == '__main__':
    main()
