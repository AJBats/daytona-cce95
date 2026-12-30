"""Play the same thing on two discs in Mednafen and compare the races tick for tick: for a race
program whose functions have moved (make disc RACE=), which must play like the one it was made from.

usage: race_compare.py <disc A> <A's race .elf> <disc B> <B's race .elf> <out dir> [scene ...]
  A disc is its .cue. The .elf files (saturn-daytona-cce-re's tools/build_race.py) say where each
  thing in A's race program is in B's, so a pointer that followed its target counts as the same.
  Both discs need this checkout's main program and menu (build/main, build/menu): their labels say where the tool looks.
  Scenes (default: all):
    arcade   Three Seven in Arcade, a whole race won from 40th on recorded buttons
             (build/ml/t7_arcade/pass1), to the goal
    courses  the start of an Arcade race on each of the other four courses, each from boot, driven
             on A by tools/race_ml.py's driver, the same buttons played on B
    attract  the attract from boot, DUSA's demos then CCE's (002FC3AB set to 1), to their titles
    two      a two-player race on Three Seven, both cars on the gas
    course1 ... course4, attract_dusa, attract_cce   a part of those on its own, from boot
  Compared each tick, by its number: both players' car records, the 32 other cars', the race's state and
  place, the camera. A tick only one disc has is a difference. A line a scene, and what differs first.
  As a tick begins the slave CPU can still be updating the other cars, sooner done on one disc than the
  other. So a race is read one frame into each tick, and the attract, where a tick can be shorter than
  that, with the master CPU stopped at STOP, where the game has just waited for the slave: each time it
  gets there, matched by how many times it has in the demo, the tick's number compared too: it must go
  up by one a stop, but for the jump to the title. The line counts the reads where the slave was still
  busy (SLAVE_JOB), or the race's tick was over already; they are compared like the rest, and in the
  attract one is a failure.
  DUSA's demos wait for the CD: attract_wait (src/race/attract/attract_fade.s) holds the screen dark, and
  src/attract.c the cars still, until the drive plays the song, while the demo's ticks go on. So the tick
  the cars start at hangs on when the drive was asked, to a frame or less, and a disc can start sooner or
  later with nothing else changed. A demo that starts at another tick on B than on A is run again on the
  disc that was sooner, with the demo before it ended a few frames later or sooner (SHIFTS), until the
  starts are the same, and that run is compared, every field. If they never are, it's a difference.
  Not explained: at one of the six timings tried of DUSA's demo 2 (2026-12-22) the disc made from
  src/race without caves started at tick 26 where the one before it started at 28; at the other five
  both started at 28.
  Screenshots from both go to <out dir>/<scene>_<tick or stop>.png, A above B, and the records to
  <out dir>/<scene>.npz. Scenes run at the same time need an <out dir> and a BOT_HOME each.
"""
import bisect
import os
import re
import struct
import sys
import time

import numpy as np
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
os.environ.setdefault('BOT_HOME', os.path.join(ROOT, 'build', 'race_compare_home'))    # saves of its own
os.environ.setdefault('BOT_MDFN_ARGS', '-nothrottle 1')
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import bot_med  # noqa: E402
import emulators  # noqa: E402
import main_syms  # noqa: E402
import race_ml  # noqa: E402
from bot_med import Mednafen  # noqa: E402
from fastmed import Link  # noqa: E402
from race_syms import elf_labels  # noqa: E402

MOVABLE, END = 0x06029810, 0x06051608
CAR, CAR_SIZE = 0x0605224C, 0x200           # player 1's; player 2's is right after
DRONES, DRONES_SIZE = 0x060FC000, 0x200 * 32
RACE_STATE, PLACE = 0x06054926, 0x06051F54
PROGRAM, ATTRACT, ATTRACT_TICK = race_ml.PROGRAM, main_syms.at('is_attract'), 0x060520D6
CAMERA = 0x06052094
DEMO_COURSE = 0x06054920
CCE_ATTRACT = 0x002FC3AB
MUSIC = main_syms.at('cd_track')         # the CD track asked for: 32 in DUSA's attract, 18 in CCE's
DEMO_TICK, CCE_DEMO_TICK = 0x060285AC, 0x06031DFA   # the demo's tick (a literal in the race program): CCE's own
READS = [('player 1', CAR, CAR_SIZE), ('player 2', CAR + CAR_SIZE, CAR_SIZE), ('other cars', DRONES, DRONES_SIZE),
         ('race state', RACE_STATE, 4), ('place', PLACE, 4), ('camera', CAMERA, 0x20)]
