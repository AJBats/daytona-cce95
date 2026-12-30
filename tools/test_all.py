#!/usr/bin/env python3
"""Runs the tests, side by side, and prints how long each took.

usage: test_all.py [race.bin] [--files DIR] [--cce BIN] [--extracted DIR] [--all]     the fast ones: make test
       test_all.py --long CUE                  the ones that play the disc in Mednafen: make test-long

The fast ones, under 10 minutes together with room to spare, need no emulator:
  driving      driving_test.py --break: the race drives as it did before our cleanups, and the test notices mistakes
  caves        cave_check.py: no code that runs leads into the places our changes fill (make check runs it too)
  car bodies   car_convert.py --check: the race's table of bodies agrees with the liveries (make check runs it too)
  disc image   test_cdimage.py: the error correction we write into a disc's sectors is what real sectors have
  housekeeping test_housekeep.py: what clears old test output leaves everything else alone, and the disk cap stops a build
  emulators    test_emulators.py: only so many emulators run at once, and two for one race start together
  on prime     test_onprime.py: a long test goes to the testing PC, its results come back, and it never runs here by itself
  saturn hold  test_hw.py: a run holds the real Saturn from its start to its power-off (no Saturn is touched)
  saturn line  test_turns.py: every project's runs on the Saturn wait in one line, one at a time (nor here)

The long ones play for as long as the game takes, on Prime (docs/prime.md):
  every program  files_test.py walk: from boot through each program and course, and all of the disc's files are found
  ghost          ghost_check.py: the developers' recorded lap on Three Seven

What a part printed is in build/test/<part>.txt, and its FAIL lines are printed here. Exits with 1 if a part failed.
"""
import argparse
import os
import subprocess
import sys
import time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, 'build', 'test')
LIMIT = 600         # the fast ones together, seconds


def tool(name, *args):
    return [sys.executable, '-u', os.path.join(ROOT, 'tools', name), *args]


def begin(name, command):
    path = os.path.join(OUT, name.replace(' ', '_') + '.txt')
    return name, path, time.time(), subprocess.Popen(command, cwd=ROOT, stdout=open(path, 'w'), stderr=subprocess.STDOUT)


def finish(running, ok):
    """Waits for the parts and prints each as it ends: whether all passed."""
    while running:
        for part in [p for p in running if p[3].poll() is not None]:
            running.remove(part)
            name, path, began, proc = part
            text = open(path, errors='replace').read().rstrip().split('\n')
            print(f'{"FAIL" if proc.returncode else "ok  "}  {name:14} {time.time() - began:5.0f} s', flush=True)
            if proc.returncode:
                ok = False
                for line in [x for x in text if x.startswith('FAIL') or 'UNNOTICED' in x][:20] or text[-8:]:
                    print('        ' + line[:300])
                print(f'        all of it: {path}')
        time.sleep(0.2)
    return ok


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('race', nargs='?', default=os.path.join(ROOT, 'build', 'race', 'race.bin'))
    ap.add_argument('--files', default=os.path.join(ROOT, 'build', 'cce_files'), help='the files make disc made')
    ap.add_argument('--extracted', default=os.path.join(ROOT, 'extracted', 'cce'), help='CCE\'s own')
    ap.add_argument('--cce', help='track 1 of CCE\'s disc, for the disc image\'s test')
    ap.add_argument('--all', action='store_true', help='driving: make every mistake again')
    ap.add_argument('--long', metavar='CUE', help='the long ones, on this disc')
    a = ap.parse_args()
    os.makedirs(OUT, exist_ok=True)
    began, ok = time.time(), True
    if a.long:
        cue = os.path.abspath(a.long)
        ok = finish([begin('every program', tool('files_test.py', 'walk', cue)),
                     begin('ghost', tool('ghost_check.py', cue, os.path.join(OUT, 'ghost')))], ok)
    else:
        if not os.path.isdir(os.path.join(a.files, 'DAYTONA')):
            raise SystemExit(f'{a.files} has no files of a disc: make disc once, or --files')
        parts = [('driving', tool('driving_test.py', a.race, '--files', a.files, '--break', *['--all'] * a.all)),
                 ('caves', tool('cave_check.py', 'check', a.extracted, a.files)),
                 ('car bodies', tool('car_convert.py', '--check')),
                 ('housekeeping', tool('test_housekeep.py')),
                 ('emulators', tool('test_emulators.py')),
                 ('on prime', tool('test_onprime.py')),
                 ('saturn hold', tool('test_hw.py')),
                 ('saturn line', tool('test_turns.py'))]
        if a.cce:
            parts.append(('disc image', tool('test_cdimage.py', a.cce)))
        else:
            print('      disc image     not run: no --cce')
        ok = finish([begin(*p) for p in parts], ok)
    took = time.time() - began
    late = '' if a.long or took < LIMIT else f', over the {LIMIT // 60} minutes they are meant to stay under'
    print(f'{"PASS" if ok else "FAIL"}: {took // 60:.0f} min {took % 60:.0f} s{late}')
    sys.exit(not ok)


if __name__ == '__main__':
    main()
