"""The replay disc (docs/replay.md) on the Saturn, with nobody at it, leaving the mux's card as it was.

usage: replay_hw.py NAME [--minutes 15] [--crash]     NAME holds the Saturn's lock (hw.py lock); the card is on the PC, the Saturn off

hw.py deploy writes a disc's tracks into the card's root by name, over whatever has those names. This one has a folder of
its own on the card, FOLDER, with names nothing else has. For the run they move to the root, with an autoboot.cue, as that
is what the Saturn starts by itself; afterwards all of it moves back into the folder, so the Saturn starts as before:
with the card's menu, or with the autoboot.cue that was there, which waits in the folder meanwhile.
Nothing on the card is deleted, and nothing that was there is written over but out.desc, which the menu writes at every
start and which gets its old bytes back. The pictures of the races and the results go to build/scratch/replay_hw.

--crash: then the disc that crashes itself (make disc CRASH_TEST=illegal), for pictures of the crash screen. Only its data
track is copied, into the same folder; the music is the replay disc's.
"""
import argparse
import os
import re
import sys
import time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import hw  # noqa: E402

DISC = os.path.join(ROOT, 'build', 'disc_replay')
OUT = os.path.join(ROOT, 'build', 'scratch', 'replay_hw')
FOLDER = 'Daytona Replay Timing'
CUE = 'Daytona Replay Timing.cue'
CRASH = os.path.join(ROOT, 'build', 'disc_crashtest')
CRASH_CUE = 'crash_cue.txt'         # no .cue, so that the Satiator's menu sees one game in the folder


def listing(root):
    return {n: (os.path.getsize(root + n), int(os.path.getmtime(root + n)) // 4) for n in os.listdir(root)
            if os.path.isfile(root + n) and n not in ('out.desc', 'region.txt')}


def results_showing(path):
    """Whether a picture is a page of the results: mostly their dark blue."""
    from PIL import Image
    with Image.open(path) as image:
        px = image.convert('RGB').resize((64, 36)).tobytes()
    blue = sum(1 for i in range(0, len(px), 3) if px[i] < 40 and px[i + 1] < 40 and 30 < px[i + 2] < 140
               and px[i + 2] > 2 * max(px[i], px[i + 1]))
    return blue / (len(px) // 3) > 0.35


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('name')
    ap.add_argument('--minutes', type=float, default=15)
    ap.add_argument('--crash', action='store_true')
    a = ap.parse_args()
    os.makedirs(OUT, exist_ok=True)
    hw.lock_needed(a.name)
    root = hw.card_root()
    if not os.path.exists(root + 'menu.bin'):
        hw.fail(f'{root} has no menu.bin: not touched')
    before = listing(root)
    old_desc = open(root + 'out.desc', 'rb').read() if os.path.exists(root + 'out.desc') else None
    cue = open(os.path.join(DISC, 'cce.cue')).read()
    tracks = re.findall(r'FILE "([^"]+)"', cue)
    names = {t: 'replay_' + t for t in tracks}
    if set(names.values()) & set(before):
        hw.fail('the root has files of these names: not touched')
    home = os.path.join(root, FOLDER) + os.sep
    os.makedirs(home, exist_ok=True)
    text = re.sub(r'FILE "([^"]+)"', lambda m: f'FILE "{names[m[1]]}"', cue)
    local_cue = os.path.join(OUT, CUE)
    open(local_cue, 'w', newline='').write(text)
    todo = {names[t]: os.path.join(DISC, t) for t in tracks} | {CUE: local_cue}
    crash = {tracks[0]: 'crash_track01.bin'}
    if a.crash:
        assert open(os.path.join(CRASH, 'cce.cue')).read() == cue, 'the two discs have other tracks'
        local_crash = os.path.join(OUT, CRASH_CUE)
        open(local_crash, 'w', newline='').write(text.replace(names[tracks[0]], crash[tracks[0]]))
        todo |= {crash[tracks[0]]: os.path.join(CRASH, tracks[0]), CRASH_CUE: local_crash}
    wrong = [n for n, s in todo.items() if not hw.unchanged(s, home + n)]
    for _ in range(hw.COPY_TRIES):
        start = time.monotonic()
        for n in wrong:
            hw.copy_to_card(todo[n], home + n)
        hw.lock_needed(a.name)
        print(f'copied {len(wrong)} files in {time.monotonic() - start:.0f} s', flush=True)
        with hw.card_released(root[0]):
            pass
        root = hw.card_root()
        wrong = [n for n, s in todo.items() if not hw.same_bytes(s, home + n)]
        hw.lock_needed(a.name)
        if not wrong:
            break
    else:
        hw.fail(f'still differ on the card: {wrong}; the root is as it was')
    print('every file on the card is right', flush=True)
    music = [(home + names[t], root + names[t]) for t in tracks[1:]]
    runs = [(music + [(home + names[tracks[0]], root + names[tracks[0]]), (home + CUE, root + 'autoboot.cue')], replay)]
    if a.crash:
        runs.append((music + [(home + n, root + to) for n, to in
                              ((crash[tracks[0]], crash[tracks[0]]), (CRASH_CUE, 'autoboot.cue'))], crash_screen))
    aside = [(root + 'autoboot.cue', home + 'autoboot_was.txt')] if 'autoboot.cue' in before else []
    if aside and os.path.exists(aside[0][1]):
        hw.fail('an autoboot.cue is set aside already: look at that first')
    for moved, watch in runs:
        moved = aside + moved
        try:
            for x, y in moved:
                os.rename(x, y)
            hw.card('saturn')
            hw.boot(os.path.join(OUT, f'{watch.__name__}_boot.png'))
            print('the Saturn has started', flush=True)
            watch(a)
        finally:
            hw.power_off()
            hw.card('pc')
            root = hw.card_root()
            for x, y in reversed(moved):
                if os.path.exists(y) and not os.path.exists(x):
                    os.rename(y, x)
            if old_desc is not None and open(root + 'out.desc', 'rb').read() != old_desc:
                open(root + 'out.desc', 'wb').write(old_desc)
            after = listing(root)
            print('the card\'s root is as it was' if after == before else
                  f'THE CARD\'S ROOT DIFFERS: {sorted(set(after.items()) ^ set(before.items()))}', flush=True)
    hw.card('saturn')


def replay(a):
    """Three pictures two seconds apart every 15 s of the races, then ten of the results."""
    end, n, seen = time.monotonic() + 60 * a.minutes, 0, 0
    while time.monotonic() < end and seen < 10:
        time.sleep(5 if seen else 2 if n % 3 else 11)
        hw.lock_needed(a.name)
        path = os.path.join(OUT, f'page_{seen}.png' if seen else f'race_{n:02d}.png')
        hw.shot(path)
        seen += results_showing(path)
        n += 1
    print(f'pictures of the results: {seen}, after {n} looks' if seen else 'the results never came', flush=True)


def crash_screen(a):
    """It crashes a minute after boot."""
    time.sleep(60)
    for n in range(8):
        hw.lock_needed(a.name)
        hw.shot(os.path.join(OUT, f'crash_{n}.png'))
        time.sleep(3)


if __name__ == '__main__':
    main()