SLAVE_JOB = 0x06005100                      # the slave CPU's job, 0 once it's done: what 0600751C waits for
STOP = 0x06028176                           # in race_frame, once a tick: back from ai_split_tick_start
VBLANK = main_syms.at('vblank_in')
TITLE_TICK = 1407                           # a demo's tick jumps to it when its time is up (src/attract.c)
DEMO_CLOCK = '.L_pool_attract_vbl_count'    # frames since the demo's cut, which end it (attract_fade.s)
SHIFTS = 1, -3, -7                          # frames later the demo before ends, to move a demo's start
SHOT_EVERY = 600


class Moves:
    """Where A's race program's addresses are in B's."""

    def __init__(self, a, b):
        a, b = self.labels = elf_labels(a), elf_labels(b)
        pairs = sorted({(a[n], b[n]) for n in a if n in b and MOVABLE <= a[n] < END})
        self.old, self.new = [p[0] for p in pairs], [p[1] for p in pairs]
        self.count = sum(x != y for x, y in pairs), len(pairs)

    def follow(self, words):
        """The words with every pointer into A's program turned into B's."""
        out = words.copy()
        for i in np.flatnonzero((words >= MOVABLE) & (words < END)):
            v = int(words.flat[i])
            k = bisect.bisect_right(self.old, v) - 1
            out.flat[i] = self.new[k] + v - self.old[k]
        return out


def rows(record):
    return np.array([np.frombuffer(b''.join(r), '>u4').astype(np.uint32) for r in record])


def where(word):
    at = 4 * word
    for name, start, size in READS:
        if at < size:
            unit = f' {at // 0x200}' if name == 'other cars' else ''
            return f'{name}{unit} +{at % 0x200:X}'
        at -= size


def beside(moves, x, y, t, w):
    """Whether B's word is what A has there a tick before or after."""
    return [name for k, name in ((t - 1, 'before'), (t + 1, 'after'))
            if 0 <= k < len(x) and y[t, w] in (x[k, w], moves.follow(x[k, w:w + 1])[0])]


def compare(scene, moves, a, b, frames=None, out=None, unsettled=None, unit='tick'):
    """a, b: the reads of each tick (or stop), by its number; unsettled: how many of each were read too soon or too late."""
    ticks, alone = sorted(set(a) & set(b)), sorted(set(a) ^ set(b))
    if not ticks:
        print(f'{scene}: nothing recorded on both (A {len(a)} {unit}s, B {len(b)})', flush=True)
        return False
    x, y = rows([a[t] for t in ticks]), rows([b[t] for t in ticks])
    raw = int((x != y).any(axis=1).sum())
    if out:
        np.savez_compressed(os.path.join(out, scene.replace(' ', '_') + '.npz'), a=x, b=y, ticks=ticks)
    diff = np.zeros(x.shape, bool)
    for i in np.flatnonzero((x != y).any(axis=1)):
        diff[i] = (x[i] != y[i]) & (moves.follow(x[i]) != y[i])
    bad = np.flatnonzero(diff.any(axis=1))
    print(f'{scene}: {len(ticks)} {unit}s compared (A ran {len(a)}, B {len(b)}); {len(bad) + len(alone)} differ'
          + (f', {len(alone)} of them on one disc only' if alone else '')
          + (f'; {raw - len(bad)} differ only in pointers that moved' if raw > len(bad) else '')
          + (f'; frames A {frames[0]}, B {frames[1]}' if frames else '')
          + (f'; slave CPU busy{"" if unit == "stop" else " or tick over"} when read: A {unsettled[0]}, B {unsettled[1]}' if unsettled else ''),
          flush=True)
    if alone:
        print('  on one disc only: ' + ', '.join(f'{t} ({"A" if t in a else "B"})' for t in alone[:20])
              + (' ...' if len(alone) > 20 else ''))
    if len(bad):
        t = bad[0]
        words = np.flatnonzero(diff[t])
        for w in words[:40]:
            near = beside(moves, x, y, t, w)
            print(f'  {unit} {ticks[t]}: {where(int(w))}: A {x[t][w]:08X}, B {y[t][w]:08X}'
                  + (f" (A's a {unit} {' and '.join(near)})" if near else f" (not A's a {unit} before or after)"))
        if len(words) > 40:
            print(f'  and {len(words) - 40} more words in that {unit}')
        runs = np.split(bad, np.flatnonzero(np.diff(bad) > 1) + 1)
        near = sum(bool(beside(moves, x, y, i, w)) for i, w in np.argwhere(diff))
        print(f'  differing {unit}s: {", ".join(str(ticks[i]) for i in bad[:40])}{" ..." if len(bad) > 40 else ""}; at most '
              f'{max(map(len, runs))} in a row; {near} of the {int(diff.sum())} differing words are A\'s of the {unit} '
              f'before or after')
        cols = {}
        for w in np.flatnonzero(diff.any(axis=0)):
            cols.setdefault(where(int(w)).split(' +')[0], []).append(int(diff[:, w].sum()))
        for name, k in cols.items():
            print(f'  {name}: {len(k)} words ever differ, for up to {max(k)} {unit}s')
    return not alone and not len(bad)


