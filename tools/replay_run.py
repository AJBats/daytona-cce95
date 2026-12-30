"""The replay disc in Mednafen (make disc REPLAY=1, docs/replay.md).

usage: replay_run.py run CUE NAME [--slow MASTER SLAVE]    all its races from boot, nothing pressed: build/scratch/replay/NAME.json with
                                                         the results, and pictures of the screens a console shows
       replay_run.py record CUE [--course t7]            drives its races on the pad once (tools/cpu_med.py's Driver) and writes
                                                         the buttons to src/replay/<course>.txt; then make disc REPLAY=1 again
       replay_run.py same JSON JSON...                   whether every race ended the same in all of them

--slow makes both CPUs' work take longer or shorter (cpu_med.py's way), so that the ticks fall otherwise.
"""
import argparse
import json
import os
import struct
import sys
import threading

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import cpu_med  # noqa: E402
import emulators  # noqa: E402
import replay_build  # noqa: E402
from cpu_med import Driver, Mednafen, symbols  # noqa: E402

OUT = os.path.join(ROOT, 'build', 'scratch', 'replay')
ROWS = ['ticks', 'late', 'main work', 'main most', 'done after', '1 in 100', 'done most', 'waits', '2nd work', 'my car',
        'course main', 'course 2nd', 'cars 2nd']
LATE = 14
MINUTES = {'run': 25, 'record': 40}


def results(m, at):
    size = len(ROWS) * 4 + 4 + LATE * 2
    rows = []
    for n, (course, before) in enumerate(replay_build.RACES):
        v = struct.unpack(f'>{len(ROWS)}II{LATE}H', m.read(at + n * size, size))
        row = dict(zip(ROWS, v), cars=f'{v[len(ROWS)]:08X}', course=course, before=before)
        row['late ticks'] = list(v[len(ROWS) + 1:][:row['late']])
        for k in ROWS[2:]:
            row[k] /= 100
        rows.append(row)
    return rows


def show(rows):
    print(f'{"":12}' + ''.join(f'{r["course"] + (" before" if r["before"] else " now"):>14}' for r in rows))
    for k in ROWS + ['cars']:
        print(f'{k:12}' + ''.join(f'{r[k]:>14}' for r in rows))
    for r in rows:
        print(f'late, {r["course"]} {"before" if r["before"] else "now"}: {r["late ticks"]}')


def run(a):
    at = symbols(os.path.join(replay_build.WORK, 'replay.elf'))
    os.makedirs(OUT, exist_ok=True)
    race = symbols(os.path.join(ROOT, 'build', 'race', 'race.elf'))
    frame_count = symbols(os.path.join(ROOT, 'build', 'main', 'main.elf'))['frame_count']
    recording = a.do == 'record'
    if getattr(a, 'slow', None):
        cpu_med.SLOW = [str(v) for v in a.slow]
    m = Mednafen(a.cue, 'replay_' + (a.name if not recording else 'record'))
    limit = threading.Timer(emulators.patience(60 * MINUTES[a.do]), m.proc.kill)        # a game that hangs would run for ever
    limit.daemon = True
    limit.start()
    try:
        m.send('deterministic', 'deterministic')
        m.frames(3000)          # in one go: a pause in the boot can hang it
        begun = m.read(at['_replay_race'], 2)
        print('races begun, done:', list(begun), flush=True)
        if recording:
            record(m, at, race, frame_count, a)
            return
        for _ in range(400):
            m.frames(120)
            now = m.read(at['_replay_race'], 2)
            if now != begun:
                print('races begun, done:', list(now), flush=True)
                begun = now
            if now[0] == len(replay_build.RACES) and now[1]:
                break
        m.frames(400)
        base = os.path.join(OUT, a.name)
        m.shot(base + '_1.png')
        m.frames(900)
        m.shot(base + '_2.png')
        rows = results(m, at['_results'])
    finally:
        m.quit()
    json.dump(rows, open(base + '.json', 'w'), indent=1)
    show(rows)


def record(m, at, race, frame_count, a):
    todo = {c: n for n, (c, before) in enumerate(replay_build.RACES, 1) if not before and a.course in (None, c)}
    for course, n in sorted(todo.items(), key=lambda t: t[1]):
        while m.read(at['_replay_race'], 1)[0] != n:
            m.frames(60)
        m.send(f'poke {at["_replay_record"]:08X} 00 00 00 01', 'ok poke')
        while m.word(race['RACE_STATE'], '>B') == 1:        # the one before still
            m.frames(2)
        while m.word(race['RACE_STATE'], '>B') != 1:
            m.frames(1)
        driver = Driver(m, race, os.path.join(ROOT, 'build', 'bot_lines', course + '.csv'))
        ticks = replay_build.TICKS[course]
        first = last = m.word(frame_count)
        while last - first < ticks - 2:
            *_, kmh = driver.step()
            while m.word(frame_count) == last:
                m.frames(1)
            last = m.word(frame_count)
            if (last - first) % 200 == 0:
                print(f'{course}: tick {last - first}, {kmh} km/h', flush=True)
        while not m.read(at['_replay_done'], 1)[0]:
            m.frames(4)
        m.shot(os.path.join(OUT, f'record_{course}.png'))
        log = m.read(0x002DB000, ticks)
        driver.hold(set())
        m.send(f'poke {at["_replay_record"]:08X} 00 00 00 00', 'ok poke')
        runs = []
        for b in log:
            if runs and runs[-1][1] == b:
                runs[-1][0] += 1
            else:
                runs.append([1, b])
        with open(os.path.join(ROOT, 'src', 'replay', course + '.txt'), 'w', newline='\n') as f:
            f.write(f'# {course}: {ticks} ticks from the start of the race, recorded in Mednafen (tools/replay_run.py record).\n'
                    '# How many ticks, and the buttons held (right 80, left 40, down 20, up 10, A 04, C 02 the brake, B 01 the gas).\n')
            f.write(''.join(f'{n} {b:02x}\n' for n, b in runs))
        print(f'{course}: {len(runs)} runs', flush=True)


def same(a):
    all_rows = [json.load(open(p)) for p in a.json]
    ok = True
    for n in range(len(all_rows[0])):
        ends = {r[n]['cars'] for r in all_rows}
        other = {r[k]['cars'] for r in all_rows for k in range(len(r)) if r[k]['course'] == all_rows[0][n]['course']}
        ok &= len(other) == 1
        print(f'{all_rows[0][n]["course"]} {"before" if all_rows[0][n]["before"] else "now"}: {" ".join(sorted(ends))}')
    print('every race ends the same' if ok else 'NOT the same')
    sys.exit(not ok)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest='do', required=True)
    p = sub.add_parser('run')
    p.add_argument('cue')
    p.add_argument('name')
    p.add_argument('--slow', nargs=2)
    p = sub.add_parser('record')
    p.add_argument('cue')
    p.add_argument('--course')
    p = sub.add_parser('same')
    p.add_argument('json', nargs='+')
    a = ap.parse_args()
    same(a) if a.do == 'same' else run(a)


if __name__ == '__main__':
    import onprime
    onprime.run(main, only=('run', 'record'))
