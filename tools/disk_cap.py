"""Keeps everything Daytona under 50 GB on this PC: this repo, its worktrees, and the other Daytona
folders beside them (Alan's rule, 2026-12-22). It only counts; it never deletes.

    disk_cap.py               what each folder really uses, and the largest folders under build/
    disk_cap.py --check       before something that writes a lot (make disc and hw.py record run it):
                              a warning from WARN_GB, and exit 1 from STOP_GB
    disk_cap.py --main-only   --check, and exit 1 in a worktree: the disc builder is compiled in the main
                              folder alone (make release), its target folders being gigabytes each

Real use: a file with several names (the discs' audio tracks are hard links to the rips) counts once, and
junctions (a worktree's external_resources, .venv, tools/mednafen...) aren't followed. Explorer does neither
and shows about double. A count is kept CACHE_S seconds in the main folder's build/disk_cap.json for the next
--check, from any worktree; nothing is refused on a kept count, it is counted again first.
"""
import argparse
import glob
import json
import os
import subprocess
import sys
import time
from concurrent.futures import ThreadPoolExecutor

LIMIT_GB = 50
WARN_GB = 40
STOP_GB = 45
WORKTREE_GB = 1         # what one worktree may use of its own
CACHE_S = 600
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
    """The folders and files to count: the checkouts and what is named for Daytona beside the main one."""
    beside = os.path.dirname(trees[0])
    found = list(trees)
    for name in os.listdir(beside):
        if 'daytona' in name.lower() or name.lower().startswith('ultimate-'):
            found.append(os.path.join(beside, name))
    unique = list({norm(p): p for p in found if os.path.exists(p)}.values())
    return [p for p in unique if not any(inside(p, q) for q in unique)]


def files_under(top):
    """(path, size, identity) of every file, identity None for a file with one name."""
    if os.path.isfile(top):
        return [(top, os.path.getsize(top), None)]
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


def count(trees):
    """{'total': bytes, 'trees': {folder: bytes}, 'build': {folder under a build/: bytes}}"""
    parts = []
    for r in roots(trees):
        # the main checkout holds nearly all of it: its folders are walked side by side
        if norm(r) == norm(trees[0]):
            for e in os.scandir(r):
                if e.is_dir() and e.name == 'build':
                    parts += [p.path for p in os.scandir(e.path)]
                else:
                    parts.append(e.path)
        else:
            parts.append(r)
    parts = [p for p in parts if not getattr(os.lstat(p), 'st_file_attributes', 0) & REPARSE]
    with ThreadPoolExecutor(8) as pool:
        walked = list(pool.map(files_under, parts))
    owners = sorted(roots(trees) + [t for t in trees[1:] if inside(t, trees[0])], key=len, reverse=True)
    owner_keys = [(norm(o), o) for o in owners]
    seen, total, by_tree, by_build = set(), 0, {}, {}
    # the main folder's own files first, so a shared track counts there and not in the worktree that links it
    def order(pair):
        return not inside(pair[0], trees[0]), any(inside(t, pair[0]) for t in trees[1:])
    for part, files in sorted(zip(parts, walked), key=order):
        for path, size, identity in files:
            if identity:
                if identity in seen:
                    continue
                seen.add(identity)
            total += size
            key = os.path.normcase(path)
            owner = next(o for k, o in owner_keys if key == k or key.startswith(k + os.sep))
            by_tree[owner] = by_tree.get(owner, 0) + size
            rel = os.path.relpath(path, owner).split(os.sep)
            if rel[0] == 'build' and len(rel) > 2:
                folder = os.path.join(owner, 'build', rel[1])
                by_build[folder] = by_build.get(folder, 0) + size
    return {'total': total, 'trees': by_tree, 'build': by_build}


def kept(cache):
    try:
        with open(cache, encoding='utf-8') as f:
            state = json.load(f)
        if 0 <= time.time() - state['time'] < CACHE_S:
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


def largest(state, n):
    for folder, size in sorted(state['build'].items(), key=lambda kv: -kv[1])[:n]:
        print(f'  {size / GB:6.2f} GB  {folder}')


def check(trees, cache):
    """0, or 1 when there is no room left to write."""
    state = kept(cache)
    if not state or state['total'] >= WARN_GB * GB:
        state = fresh(trees, cache)
    used = state['total'] / GB
    for tree in trees[1:]:
        own = state['trees'].get(tree, 0) / GB
        if own > WORKTREE_GB:
            print(f'disk_cap: the worktree {tree} uses {own:.2f} GB of its own, over its {WORKTREE_GB} GB.')
    if used >= STOP_GB:
        print(f'disk_cap: STOPPED. Daytona uses {used:.1f} GB and nothing more is written from {STOP_GB} GB '
              f'(the limit is {LIMIT_GB}).\nThe largest folders under build/; deleting any is Alan\'s call:')
        largest(state, 8)
        return 1
    if used >= WARN_GB:
        print(f'disk_cap: Daytona uses {used:.1f} GB; builds and recordings stop at {STOP_GB} GB.')
    return 0


def main():
    p = argparse.ArgumentParser(description='Daytona\'s disk use against its 50 GB')
    p.add_argument('--check', action='store_true')
    p.add_argument('--main-only', action='store_true')
    args = p.parse_args()
    trees = worktrees()
    cache = os.path.join(trees[0], 'build', 'disk_cap.json')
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