def sheet(out, name):
    """<name>_A.png above <name>_B.png as one picture."""
    parts = [os.path.join(out, f'{name}_{d}.png') for d in 'AB']
    if all(map(os.path.exists, parts)):
        ims = [Image.open(p).convert('RGB') for p in parts]
        s = Image.new('RGB', (max(i.width for i in ims), sum(i.height for i in ims) + 4), (255, 0, 255))
        s.paste(ims[0], (0, 0))
        s.paste(ims[1], (0, ims[0].height + 4))
        s.save(os.path.join(out, f'{name}.png'))
        for i, p in zip(ims, parts):
            i.close()
            os.remove(p)


def tick(link, buttons, counter=race_ml.TICK):
    """One frame into the counter's next tick: the frames it took, the counter, READS, and whether the
    slave CPU was done and the tick still on."""
    frames, data = link.tick(int(buttons), counter, 2, 60, [(counter, 2)])
    link.frames(1, int(buttons))
    settled = link.u32(SLAVE_JOB) == 0 and link.read(counter, 2) == data[0]
    return frames + 1, struct.unpack('>H', data[0])[0], [link.read(a, n) for _, a, n in READS], settled


def play(link, buttons, out, scene, disc):
    """The buttons, one a tick, from a race's first tick of racing."""
    first = link.u16(race_ml.TICK)
    record, frames, unsettled = {}, 0, 0
    for i, b in enumerate(buttons):
        f, t, data, settled = tick(link, b)
        frames += f
        unsettled += not settled
        record[(t - first) & 0xFFFF] = data
        if i % SHOT_EVERY == SHOT_EVERY // 2:
            link.shot(os.path.join(out, f'{scene}_{i:05d}_{disc}.png'))
    return record, frames, unsettled


def drive(link, course, n):
    """n ticks of race_ml's driver on the course: the buttons it pressed."""
    line = race_ml.Line(os.path.join(ROOT, 'build', 'bot', 'lines', race_ml.COURSES[course] + '.csv'))
    drv = race_ml.Driver(line, race_ml.Plan(line.total), 'at')
    laps_at = link.u32(race_ml.PLAYER_REC) + 8
    reads = [(CAR, 0x200), (RACE_STATE, 1), (laps_at, 2), (PLACE, 1)]
    car = race_ml.Worker._car([link.read(a, k) for a, k in reads])
    pressed = []
    for _ in range(n):
        b = drv.act(car)
        _, data = link.tick(b, race_ml.TICK, race_ml.TICK_WIDTH, 60, reads)
        car = race_ml.Worker._car(data)
        drv.observe(car, b)
        pressed.append(b)
    return pressed


