"""Clears what builds and tests leave behind, so that Daytona's size stays level (docs/disk.md). make disc runs it.

    housekeep.py              clears what the rules below allow, in every checkout, and lists the rest
    housekeep.py --dry-run    says what would go, clears nothing
    housekeep.py --if-due     clears at most once an hour, and says something only if it removed something

Nothing is ever removed unless the main folder has a file build/housekeep.on: without it every run is a dry run.

Three things can go, and nothing else:
  - build/scratch/NAME, a test's output: after SCRATCH_DAYS in which nothing in it was written. When all the scratch
    folders together are over SCRATCH_GB, the ones idle longest go first, those written in the last BUSY_HOURS never.
  - build/disc_NAME and the build/cce_files_NAME it was made from, once tools/mkdisc.py recorded that it made them
    (record() below, build/made_discs in the main folder): DISC_DAYS after it was built. A disc that was copied,
    changed or given other files stays, and build/disc and build/cce_files always do.
  - what tools/cached.py keeps in the main folder's build/steps, which any build can make again: a record unused for
    STEP_DAYS, the ones unused longest when all of it is over STEPS_GB, and the contents no record left names.

What stays all the same: a folder with a file called KEEP in it, one that a running program names or has open, and
one that holds a git checkout. Other checkouts are in use meanwhile: a file that goes between being listed and being
looked at is passed over, a folder that can't be read stays, and with --if-due nothing that goes wrong here stops the
build. Links are taken away without touching what they lead to: a disc's audio tracks are
hard links to the rips, a checkout's folders junctions. Each removal is written to build/housekeep.log in the main
folder.
"""
import argparse
import ctypes
import hashlib
import json
import os
import re
import stat
import subprocess
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disk_cap  # noqa: E402
from disk_cap import GB, REPARSE, norm  # noqa: E402

SCRATCH_DAYS = 3
SCRATCH_GB = 5
BUSY_HOURS = 2
DISC_DAYS = 2
STEP_DAYS = 14
STEPS_GB = 1
DUE_S = 3600
HOUR = 3600
DAY = 24 * HOUR
GOING = '.housekeep-del'
DISC_FILES = re.compile(r'(track\d\d\.bin|cce\.cue)$')


def is_link(st):
    return bool(getattr(st, 'st_file_attributes', 0) & REPARSE) or stat.S_ISLNK(st.st_mode)


def listed(folder, went=None):
    """[(entry, its lstat)] of a folder, without what was gone by the time it was looked at (went() is called then)."""
    out = []
    try:
        for e in os.scandir(folder):
            try:
                out.append((e, os.lstat(e.path)))
            except FileNotFoundError:
                if went:
                    went()
    except (FileNotFoundError, NotADirectoryError):
        if went:
            went()
    return out


def look(top):
    """(bytes only this folder holds, time of the last write, why it must stay or None) of a folder."""
    try:
        return look_into(top)
    except OSError as e:
        return 0, time.time(), f'it can\'t be read ({e.strerror})'


def look_into(top):
    size, last, why = 0, os.lstat(top).st_mtime, None
    went = []                           # what goes while we look: a program is at work in there
    if os.path.exists(os.path.join(top, 'KEEP')):
        why = 'it holds a file called KEEP'
    stack = [top]
    while stack:
        for e, st in listed(stack.pop(), lambda: went.append(1)):
            if e.name == '.git':
                why = why or 'it holds a git checkout'
            if is_link(st):
                continue
            last = max(last, st.st_mtime)
            if stat.S_ISDIR(st.st_mode):
                stack.append(e.path)
            elif st.st_nlink == 1:
                size += st.st_size
    return size, time.time() if went else last, why


def running():
    """Every running program's command line as one text, spelt as spelt() does, or None if it can't be read."""
    r = subprocess.run(['powershell', '-NoProfile', '-Command',
                        '[Console]::OutputEncoding = [Text.Encoding]::UTF8; '
                        'Get-CimInstance Win32_Process | ForEach-Object { $_.CommandLine }'],
                       capture_output=True, text=True, encoding='utf-8', errors='replace')
    return spelt(r.stdout) if r.returncode == 0 and r.stdout.strip() else None


def spelt(text):
    return re.sub(r'/+', '/', text.replace('\\', '/')).lower()


def named(folder, tree, commands):
    """Whether a running program's command line names the folder, in full or as seen from its checkout."""
    inside = re.escape(spelt(os.path.relpath(folder, tree)))
    return re.search(inside + r'(?![\w.-])', commands) is not None


def remove(folder):
    """Removes a folder without following links. False if a program has something in it open: then all of it stays."""
    going = folder + GOING
    try:
        os.rename(folder, going)        # Windows refuses while a file in it is open
    except OSError:
        return False
    try:
        clear(going)
    except OSError:
        pass                            # finish() takes the rest away in a later run
    return True


