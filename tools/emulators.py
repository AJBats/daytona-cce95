"""Tests' emulators run on Prime, the testing PC (tools/onprime.py), not on the PC Alan plays on: a start here ends the script and says
how to send it, unless ONPRIME=here is in the environment. That is for when Alan has said yes to it. A window a person plays in opens as ever.

With ONPRIME=here, at most TOTAL run at once for all of Daytona's worktrees together, and PER_TREE for one, so that the PC
stays usable. The tools that start a Mednafen of their own do it through here:

    proc = emulators.start(args, name, **popen)     waits for room, then subprocess.Popen(args, **popen)
    with emulators.together(2, name):               two that play one race: both get room before the first starts
        ...                                         (start each of them inside, in any thread)

    emulators.py                                    who holds the room, and who waits

A start that waits says so, and who holds the room, once a minute; those before it go first. Nobody waits for more than
PATIENCE: then it starts all the same and says so, for a test must not fail for this. Nor does a start wait whose own
thread has an emulator running already, because that one might never end: a tool that needs several says so with together().
A window a person plays in isn't counted.

On Prime, Prime does the counting: a job may run as many as it asked places for. Many run there at
once and each goes slower, so a time limit around one is patience(seconds): that many here, SLOWER times as many there.

Who holds the room is in build/emulators.json in the main checkout: an entry is a process, the emulator or, until that
runs, the script that starts it, and counts for as long as that process lives. EMULATORS=FILE in the environment: another.
"""
import contextlib
import ctypes
import json
import os
import subprocess
import sys
import threading
import time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from cached import main_checkout  # noqa: E402

ON_PRIME = 'PRIME_JOB' in os.environ
TOTAL = int(os.environ.get('PRIME_PLACES', 1)) if ON_PRIME else 8
PER_TREE = TOTAL if ON_PRIME else 3
SLOWER = 3
NO_RESULT = 75                  # the exit code of a test that didn't run
PATIENCE = 30 * 60
LOOK_S = 2
SAY_S = 60
FILE = os.environ.get('EMULATORS') or os.path.join(main_checkout(), 'build', 'emulators.json')
TREE = os.path.basename(ROOT)
_mine = threading.local()       # .running: this thread's emulators
_kept = []                      # room taken by together() for this process and not used yet
_kept_lock = threading.Lock()


def patience(seconds):
    """A time limit for something an emulator does, where it runs. It starts once the emulator has: waiting for room isn't in it."""
    return seconds * SLOWER if ON_PRIME else seconds


def only_with_leave(name):
    """Ends the script when it is about to start an emulator on this PC without ONPRIME=here."""
    if ON_PRIME or os.environ.get('ONPRIME') == 'here':
        return
    print(f'emulators: {name} did not start: tests\' emulators run on Prime, not on this PC. Send the script there: tools/onprime.py '
          'SCRIPT ARGS (docs/prime.md). ONPRIME=here runs it here, only when Alan has said yes to that', file=sys.stderr, flush=True)
    sys.exit(NO_RESULT)


def ready(proc, ipc, seconds=60):
    """Waits until a Mednafen just started takes commands (its automation folder's first acknowledgement says ready), or has ended."""
    ack, end = os.path.join(ipc, 'mednafen_ack.txt'), time.time() + patience(seconds)
    while proc.poll() is None and time.time() < end:
        with contextlib.suppress(OSError), open(ack) as f:
            if 'ready' in f.read():
                return
        time.sleep(0.05)


def born(pid):
    """When a process started, or None if it has ended: its number may be another's by now."""
    k32 = ctypes.WinDLL('kernel32')
    k32.OpenProcess.restype = ctypes.c_void_p
    handle = k32.OpenProcess(0x1000, False, pid)        # PROCESS_QUERY_LIMITED_INFORMATION
    if not handle:
        return None
    try:
        times = [ctypes.c_uint64() for _ in range(4)]
        if not k32.GetProcessTimes(ctypes.c_void_p(handle), *map(ctypes.byref, times)) or times[1].value:
            return None                                 # the second is its end: 0 while it runs
        return times[0].value
    finally:
        k32.CloseHandle(ctypes.c_void_p(handle))


@contextlib.contextmanager
def book():
    """The entries, for this process alone while it looks and writes: {'held': [...], 'waiting': [...]}, the dead gone."""
    import msvcrt
    os.makedirs(os.path.dirname(FILE), exist_ok=True)
    with open(FILE + '.lock', 'a+') as gate:
        end = time.time() + 60
        while True:
            try:
                gate.seek(0)
                msvcrt.locking(gate.fileno(), msvcrt.LK_NBLCK, 1)
                break
            except OSError:
                if time.time() > end:
                    raise
                time.sleep(0.05)
        try:
            try:
                with open(FILE, encoding='utf-8') as f:
                    was = json.load(f)
                now = {k: [e for e in was[k] if born(e['pid']) == e['born']] for k in ('held', 'waiting')}
            except (OSError, ValueError, KeyError, TypeError):
                now = {'held': [], 'waiting': []}
            yield now
            with open(FILE + '.new', 'w', encoding='utf-8') as f:
                json.dump(now, f, indent=1)
            for i in range(50):
                try:
                    os.replace(FILE + '.new', FILE)
                    break
                except PermissionError:         # a virus scanner has it for a moment
                    if i == 49:
                        raise
                    time.sleep(0.02)
        finally:
            gate.seek(0)
            msvcrt.locking(gate.fileno(), msvcrt.LK_UNLCK, 1)