def race(discs, moves, out, scene, course, buttons=None):
    """An Arcade race on the course, from boot, on the buttons, or on the driver's on A for 1500 ticks."""
    with emulators.together(2, 'race_compare'):
        links = [Link(cue, os.path.join(out, f'med_{d}')) for d, cue in zip('AB', discs)]

    def both(fn):
        return race_ml.parallel(lambda i: fn(links[i], 'AB'[i]), [0, 1])

    try:
        both(lambda k, d: race_ml.to_race(k, course, 'at', 'arcade', True))
        at = [k.u8(race_ml.COURSE) for k in links]
        print(f'{scene}: the course is {at[0]} on A and {at[1]} on B', flush=True)
        assert at == [course, course], f'not course {course}'
        if buttons is None:
            links[0].save(0)
            buttons = drive(links[0], course, 1500)
            links[0].load(0)
        (a, fa, ua), (b, fb, ub) = both(lambda k, d: play(k, buttons, out, scene, d))
        good = compare(scene, moves, a, b, (fa, fb), out, (ua, ub))
        print('  at the end: ' + ', '.join(f'{d} race state {k.u8(RACE_STATE)} place {k.u8(PLACE)}'
                                           for k, d in zip(links, 'AB')), flush=True)
    finally:
        for k in links:
            k.quit()
        for n in sorted(os.listdir(out)):
            if n.endswith('_A.png'):
                sheet(out, n[:-6])
    return good


class Stops:
    """A Mednafen that runs from one arrival at STOP to the next, once a demo has begun."""
    LOW, LOW_END = PLACE, RACE_STATE + 4        # one read for all of READS but the other cars
    PARTS = [(LOW, LOW_END - LOW), (DRONES, DRONES_SIZE), (SLAVE_JOB, 4), (PROGRAM, 1), (ATTRACT, MUSIC + 1 - ATTRACT),
             (CCE_ATTRACT, 1)]

    def __init__(self, cue, out, d, demo_tick):
        bot_med.HOME = os.path.join(os.path.abspath(out), f'home_attract_{d}_{os.getpid()}')
        self.m = Mednafen(cue, os.path.join(out, f'med3_{d}'))
        self.parts = self.PARTS + [(demo_tick, 4)]

    def to_demo(self, cce):
        """The first demo's first stop, in one run from power-on: frame by frame, the boot never gets there."""
        if cce:                                 # the boot clears it, more than once: written at every VBlank
            self.m.send(f'poke_breakpoint {VBLANK:08X} 1 {CCE_ATTRACT:08X}:01:8', 'ok poke_breakpoint')
        self.m.send(f'breakpoint {STOP:08X}', 'ok breakpoint')
        self.run()
        while self.m.read(PROGRAM, 1)[0] != 2 or self.m.read(ATTRACT, 1)[0] != 1:
            self.run()                          # another program's code there
        if cce:
            self.m.send('poke_breakpoint_clear', 'ok poke_breakpoint_clear')

    def quit(self):
        self.m.send('breakpoint_clear', 'ok breakpoint_clear')      # it can't quit while stopped
        self.m.frames(1)
        self.m.quit()

    def reply(self, number=None):
        """The emulator's last answer and its number; with one given, waits for that. Read while it's being written,
        an answer is cut short, or the last one's start with this one's end: only one that has a single number, at its
        end, and reads the same twice counts."""
        deadline, path = time.time() + 900, os.path.join(self.m.ipc, 'mednafen_ack.txt')
        while time.time() < deadline:
            try:
                text, again = open(path).read(), open(path).read()
            except OSError:
                text = again = ''
            whole = re.search(r' cycle=\d+ seq=(\d+)\n$', text)
            if whole and text == again and text.count(' seq=') == 1 and (number is None or int(whole[1]) >= number):
                assert number in (None, int(whole[1])), f'answer {whole[1]}, not {number}: {text[:200]}'
                return text, int(whole[1])
            time.sleep(0.002)
        sys.exit('Mednafen: timed out')

    def run(self, before=()):
        """To STOP, once a tick. The breakpoint fires there twice: with the call before it still to be made (the
        delay slot), then on its return, the program counter 2 on. An interrupt can make either fire again.
        before: commands to do first, each with one answer; the break's is the next after theirs."""
        called = False
        while True:
            number = self.reply()[1] + len(before) + 1
            self.m.send('\n'.join([*before, 'run']), '')
            said = self.reply(number)[0]
            pc, pr = [int(said.split(k)[1].split()[0], 16) for k in ('break pc=', ' PR=')]
            self.frame = int(said.split('frame=')[1].split()[0])
            before = ()
            if pc == STOP and pr != STOP:
                called = True
            elif called and pc == STOP + 2 and pr == STOP:
                return

    def stop(self, shot=None):
        """What is there at this stop, and on to the next. shot: a picture of it."""
        paths = [os.path.join(self.m.ipc, f'part{n}.bin') for n in range(len(self.parts))]
        frame, taken = self.frame, os.path.join(self.m.ipc, 'shot.png')     # it won't write over a picture
        self.run([f'dump_mem_bin {a:08X} {n:X} {p}' for (a, n), p in zip(self.parts, paths)]
                 + ([f'screenshot {os.path.abspath(taken)}'] if shot else []))
        if shot:
            os.replace(taken, shot)
        low, cars, job, program, state, cce, tick = [open(p, 'rb').read() for p in paths]
        data = [cars if a == DRONES else low[a - self.LOW:a - self.LOW + n] for _, a, n in READS]
        at = ATTRACT_TICK - self.LOW
        return {'demo': state[0], 'program': program[0], 'counter': struct.unpack('>H', low[at:at + 2])[0], 'data': data,
                'busy': job != bytes(4), 'course': low[DEMO_COURSE - self.LOW], 'frame': frame,
                'kind': (cce[0], state[MUSIC - ATTRACT], struct.unpack('>I', tick)[0])}


