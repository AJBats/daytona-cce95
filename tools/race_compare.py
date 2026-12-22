"""Play the same thing on two discs in Mednafen and compare the races tick for tick: for a race
program whose functions have moved (make disc RACE=), which must play like the one it was made from.

usage: race_compare.py <disc A> <A's race .elf> <disc B> <B's race .elf> <out dir> [scene ...]
  A disc is its .cue. The .elf files (saturn-daytona-cce-re's tools/build_race.py) say where each
  thing in A's race program is in B's, so a pointer that followed its target counts as the same.
  Scenes (default: all):
    arcade   Three Seven in Arcade, a whole race won from 40th on recorded buttons
             (build/ml/t7_arcade/pass1), then the goal, the records and the menus into the next
    courses  after it, the start of Arcade races on the other four courses, driven on A by
             tools/race_ml.py's driver, the same buttons played on B
    attract  the attract from boot, DUSA's demos then CCE's (002FC3AB set to 1), to their titles
    two      a two-player race on Three Seven, both cars on the gas
    course1 ... course4, attract_dusa, attract_cce   a part of those on its own, from boot
  Compared each tick: both players' car records, the 32 other cars', the race's state and place. A line a scene, and
  what differs first. Screenshots from both go to <out dir>/<scene>_<tick>.png, A above B, and
  the records to <out dir>/<scene>.npz. Scenes run at the same time need an <out dir> and a
  BOT_HOME each.
  LATE=1 reads the races' records a frame after each tick begins instead of as it begins, when the
  slave CPU can still be updating the other cars: a difference only one of the two shows is in when
  the records were read, not in the race.
"""
import bisect
import os
import struct
import sys

import numpy as np
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
os.environ.setdefault('BOT_HOME', os.path.join(ROOT, 'build', 'race_compare_home'))    # saves of its own
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import bot_med  # noqa: E402
import race_ml  # noqa: E402
from bot_med import Mednafen  # noqa: E402
from fastmed import Link  # noqa: E402
from race_syms import elf_labels  # noqa: E402

MOVABLE, END = 0x06029810, 0x06051608
CAR, CAR_SIZE = 0x0605224C, 0x200           # player 1's; player 2's is right after
DRONES, DRONES_SIZE = 0x060FC000, 0x200 * 32
RACE_STATE, PLACE = 0x06054926, 0x06051F54
PROGRAM, ATTRACT, ATTRACT_TICK = 0x06019A21, 0x0601335C, 0x060520D6
CAMERA = 0x06052094
DEMO_COURSE = 0x06054920
CCE_ATTRACT = 0x002FC3AB
MUSIC = 0x06013364                          # the CD track asked for: 32 in DUSA's attract, 18 in CCE's
DEMO_TICK, CCE_DEMO_TICK = 0x060285AC, 0x06031DFA   # the demo's tick (a literal in the race program): CCE's own
READS = [('player 1', CAR, CAR_SIZE), ('player 2', CAR + CAR_SIZE, CAR_SIZE), ('other cars', DRONES, DRONES_SIZE),
         ('race state', RACE_STATE, 4), ('place', PLACE, 4), ('camera', CAMERA, 0x20)]
SHOT_EVERY = 600
LATE = os.environ.get('LATE') == '1'


class Moves:
    """Where A's race program's addresses are in B's."""

    def __init__(self, a, b):
        a, b = elf_labels(a), elf_labels(b)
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


def neighbours(moves, x, y, diff):
    """How many of the differing words hold what the other disc has there a tick before or after:
    records read while the slave CPU was still updating them, sooner on one disc than the other."""
    n = 0
    for t, w in np.argwhere(diff):
        ts = [k for k in (t - 1, t + 1) if 0 <= k < len(x)]
        n += (any(moves.follow(x[k, w:w + 1])[0] == y[t, w] for k in ts)
              or any(y[k, w] == moves.follow(x[t, w:w + 1])[0] for k in ts))
    return n