def entry(key, name, n=1):
    return {'key': key, 'pid': os.getpid(), 'born': born(os.getpid()), 'tree': TREE, 'name': name, 'n': n, 'since': time.time()}


def fits(entries, key):
    """Whether the one that waits under this key can go now. Those before it go first, but for one held up by its own
    worktree's limit alone."""
    total = len(entries['held'])
    trees = {}
    for e in entries['held']:
        trees[e['tree']] = trees.get(e['tree'], 0) + 1
    for w in entries['waiting']:
        own = trees.get(w['tree'], 0) + w['n'] <= PER_TREE
        if w['key'] == key:
            return own and total + w['n'] <= TOTAL
        if own:
            total += w['n']
            trees[w['tree']] = trees.get(w['tree'], 0) + w['n']
    return True


def holders(entries):
    return ', '.join(f'{e["tree"]} {e["name"]} ({(time.time() - e["since"]) / 60:.0f} min)' for e in entries['held'])


def take(n, name):
    keys = [os.urandom(8).hex() for _ in range(n)]
    try:
        return wait_for(keys, n, name)
    except BaseException:               # stopped while it waited: its place in the queue goes
        with contextlib.suppress(OSError), book() as b:
            b['waiting'] = [w for w in b['waiting'] if w['key'] != keys[0]]
        raise


def wait_for(keys, n, name):
    """Waits for room for n emulators, all of it at once, and takes it: the keys of the entries."""
    began, said = time.time(), 0
    while True:
        with book() as b:
            if not any(w['key'] == keys[0] for w in b['waiting']):
                b['waiting'].append(entry(keys[0], name, n))
            late = time.time() - began > PATIENCE
            go = late or fits(b, keys[0])
            if go:
                b['waiting'] = [w for w in b['waiting'] if w['key'] != keys[0]]
                b['held'] += [entry(k, name) for k in keys]
            who = holders(b)
        if go:
            if late:
                print(f'emulators: {name} waited {PATIENCE // 60} minutes for room and starts all the same', file=sys.stderr, flush=True)
            elif said:
                print(f'emulators: {name} has room after {time.time() - began:.0f} s', file=sys.stderr, flush=True)
            return keys
        if time.time() - said >= SAY_S:
            said = time.time()
            print(f'emulators: {name} waits for room for {n}: {TOTAL} may run at once, {PER_TREE} for a worktree. '
                  f'Running: {who or "none"}', file=sys.stderr, flush=True)
        time.sleep(LOOK_S)


def give_back(keys):
    with book() as b:
        b['held'] = [e for e in b['held'] if e['key'] not in keys]


@contextlib.contextmanager
def together(n, name):
    """Room for n emulators of this process, taken at once. What of it wasn't used goes back at the end."""
    only_with_leave(name)
    if n > PER_TREE:
        raise ValueError(f'{n} emulators at once, and a worktree may have {PER_TREE}')
    keys = []
    try:
        keys = take(n, name)
    except OSError as e:
        print(f'emulators: not counted: {e}', file=sys.stderr, flush=True)
    with _kept_lock:
        _kept.extend(keys)
    try:
        yield
    finally:
        with _kept_lock:
            left = [k for k in keys if k in _kept]
            _kept[:] = [k for k in _kept if k not in left]
        if left:
            with contextlib.suppress(OSError):
                give_back(left)


def start(args, name, played=False, **popen):
    """subprocess.Popen once there is room, on Prime or with ONPRIME=here; at once, anywhere and not counted, for a window a person plays in."""
    if played:
        return subprocess.Popen(args, **popen)
    only_with_leave(name)
    key = None
    running = _mine.running = [p for p in getattr(_mine, 'running', []) if p.poll() is None]
    try:
        with _kept_lock:
            key = _kept.pop() if _kept else None
        if not key and running:
            key = os.urandom(8).hex()
            with book() as b:
                b['held'].append(entry(key, name))
        elif not key:
            key, = take(1, name)
    except OSError as e:
        print(f'emulators: {name} isn\'t counted: {e}', file=sys.stderr, flush=True)
    try:
        proc = subprocess.Popen(args, **popen)
    except BaseException:
        if key:
            with contextlib.suppress(OSError):
                give_back([key])
        raise
    running.append(proc)
    if key:
        with contextlib.suppress(OSError), book() as b:
            for e in b['held']:
                if e['key'] == key:         # from here on it counts while the emulator runs
                    e.update(pid=proc.pid, born=born(proc.pid) or 0, name=name)
    return proc


def main():
    with book() as b:
        print(f'{len(b["held"])} of {TOTAL} running: {holders(b) or "none"}')
        for w in b['waiting']:
            print(f'waiting {(time.time() - w["since"]) / 60:.0f} min: {w["tree"]} {w["name"]}, for {w["n"]}')


if __name__ == '__main__':
    main()