def start(stops):
    """The tick the player's car starts at: the first it moves after standing for 5 or more."""
    at = [s['data'][0][:12] for s in stops]
    return next((stops[i]['counter'] for i in range(6, len(at)) if at[i] != at[i - 1] and len(set(at[i - 6:i])) == 1), None)


def shifted(k, clock, before, first, n, want, shot):
    """Demo n again, from late in the one before, which ends each of SHIFTS later in turn until demo n starts at tick
    want: its stops, or None. k: a Stops just made; before: the demo before's stops; first: the frame n began."""
    base = next(s['frame'] for s in before if s['counter'] >= 1250)
    state = os.path.join(k.m.ipc, 'before.state')
    k.m.send(f'run_to_frame {base}', 'done run_to_frame')
    k.m.send(f'save_state {state}', 'ok save_state')
    for shift in SHIFTS:
        k.m.send(f'load_state {state}', 'ok load_state')         # frames count from 0 again
        now = struct.unpack('>I', k.m.read(clock, 4))[0]
        k.m.poke(clock, struct.pack('>I', now - shift))
        k.m.send(f'run_to_frame {first - base - 100}', 'done run_to_frame')
        k.m.send(f'breakpoint {STOP:08X}', 'ok breakpoint')
        k.run()
        found, at = [], None
        while True:
            s = k.stop(shot(len(found)) if at == want and len(found) % 200 == 100 else None)
            if s['program'] != 2 or s['demo'] != n + 1:
                if found:
                    break
                continue
            found.append(s)
            if at is None:
                at = start(found)
                if at not in (None, want):
                    break
        print(f'  the demo before ended {shift:+d} frames later: starts at tick {at}', flush=True)
        if at == want:
            return found
        k.m.send('breakpoint_clear', 'ok breakpoint_clear')
        k.m.frames(1)
    return None