def compare(scene, moves, a, b, frames=None, out=None):
    """a, b: a list of reads a tick."""
    n = min(len(a), len(b))
    if not n:
        print(f'{scene}: nothing recorded (A {len(a)} ticks, B {len(b)})', flush=True)
        return False
    x, y = rows(a[:n]), rows(b[:n])
    raw = int((x != y).any(axis=1).sum())
    if out:
        np.savez_compressed(os.path.join(out, scene.replace(' ', '_') + '.npz'), a=x, b=y)
    diff = np.zeros(x.shape, bool)
    for i in np.flatnonzero((x != y).any(axis=1)):
        diff[i] = (x[i] != y[i]) & (moves.follow(x[i]) != y[i])
    bad = np.flatnonzero(diff.any(axis=1))
    print(f'{scene}: {n} ticks compared (A ran {len(a)}, B {len(b)}); {len(bad)} differ'
          + (f'; {raw - len(bad)} differ only in pointers that moved' if raw > len(bad) else '')
          + (f'; frames A {frames[0]}, B {frames[1]}' if frames else ''), flush=True)
    if len(bad):
        t = bad[0]
        for w in np.flatnonzero(diff[t])[:12]:
            print(f'  tick {t}: {where(int(w))}: A {x[t][w]:08X}, B {y[t][w]:08X}')
        runs = np.split(bad, np.flatnonzero(np.diff(bad) > 1) + 1)
        print(f'  differing ticks: {", ".join(map(str, bad[:40]))}{" ..." if len(bad) > 40 else ""}; at most '
              f'{max(map(len, runs))} in a row; {neighbours(moves, x, y, diff)} of the {int(diff.sum())} differing '
              f'words are the other disc\'s of the tick before or after')
        cols = {}
        for w in np.flatnonzero(diff.any(axis=0)):
            cols.setdefault(where(int(w)).split(' +')[0], []).append(int(diff[:, w].sum()))
        for name, k in cols.items():
            print(f'  {name}: {len(k)} words ever differ, for up to {max(k)} ticks')
    return len(a) == len(b) and not len(bad)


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
    """To the counter's next tick: the frames it took, the counter and READS."""
    reads = [(a, n) for _, a, n in READS]
    frames, data = link.tick(int(buttons), counter, 2, 60, [(counter, 2)] + reads)
    t, data = struct.unpack('>H', data[0])[0], data[1:]
    if LATE:
        link.frames(1, int(buttons))
        frames, data = frames + 1, [link.read(a, n) for a, n in reads]
    return frames, t, data


def play(link, buttons, out, scene, disc):
    """The buttons, one a tick, from a race's first tick of racing."""
    record, frames = [], 0
    for i, b in enumerate(buttons):
        f, _, data = tick(link, b)
        frames += f
        record.append(data)
        if i % SHOT_EVERY == SHOT_EVERY // 2:
            link.shot(os.path.join(out, f'{scene}_{i:05d}_{disc}.png'))
    return record, frames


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


def races(discs, moves, out, arcade, courses):
    links = [Link(cue, os.path.join(out, f'med_{d}')) for d, cue in zip('AB', discs)]
    good = True

    def both(fn):
        return race_ml.parallel(lambda i: fn(links[i], 'AB'[i]), [0, 1])

    try:
        boot = True
        if arcade:
            buttons = np.load(os.path.join(ROOT, 'build', 'ml', 't7_arcade', 'pass1', 'buttons.npy'))
            both(lambda k, d: race_ml.to_race(k, 0, 'at', 'arcade', True))
            (a, fa), (b, fb) = both(lambda k, d: play(k, buttons, out, 'arcade', d))
            good &= compare('arcade', moves, a, b, (fa, fb), out)
            print('  at the goal: ' + ', '.join(f'{d} race state {k.u8(RACE_STATE)} place {k.u8(PLACE)}'
                                                for k, d in zip(links, 'AB')), flush=True)
            boot = False
        for c in courses:
            both(lambda k, d: race_ml.to_race(k, c, 'at', 'arcade', boot))
            boot = False
            for k in links:
                k.save(0)
            buttons = drive(links[0], c, 1500)
            links[0].load(0)
            name = f'course{c}_{race_ml.COURSES[c]}'
            (a, fa), (b, fb) = both(lambda k, d: play(k, buttons, out, name, d))
            good &= compare(name, moves, a, b, (fa, fb), out)
            if c == courses[-1]:
                break
            for k in links:                 # stand still until the time runs out and the race is over
                n = 0
                while k.u8(PROGRAM) == 4 and n < 20000:
                    n += k.tick(0, race_ml.TICK, race_ml.TICK_WIDTH, 60, [])[0]
                assert k.u8(PROGRAM) != 4, 'the race never ended'
    finally:
        for k in links:
            k.quit()
        for n in sorted(os.listdir(out)):
            if n.endswith('_A.png'):
                sheet(out, n[:-6])
    return good


