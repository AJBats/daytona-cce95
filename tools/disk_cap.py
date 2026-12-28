"""Keeps everything Daytona under 50 GB on this PC: the folder that holds this repo, its worktrees and
saturn-daytona-cce-re, C:\\Users\\albat\\Projects\\daytona (Alan's rule, 2026-12-22). It counts, and has
tools/housekeep.py clear what tests left behind: every hour, and before anything is refused.

    disk_cap.py               what each folder really uses, and the largest folders under build/
    disk_cap.py --check       before something that writes a lot (make disc, hw.py record and every emulator started
                              by tools/bot_med.py run it): a warning from WARN_GB, and exit 1 from STOP_GB, or in a
                              worktree that itself uses WORKTREE_STOP_GB
    disk_cap.py --main-only   --check, and exit 1 in a worktree: the disc builder is compiled in the main
                              folder alone (make release), its target folders being gigabytes each

Real use: a file with several names (the discs' audio tracks are hard links to the rips) counts once, and
junctions (a worktree's external_resources, .venv, tools/mednafen...) aren't followed. Explorer does neither
and shows about double. A count is kept in the main folder's build/disk_cap.json for the next --check, from any
worktree. Counting takes seconds, so a count older than CACHE_S that leaves ROOM_GB is still gone by, for up to
OLD_S, while a new one is made in the background. Nothing is refused on a kept count: it is counted again first.
"""
import argparse
import json
import os
import subprocess
import sys
import time
from concurrent.futures import ThreadPoolExecutor

LIMIT_GB = 50
WARN_GB = 40
STOP_GB = 45
WORKTREE_GB = 1         # what one worktree should use of its own
WORKTREE_STOP_GB = 3    # and where nothing more is written in it
CACHE_S = 600
OLD_S = 6 * 3600
ROOM_GB = 3             # below STOP_GB, and below WORKTREE_STOP_GB a third of it
GB = 1e9
REPARSE = 0x400         # FILE_ATTRIBUTE_REPARSE_POINT: junctions and symlinks
REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def norm(path):
    return os.path.normcase(os.path.abspath(path))


def inside(path, folder):
    return norm(path).startswith(norm(folder) + os.sep)


def worktrees():
    """Every checkout, the main one first."""
    out = subprocess.run(['git', '-C', REPO, 'worktree', 'list', '--porcelain'], capture_output=True, text=True,
                         check=True).stdout
    return [os.path.abspath(line[9:]) for line in out.splitlines() if line.startswith('worktree ')]


def roots(trees):
    """The folders to count: the one the checkouts sit in, and any worktree put outside it."""
    home = os.path.dirname(trees[0])
    if os.path.basename(home).lower() != 'daytona':
        sys.exit(f'disk_cap: {trees[0]} should sit in a folder called daytona, with all the rest of Daytona')
    return [home] + [t for t in trees if not inside(t, home) and os.path.isdir(t)]


def files_under(top):
    """(path, size, identity) of every file, identity None for a file with one name."""
    if os.path.isfile(top):
        try:
            return [(top, os.path.getsize(top), None)]
        except OSError:
            return []
    out, stack = [], [top]
    while stack:
        try:
            entries = list(os.scandir(stack.pop()))
        except OSError:
            continue
        for e in entries:
            try:
                if getattr(e.stat(follow_symlinks=False), 'st_file_attributes', 0) & REPARSE or e.is_symlink():
                    continue
                if e.is_dir():
                    stack.append(e.path)
                    continue
                s = os.stat(e.path)     # a DirEntry's own stat has no link count on Windows
            except OSError:
                continue                # gone since it was listed
            out.append((e.path, s.st_size, (s.st_dev, s.st_ino) if s.st_nlink > 1 else None))
    return out


def listed(folder):
    """What a folder holds; nothing if it isn't one, or has gone."""
    try:
        return list(os.scandir(folder))
    except OSError:
        return []


def reparse(path):
    """Whether it is a junction or a link, or has gone."""
    try:
        return bool(getattr(os.lstat(path), 'st_file_attributes', 0) & REPARSE)
    except OSError:
        return True


def count(trees):
    """{'total': bytes, 'trees': {folder or loose file: bytes}, 'build': {folder under a build/: bytes}}"""
    tops = roots(trees)
    owners = [e.path for e in os.scandir(tops[0])] + tops[1:]
    # the main folder first, so a shared track counts there and not in the worktree that links it
    owners.sort(key=lambda o: norm(o) != norm(trees[0]))
    parts = []
    for o in owners:
        for e in listed(o):
            # build/ holds nearly all of it: its folders are walked side by side
            parts += [(o, p.path) for p in listed(e.path)] if e.is_dir() and e.name == 'build' else [(o, e.path)]
        if os.path.isfile(o):
            parts.append((o, o))
    parts = [p for p in parts if not reparse(p[1])]
    with ThreadPoolExecutor(8) as pool:
        walked = list(pool.map(lambda p: files_under(p[1]), parts))
    seen, by_tree, by_build = set(), {}, {}
    for (owner, _), files in zip(parts, walked):
        for path, size, identity in files:
            if identity:
                if identity in seen:
                    continue
                seen.add(identity)
            by_tree[owner] = by_tree.get(owner, 0) + size
            rel = os.path.relpath(path, owner).split(os.sep)
            if rel[0] == 'build' and len(rel) > 2:
                folder = os.path.join(owner, 'build', rel[1])
                by_build[folder] = by_build.get(folder, 0) + size
    return {'total': sum(by_tree.values()), 'trees': by_tree, 'build': by_build}