def attract(discs, moves, out, cce, demos):
    scene = 'attract_cce' if cce else 'attract_dusa'
    here = [lambda a: a, lambda a: int(moves.follow(np.array([a], np.uint32))[0])]
    with emulators.together(2, 'race_compare'):
        meds = [Stops(cue, out, d, here[i](DEMO_TICK)) for i, (d, cue) in enumerate(zip('AB', discs))]

    def run(i):
        k, d = meds[i], 'AB'[i]
        k.to_demo(cce)
        found, between = [[] for _ in range(demos)], [[] for _ in range(demos)]
        demo = 1
        while demo <= demos:
            n = len(found[demo - 1])            # a picture taken at a demo's end can be the next one's first stop
            s = k.stop(os.path.join(out, f'{scene}{demo - 1}_{n:05d}_{d}.png') if n % 200 == 100 else None)
            if s['program'] != 2:               # the demo is over, the next one not loaded
                between[demo - 1].append((s['program'], s['counter']))
                continue
            if s['demo'] != demo:
                assert s['demo'] in (demo + 1, 1) and found[demo - 1], f'{d}: demo {s["demo"]} after {demo}'
                demo += 1
                if demo > demos or s['demo'] != demo:
                    break
            found[demo - 1].append(s)
            if len(found[demo - 1]) % 500 == 0:
                print(f'    {d}: demo {demo - 1}, stop {len(found[demo - 1])}', file=sys.stderr, flush=True)
        return found, between

    good = True
    try:
        try:
            (a, ea), (b, eb) = race_ml.parallel(run, [0, 1])
        finally:
            for k in meds:
                k.quit()
        for n in range(0 if cce else demos):
            sa, sb = start(a[n]), start(b[n])
            print(f'{scene} demo {n}: the player\'s car starts at tick {sa} on A, {sb} on B', flush=True)
            if sa == sb:
                continue
            print("  another start: the wait for the CD drive (attract_wait, src/race/attract/attract_fade.s)", flush=True)
            if n == 0 or None in (sa, sb):
                good = False
                continue
            i = int(sb < sa)                    # the sooner one again
            d, of = 'AB'[i], (a, b)[i]
            k = Stops(discs[i], out, d + '_again', here[i](DEMO_TICK))
            try:
                stops = shifted(k, moves.labels[i][DEMO_CLOCK], of[n - 1], of[n][0]['frame'], n, max(sa, sb),
                                lambda m: os.path.join(out, f'{scene}{n}_{m:05d}_{d}.png'))
            finally:
                k.quit()
            if stops:
                of[n] = stops
                print(f'  compared: {d} from that run, frames from its own state', flush=True)
            else:
                good = False
    finally:
        for n in sorted(os.listdir(out)):
            if n.endswith('_A.png'):
                sheet(out, n[:-6])
    for n, (sa, sb) in enumerate(zip(a, b)):
        name = f'{scene} demo {n}'
        good &= compare(name, moves, dict(enumerate(s['data'] for s in sa)), dict(enumerate(s['data'] for s in sb)),
                        out=out, unsettled=[sum(s['busy'] for s in x) for x in (sa, sb)], unit='stop') and len(sa) > 1000
        ca, cb = [[s['counter'] for s in x] for x in (sa, sb)]
        off = [i for i, (x, y) in enumerate(zip(ca, cb)) if x != y]
        print(f'  the tick\'s number differs at {len(off)} stops' + (f', first at {off[0]}: A {ca[off[0]]}, B {cb[off[0]]}' if off else '')
              + f'; frames {sa[0]["frame"]} to {sa[-1]["frame"]} and {sb[0]["frame"]} to {sb[-1]["frame"]}', flush=True)
        good &= not any(s['busy'] for s in sa + sb)
        for d, c in zip('AB', (ca, cb)):
            wrong = [i + 1 for i, (x, y) in enumerate(zip(c, c[1:])) if i and y not in (x + 1, TITLE_TICK)]
            good &= not wrong
            if wrong:
                print(f'  {d}: the tick did not go on by one at stops {wrong[:20]}')
            jumps = [f'{x} to {y} at stop {i + 1}' for i, (x, y) in enumerate(zip(c, c[1:])) if y != x + 1]
            print(f'  {d}: ticks {c[0]} to {c[-1]}; not one more than the last {len(jumps)} times'
                  + (': ' + ', '.join(jumps[:8]) + (' ...' if len(jumps) > 8 else '') if jumps else ''), flush=True)
        kinds = [sorted({(s['kind'][0], s['kind'][1], "CCE's tick" if s['kind'][2] == h(CCE_DEMO_TICK) else "DUSA's tick")
                         for s in x}) for x, h in zip((sa, sb), here)]
        courses = [sorted({s['course'] for s in x}) for x in (sa, sb)]
        print(f'  course {courses[0]} and {courses[1]}; choice, CD track and tick {kinds[0]} and {kinds[1]}', flush=True)
        print(f'  stops between it and the next, (program, tick): A {ea[n]}, B {eb[n]}', flush=True)
        good &= ea[n] == eb[n]
        good &= not off and courses[0] == courses[1] and kinds[0] == kinds[1] == [
            (1, 18, "CCE's tick") if cce else (0, 32, "DUSA's tick")]
    return good