def clear(folder):
    for e in list(os.scandir(folder)):
        st = os.lstat(e.path)
        if stat.S_ISDIR(st.st_mode) and not is_link(st):
            clear(e.path)
            continue
        if getattr(st, 'st_file_attributes', 0) & stat.FILE_ATTRIBUTE_DIRECTORY:
            os.rmdir(e.path)            # a junction: the link goes, the folder it leads to stays
            continue
        if not st.st_mode & stat.S_IWRITE and st.st_nlink == 1:
            os.chmod(e.path, stat.S_IWRITE)
        os.remove(e.path)
    os.rmdir(folder)


# --- the discs ------------------------------------------------------------------------------------

def record(disc, files):
    """tools/mkdisc.py calls this for each disc it made: disc its folder, files the folder of changed files."""
    try:
        trees = disk_cap.worktrees()
    except subprocess.CalledProcessError:
        return                          # tools copied out of the repository
    tree = next((t for t in trees if norm(os.path.dirname(disc)) == norm(os.path.join(t, 'build'))), None)
    if not tree or not os.path.basename(disc).startswith('disc_'):
        return
    st = os.stat(os.path.join(disc, 'track01.bin'))
    own = norm(os.path.dirname(files)) == norm(os.path.join(tree, 'build')) and \
        os.path.basename(os.path.abspath(files)).startswith('cce_files_')
    made = {'tree': tree, 'disc': os.path.abspath(disc), 'files': os.path.abspath(files) if own else None,
            'size': st.st_size, 'mtime': st.st_mtime, 'time': time.time()}
    folder = os.path.join(trees[0], 'build', 'made_discs')
    os.makedirs(folder, exist_ok=True)
    path = os.path.join(folder, hashlib.sha1(norm(disc).encode()).hexdigest()[:16] + '.json')
    with open(f'{path}.{os.getpid()}', 'w', encoding='utf-8') as f:
        json.dump(made, f)
    os.replace(f'{path}.{os.getpid()}', path)


def made_discs(main_tree):
    """(record file, what it says) of every disc a build recorded."""
    folder = os.path.join(main_tree, 'build', 'made_discs')
    for name in sorted(os.listdir(folder)) if os.path.isdir(folder) else ():
        if name.endswith('.json'):
            try:
                with open(os.path.join(folder, name), encoding='utf-8') as f:
                    made = json.load(f)
            except (OSError, ValueError):
                continue                # another build's run took it away, or is writing it
            yield os.path.join(folder, name), made


def as_made(made):
    """Why a recorded disc isn't the one that was recorded, or None."""
    try:
        st = os.stat(os.path.join(made['disc'], 'track01.bin'))
        names = os.listdir(made['disc'])
    except OSError:
        return 'its data track is gone'
    if (st.st_size, st.st_mtime) != (made['size'], made['mtime']):
        return 'its data track was changed'
    if not all(DISC_FILES.match(n) for n in names):
        return 'it holds files that no disc build makes'
    return None


# --- what tools/cached.py keeps -------------------------------------------------------------------

def step_files(main_tree, now):
    """[(path, bytes, why)] of the files under build/steps that can go: tools/cached.py touches a record and its
    contents at every use. Nothing written or used in the last BUSY_HOURS goes: a build may be about to name it."""
    top = os.path.join(main_tree, 'build', 'steps')
    blobs, records = {}, []
    for folder in (e for e, st in listed(top) if stat.S_ISDIR(st.st_mode) and not is_link(st)):
        for e, st in listed(folder.path):
            if folder.name == 'blobs':
                blobs[e.name] = (e.path, st.st_size, st.st_mtime)
            elif e.name.endswith('.json'):
                try:
                    with open(e.path, encoding='utf-8') as f:
                        names = set(json.load(f)['outputs'].values())
                except FileNotFoundError:
                    continue
                except (OSError, ValueError, KeyError):
                    return []           # what it names isn't known, so nothing goes this time
                records.append((st.st_mtime, e.path, st.st_size, names))
    records.sort(reverse=True)          # used last first
    go, kept, total = [], set(), 0
    for used, path, size, names in records:
        new = size + sum(blobs[n][1] for n in names - kept if n in blobs)
        idle = now - used
        if idle > STEP_DAYS * DAY:
            go.append((path, size, f'a build step\'s record, unused for {idle / DAY:.1f} days'))
        elif total + new > STEPS_GB * GB and idle > BUSY_HOURS * HOUR:
            go.append((path, size, f'the kept build steps are over {STEPS_GB} GB and it was unused longest'))
        else:
            total += new
            kept |= names
    for name, (path, size, used) in blobs.items():
        if name not in kept and now - used > BUSY_HOURS * HOUR:
            go.append((path, size, 'no build step names it any more'))
    return go


# --- a run ----------------------------------------------------------------------------------------