def kept(cache, seconds):
    try:
        with open(cache, encoding='utf-8') as f:
            state = json.load(f)
        if 0 <= time.time() - state['time'] < seconds:
            return state
    except (OSError, ValueError, KeyError):
        pass
    return None


def fresh(trees, cache):
    state = count(trees)
    state['time'] = time.time()
    try:
        os.makedirs(os.path.dirname(cache), exist_ok=True)
        tmp = f'{cache}.{os.getpid()}'
        with open(tmp, 'w', encoding='utf-8') as f:
            json.dump(state, f)
        os.replace(tmp, cache)
    except OSError:
        pass
    return state


def count_behind(cache):
    """Counts again in a process of its own, that nobody waits for."""
    try:
        os.utime(cache)                 # the next --check needn't start another
        # at normal priority: below it, a PC full of builds and tests never lets it run
        subprocess.Popen([sys.executable, os.path.abspath(__file__), '--count'], stdin=subprocess.DEVNULL,
                         stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
                         creationflags=getattr(subprocess, 'CREATE_NO_WINDOW', 0))
    except OSError:
        pass


def largest(state, n):
    for folder, size in sorted(state['build'].items(), key=lambda kv: -kv[1])[:n]:
        print(f'  {size / GB:6.2f} GB  {folder}')


def own_use(state, tree):
    """What a worktree uses of its own, in GB; 0 for the main folder (None)."""
    return next((v for k, v in state['trees'].items() if norm(k) == norm(tree)), 0) / GB if tree else 0


def room():
    """--check for a tool that is about to write: False when there is no room left."""
    trees = worktrees()
    return not check(trees, os.path.join(trees[0], 'build', 'disk_cap.json'))


def check(trees, cache):
    """0, or 1 when there is no room left to write."""
    here = next((t for t in trees[1:] if norm(REPO) == norm(t) or inside(REPO, t)), None)
    full = lambda s: s['total'] >= STOP_GB * GB or own_use(s, here) >= WORKTREE_STOP_GB
    state = kept(cache, CACHE_S)
    if not state:
        old = kept(cache, OLD_S)
        if old and old['total'] < (STOP_GB - ROOM_GB) * GB and own_use(old, here) < WORKTREE_STOP_GB - ROOM_GB / 3:
            state = old
            if time.time() - os.path.getmtime(cache) >= CACHE_S:
                count_behind(cache)
    import housekeep                    # it imports this module
    if not state or full(state):
        state = fresh(trees, cache)
        if full(state) and housekeep.switched_on(trees[0]):
            print('disk_cap: no room; clearing what tests left behind first')
            try:
                housekeep.sweep(trees, False, state=state)
            except Exception as e:      # then what is there decides
                print(f'disk_cap: the clearing stopped: {type(e).__name__}: {e}')
            state = fresh(trees, cache)
    else:
        housekeep.start_if_due(trees)
    used = state['total'] / GB
    for tree in trees[1:]:
        own = own_use(state, tree)
        if own > WORKTREE_GB:
            print(f'disk_cap: the worktree {tree} uses {own:.2f} GB of its own, over its {WORKTREE_GB} GB.')
    if used >= STOP_GB:
        print(f'disk_cap: STOPPED. Daytona uses {used:.1f} GB and nothing more is written from {STOP_GB} GB '
              f'(the limit is {LIMIT_GB}).\nThe largest folders under build/; deleting any is Alan\'s call:')
        largest(state, 8)
        return 1
    if own_use(state, here) >= WORKTREE_STOP_GB:
        print(f'disk_cap: STOPPED. A worktree writes nothing more from {WORKTREE_STOP_GB} GB of its own. Its largest folders:')
        mine = {k: v for k, v in state['build'].items() if inside(k, here)}
        largest({'build': mine}, 8)
        return 1
    if used >= WARN_GB:
        print(f'disk_cap: Daytona uses {used:.1f} GB; builds and recordings stop at {STOP_GB} GB.')
    return 0


def main():
    p = argparse.ArgumentParser(description='Daytona\'s disk use against its 50 GB')
    p.add_argument('--check', action='store_true')
    p.add_argument('--main-only', action='store_true')
    p.add_argument('--count', action='store_true', help='only count, for the next --check')
    args = p.parse_args()
    trees = worktrees()
    cache = os.path.join(trees[0], 'build', 'disk_cap.json')
    if args.count:
        fresh(trees, cache)
        return 0
    if args.main_only and norm(REPO) != norm(trees[0]):
        print(f'disk_cap: the disc builder is compiled in {trees[0]} alone, not in a worktree.')
        return 1
    if args.check or args.main_only:
        return check(trees, cache)
    state = fresh(trees, cache)
    for tree, size in sorted(state['trees'].items(), key=lambda kv: -kv[1]):
        print(f'{size / GB:8.2f} GB  {tree}')
    print(f'{state["total"] / GB:8.2f} GB  in all, of {LIMIT_GB} (stops at {STOP_GB})\nlargest under build/:')
    largest(state, 12)
    return 0


if __name__ == '__main__':
    sys.exit(main())