def two(discs, moves, out, frames=1500):
    """Two players, frame by frame: the fast link has one pad, and so has Mednafen's `input`, so both
    pads' buttons are played back from a script (input_playback)."""
    meds = []
    with emulators.together(2, 'race_compare'):
        for d, cue in zip('AB', discs):     # a home each: B mustn't boot with A's saves
            bot_med.HOME = os.path.join(os.path.abspath(out), f'home2_{d}_{os.getpid()}')
            meds.append(Mednafen(cue, os.path.join(out, f'med2_{d}')))

    def run(i):
        m, d = meds[i], 'AB'[i]

        def pads(events):
            path = os.path.join(m.ipc, 'pads.txt')
            with open(path, 'w', newline='\n') as f:
                f.write(''.join(f'frame={n} {what}\n' for n, what in events))
            m.send(f'input_playback {path}', f'ok input_playback {len(events)} events')

        def press(key):                     # player 1, then player 2
            pads([(1, f'PRESS {key}'), (7, f'RELEASE {key}'), (11, f'PRESS P2_{key}'), (17, f'RELEASE P2_{key}')])
            m.frames(80)

        m.frames(3000)
        while m.read(PROGRAM, 1)[0] == 2 or m.read(race_ml.TITLE_STATE, 1)[0] != 7:
            m.hold('START', 6, 60)
        m.frames(120)
        while m.read(race_ml.MENU_CURSOR, 1)[0] != 12:      # 2 PLAYER BATTLE
            m.hold('DOWN', 6, 40)
        for _ in range(60):
            if m.read(PROGRAM, 1)[0] == 4:
                break
            press('C')
        m.shot('menu')
        assert m.read(PROGRAM, 1)[0] == 4, 'no two-player race'
        pads([(1, 'PRESS B'), (1, 'PRESS P2_B'), (1000000, 'RELEASE B'), (1000000, 'RELEASE P2_B')])
        while m.read(RACE_STATE, 1)[0] != 1:
            m.frames(1)
        print(f'  {d}: the race mode byte 002FC233 is {m.read(0x002FC233, 1)[0]} (2 is two players)', flush=True)
        seen, last, unsettled = {}, 0, 0
        first = struct.unpack('>H', m.read(race_ml.TICK, 2))[0]
        for f in range(frames):
            m.frames(1)
            t = (struct.unpack('>H', m.read(race_ml.TICK, 2))[0] - first) & 0xFFFF
            if t == last and t not in seen:     # a frame into it
                seen[t] = [m.read(a, n) for _, a, n in READS]
                unsettled += m.read(SLAVE_JOB, 4) != bytes(4)
            unsettled += t != last and last not in seen     # over within a frame: never read
            last = t
            if f % 300 == 150:
                m.shot(f'two_{f:05d}')
                os.replace(os.path.join(m.out, f'two_{f:05d}.png'), os.path.join(out, f'two_{f:05d}_{d}.png'))
        return seen, unsettled

    try:
        (a, ua), (b, ub) = race_ml.parallel(run, [0, 1])
    finally:
        for m in meds:
            m.quit()
    for n in sorted(os.listdir(out)):
        if n.endswith('_A.png'):
            sheet(out, n[:-6])
    print(f'  ticks to {max(a)} and {max(b)}', flush=True)
    return compare('two players', moves, a, b, (frames, frames), out, (ua, ub))


def main():
    if len(sys.argv) < 6:
        sys.exit(__doc__)
    cue_a, elf_a, cue_b, elf_b, out = sys.argv[1:6]
    scenes = sys.argv[6:] or ['arcade', 'courses', 'attract', 'two']
    os.makedirs(out, exist_ok=True)
    moves = Moves(elf_a, elf_b)
    print(f'{moves.count[0]} of the race program\'s {moves.count[1]} movable labels are elsewhere in B', flush=True)
    discs, good = (cue_a, cue_b), True
    courses = [c for c in range(1, 5) if 'courses' in scenes or f'course{c}' in scenes]
    if 'arcade' in scenes:
        buttons = np.load(os.path.join(ROOT, 'build', 'ml', 't7_arcade', 'pass1', 'buttons.npy'))
        good &= race(discs, moves, out, 'arcade', 0, buttons)
    for c in courses:
        good &= race(discs, moves, out, f'course{c}_{race_ml.COURSES[c]}', c)
    if 'attract' in scenes or 'attract_dusa' in scenes:
        good &= attract(discs, moves, out, False, 3)
    if 'attract' in scenes or 'attract_cce' in scenes:
        good &= attract(discs, moves, out, True, 5)
    if 'two' in scenes:
        good &= two(discs, moves, out)
    print('the same on both discs' if good else 'NOT the same on both discs')
    sys.exit(not good)


if __name__ == '__main__':
    import onprime
    onprime.run(main, places=2, disk=1500, results=300, extra=['build/ml/t7_arcade/pass1/buttons.npy'])