def attract(discs, moves, out, cce, demos):
    links = [Link(cue, os.path.join(out, f'med_{d}')) for d, cue in zip('AB', discs)]
    scene = 'attract_cce' if cce else 'attract_dusa'
    here = [lambda a: a, lambda a: int(moves.follow(np.array([a], np.uint32))[0])]

    def which(i):
        """What the attract running is, from what DEMOTTL.BIN's half put in the race program."""
        k = links[i]
        own = k.u32(here[i](DEMO_TICK)) == here[i](CCE_DEMO_TICK)
        return k.u8(CCE_ATTRACT), k.u8(MUSIC), "CCE's tick" if own else "DUSA's tick"


    def run(i):
        k, demo_ticks = links[i], []
        frames = 0
        for demo in range(demos):
            # the demo's number, 1-5, is there from its loading to the end of its title
            while k.u8(PROGRAM) != 2 or k.u8(ATTRACT) != demo + 1:
                k.frames(5)
                frames += 5
                if cce:                     # the boot clears it, more than once
                    k.write(CCE_ATTRACT, b'\1')
                assert frames < 60000, f'{"AB"[i]}: no demo {demo + 1}; program {k.u8(PROGRAM)}'
            assert k.u8(CCE_ATTRACT) == cce, 'the attract is not the one asked for'
            old = k.u16(ATTRACT_TICK)       # the demo before's, until this one starts
            seen, shots, still, courses, kinds = {}, 0, False, [], []
            while k.u8(PROGRAM) == 2 and k.u8(ATTRACT) == demo + 1:
                f, t, data = tick(k, 0, ATTRACT_TICK)
                frames += f
                assert frames < 60000, f'{"AB"[i]}: demo {demo + 1} never ends'
                if not seen and t == old:
                    continue
                if t in seen:               # the tick stands still: loading, or the title
                    if not still and t > 1000:
                        k.shot(os.path.join(out, f'{scene}{demo}_title_{"AB"[i]}.png'))
                    still |= t > 1000
                    continue
                seen[t] = data
                if len(seen) % 100 == 50:
                    courses.append(k.u8(DEMO_COURSE))
                    kinds.append(which(i))
                if t % 200 == 100 and t // 200 == shots:
                    k.shot(os.path.join(out, f'{scene}{demo}_{t:05d}_{"AB"[i]}.png'))
                    shots += 1
            demo_ticks.append((sorted(set(courses)), sorted(set(kinds)), seen, frames))
        return demo_ticks

    good = True
    try:
        a, b = race_ml.parallel(run, [0, 1])
        for n, ((ca, ka, sa, fa), (cb, kb, sb, fb)) in enumerate(zip(a, b)):
            both = sorted(set(sa) & set(sb))
            good &= compare(f'{scene} demo {n}', moves, [sa[t] for t in both], [sb[t] for t in both], out=out) and len(both) > 1000
            good &= ca == cb and set(sa) == set(sb)
            good &= ka == kb == [(1, 18, "CCE's tick") if cce else (0, 32, "DUSA's tick")]
            print(f'  course {ca} and {cb}; choice, CD track and tick {ka} and {kb}; '
                  f'ticks {min(sa)} to {max(sa)} and {min(sb)} to {max(sb)}; '
                  f'ended {fa} and {fb} frames in', flush=True)
    finally:
        for k in links:
            k.quit()
        for n in sorted(os.listdir(out)):
            if n.endswith('_A.png'):
                sheet(out, n[:-6])
    return good


def two(discs, moves, out, frames=1500):
    """Two players, frame by frame: the fast link has one pad, and so has Mednafen's `input`, so both
    pads' buttons are played back from a script (input_playback)."""
    meds = []
    for d, cue in zip('AB', discs):         # a home each: B mustn't boot with A's saves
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
        seen = {}
        first = struct.unpack('>H', m.read(race_ml.TICK, 2))[0]
        for f in range(frames):
            m.frames(1)
            t = (struct.unpack('>H', m.read(race_ml.TICK, 2))[0] - first) & 0xFFFF
            if t not in seen:
                seen[t] = [m.read(a, n) for _, a, n in READS]
            if f % 300 == 150:
                m.shot(f'two_{f:05d}')
                os.replace(os.path.join(m.out, f'two_{f:05d}.png'), os.path.join(out, f'two_{f:05d}_{d}.png'))
        return seen

    try:
        a, b = race_ml.parallel(run, [0, 1])
    finally:
        for m in meds:
            m.quit()
    for n in sorted(os.listdir(out)):
        if n.endswith('_A.png'):
            sheet(out, n[:-6])
    both = sorted(set(a) & set(b))
    print(f'  ticks to {max(a)} and {max(b)}', flush=True)
    return compare('two players', moves, [a[t] for t in both], [b[t] for t in both], (frames, frames), out)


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
    if 'arcade' in scenes or courses:
        good &= races(discs, moves, out, 'arcade' in scenes, courses)
    if 'attract' in scenes or 'attract_dusa' in scenes:
        good &= attract(discs, moves, out, False, 3)
    if 'attract' in scenes or 'attract_cce' in scenes:
        good &= attract(discs, moves, out, True, 5)
    if 'two' in scenes:
        good &= two(discs, moves, out)
    print('the same on both discs' if good else 'NOT the same on both discs')
    sys.exit(not good)


if __name__ == '__main__':
    main()