def plan(trees, now):
    """([(folder, its checkout, bytes, why it goes)], [(folder, bytes, why it stays)])"""
    go, stay, scratch = [], [], []
    for tree in trees:
        top = os.path.join(tree, 'build', 'scratch')
        for e, st in listed(top):
            if is_link(st) or not stat.S_ISDIR(st.st_mode) or e.name.endswith(GOING):
                continue
            size, last, why = look(e.path)
            if why:
                stay.append((e.path, size, why))
            else:
                scratch.append((last, e.path, tree, size))
    total = sum(s[3] for s in scratch)
    for last, path, tree, size in sorted(scratch):
        idle = now - last
        if idle > SCRATCH_DAYS * DAY:
            go.append((path, tree, size, f'a test\'s output, idle for {idle / DAY:.1f} days'))
        elif total > SCRATCH_GB * GB and idle > BUSY_HOURS * HOUR:
            go.append((path, tree, size, f'the scratch folders are over {SCRATCH_GB} GB and it was idle longest'))
        else:
            continue
        total -= size
    for path, made in made_discs(trees[0]):
        if not os.path.isdir(made['disc']) or norm(made['tree']) not in map(norm, trees):
            continue
        if now - made['time'] < DISC_DAYS * DAY:
            continue
        size, _, why = look(made['disc'])
        why = why or as_made(made)
        if why:
            stay.append((made['disc'], size, why))
            continue
        reason = f'a named disc, built {(now - made["time"]) / DAY:.1f} days ago'
        go.append((made['disc'], made['tree'], size, reason))
        files = made['files']
        if files and os.path.isdir(files):
            size, last, why = look(files)
            if why or last > made['time'] + 60:
                stay.append((files, size, why or 'written to after its disc was made'))
            else:
                go.append((files, made['tree'], size, 'the files of ' + os.path.basename(made['disc'])))
    return go, stay


def sweep(trees, dry, now=None, commands=None):
    """Clears; returns (what went or would go, what stays and why)."""
    now = now or time.time()
    if not dry:
        finish(trees)
    go, stay = plan(trees, now)
    if go and commands is None:
        commands = running()
    gone = []
    for path, tree, size, reason in go:
        if commands is None:
            stay.append((path, size, 'the running programs can\'t be listed'))
        elif named(path, tree, commands):
            stay.append((path, size, 'a running program names it'))
        elif not dry and not remove(path):
            stay.append((path, size, 'a program has a file in it open'))
        else:
            gone.append((path, size, reason))
    for path, size, reason in step_files(trees[0], now):
        if not dry:
            try:
                os.remove(path)
            except OSError:
                continue                # open in a build, or gone already
        gone.append((path, size, reason))
    if gone and not dry:
        with open(os.path.join(trees[0], 'build', 'housekeep.log'), 'a', encoding='utf-8') as f:
            for path, size, reason in gone:
                f.write(f'{time.strftime("%Y-%m-%d %H:%M")} removed {path} ({size / 1e6:.0f} MB): {reason}\n')
    return gone, stay


def finish(trees):
    """Finishes removals that were cut short, and takes away the records of discs that are gone."""
    for tree in trees:
        for top in (os.path.join(tree, 'build'), os.path.join(tree, 'build', 'scratch')):
            for e, st in listed(top):
                if e.name.endswith(GOING) and not is_link(st):
                    try:
                        clear(e.path)
                    except OSError:
                        pass            # the next run tries again
    for path, made in list(made_discs(trees[0])):
        if not os.path.isdir(made['disc']):
            try:
                os.remove(path)
            except OSError:
                pass                    # another build's run did


def due(main_tree):
    stamp = os.path.join(main_tree, 'build', 'housekeep.last')
    try:
        if 0 <= time.time() - os.path.getmtime(stamp) < DUE_S:
            return False
    except OSError:
        pass
    os.makedirs(os.path.dirname(stamp), exist_ok=True)
    with open(stamp, 'w'):
        pass
    return True


def main():
    try:
        clean()
    except Exception as e:
        if '--if-due' not in sys.argv:
            raise
        print(f'housekeep: cleared nothing more, the build goes on: {type(e).__name__}: {e}')


def clean():
    p = argparse.ArgumentParser(description='Clears what builds and tests leave behind')
    p.add_argument('--dry-run', action='store_true')
    p.add_argument('--if-due', action='store_true')
    args = p.parse_args()
    trees = [t for t in disk_cap.worktrees() if os.path.isdir(t)]
    if args.if_due and not due(trees[0]):
        return
    on = os.path.exists(os.path.join(trees[0], 'build', 'housekeep.on'))
    dry = args.dry_run or not on
    gone, stay = sweep(trees, dry)
    if gone:
        print(f'housekeep: {"would remove" if dry else "removed"} {sum(g[1] for g in gone) / GB:.2f} GB'
              + ('' if on else ' (switched off: no build/housekeep.on in the main folder)'))
    if args.if_due:
        return
    for path, size, reason in gone:
        print(f'  {size / 1e6:7.0f} MB  {path}: {reason}')
    if stay:
        print('stays:')
    for path, size, reason in stay:
        print(f'  {size / 1e6:7.0f} MB  {path}: {reason}')
    if not gone and not stay:
        print('housekeep: nothing to clear')


if __name__ == '__main__':
    main()
