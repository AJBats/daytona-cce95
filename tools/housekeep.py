"""Clears what builds and tests leave behind, so that Daytona's size stays level (docs/disk.md). It runs by itself.

    housekeep.py              clears what the rules below allow, in every checkout, and lists the rest
    housekeep.py --dry-run    says what would go, clears nothing
    housekeep.py --if-due     starts a run in the background if the last was over an hour ago: make disc and
                              tools/disk_cap.py --check do, so every build and every emulator start does
    housekeep.py done DIR...  a test is finished: its raw output goes now, whatever its age
    housekeep.py answered PATH... --result FILE
                              what these recordings of the Saturn were made for is answered, and FILE says how: they go now

Nothing is ever removed unless the main folder has a file build/housekeep.on: without it every run is a dry run.

What goes, in every checkout's build/ and wherever in it a tool or a test put it:
  - Raw output: every file but the notes below. It goes IDLE_HOURS after the last write anywhere in its folder,
    build/NAME or build/scratch/NAME, a loose file straight under build/ after its own. TIGHT_HOURS when Daytona is
    over TIGHT_GB or the checkout over TIGHT_TREE_GB.
  - All of build/scratch/NAME but the scripts someone wrote (WRITTEN), SCRATCH_DAYS after its last write.
  - What tools/cached.py keeps in the main folder's build/steps, which any build can make again: a record unused for
    STEP_DAYS, the ones unused longest when all of it is over STEPS_GB, and the contents no record left names.

What stays:
  - PRODUCTS: what make writes and builds from, each checkout's build/disc among it, and Mednafen's homes with their saves. The main
    folder's build/proof too, the only copy of the memory the driving test starts from (MAIN_ONLY).
  - Notes (scripts, sources, logs, tables) of up to NOTE_MB each. Where a folder's notes are over NOTES_MB together only
    the scripts stay. Programs (.exe) stay too.
  - A folder with a file KEEP in it, first line `until 2027-01-31: why`. It holds HOLD_DAYS at most from when it was written,
    unless that line says it is Alan's; without a date UNDATED_DAYS.
  - Files and folders whose name starts with alan or user: theirs.
  - What the real Saturn showed, until `answered` says its question is: files listed in a FROM_SATURN.txt beside them
    (tools/hw.py lists what it saves), files and folders with the word hw or saturn in their name, and OBS's .mkv.
    Every build and emulator start in a checkout names those it still has, for whoever made them.
  - What was there before SINCE, when Alan switched this on: a folder made before it with all it holds, and any file.
  - A folder that a running program names, or that holds a git checkout, and a file that is open.
Other checkouts are in use meanwhile: a file that goes between being listed and being looked at is passed over, a folder
that can't be read stays. Links are taken away without touching what they lead to: a disc's audio tracks are hard links
to the rips, a checkout's folders junctions. Each removal is written to build/housekeep.log in the main folder.
"""
import argparse
import json
import os
import re
import stat
import subprocess
import sys
import time
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disk_cap  # noqa: E402
from disk_cap import GB, REPARSE, norm  # noqa: E402

IDLE_HOURS = 12
TIGHT_HOURS = 3
TIGHT_GB = disk_cap.WARN_GB
TIGHT_TREE_GB = 2
SCRATCH_DAYS = 3
HOLD_DAYS = 14
UNDATED_DAYS = 7
NOTE_MB = 1
NOTES_MB = 20
STEP_DAYS = 14
STEPS_GB = 1
BUSY_HOURS = 2          # what tools/cached.py used within these hours stays
DUE_S = 3600
HOUR = 3600
DAY = 24 * HOUR
SINCE = time.mktime((2026, 12, 25, 19, 0, 0, 0, 0, -1))
GOING = '.housekeep-del'
PRODUCTS = set('art attract backup bot bot_lines cache cce_files crash disc ending ground hoods main made_discs menu menu_title '
               'name onprime race release result2p scratch sound steps stickviz tuning vdp1x video'.split())
MAIN_ONLY = {'proof'}         # the main checkout's stays, a worktree's is its test's output
SCRIPTS = set('.py .sh .ps1 .bat .c .h .ld .md .patch .diff .mbox .bundle .exe .dll'.split())
WRITTEN = set('.py .sh .ps1 .bat .md .patch .diff .mbox .bundle'.split())      # small, and perhaps in no commit
NOTES = SCRIPTS | set('.s .inc .txt .log .csv .json .jsonl .html .sha1'.split())
THEIRS = re.compile(r'(alan|user)', re.I)
SATURN = re.compile(r'(?<![a-z])(hw|saturn)(?![a-z])|\.mkv$', re.I)
SATURN_LIST = 'FROM_SATURN.txt'
WAITING = 'housekeep.saturn.json'         # in the main folder's build: a checkout's recordings with no answer yet


def saturn_in(folder):
    """A test of a name in the folder: whether the real Saturn showed it."""
    try:
        with open(os.path.join(folder, SATURN_LIST), encoding='utf-8', errors='replace') as f:
            listed_there = {SATURN_LIST, *f.read().splitlines()}
    except FileNotFoundError:
        listed_there = ()
    return lambda name: bool(SATURN.search(name) or name in listed_there)


def valued(folder):
    """A test of a name in the folder: whether it is someone's own or from the real Saturn, and never goes by itself."""
    saturn = saturn_in(folder)
    return lambda name: bool(THEIRS.match(name)) or saturn(name)


def recordings(path, inside=False):
    """[(path, stat)] of what the Saturn showed in a folder, or the file itself: all of it but notes when inside such a
    folder. Nothing of someone's own."""
    if THEIRS.match(os.path.basename(path)):
        return []
    inside = inside or saturn_in(os.path.dirname(path))(os.path.basename(path))
    st = os.lstat(path)
    if is_link(st):
        return []
    if not stat.S_ISDIR(st.st_mode):
        return [(path, st)] if inside and not is_note(path, st, NOTES) else []
    return [r for e, _ in listed(path) for r in recordings(e.path, inside)]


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


def born(st):
    return getattr(st, 'st_birthtime', st.st_ctime)


def held(top, now):
    """Why a KEEP file holds a folder, or None."""
    path = os.path.join(top, 'KEEP')
    try:
        written = os.path.getmtime(path)
        with open(path, encoding='utf-8', errors='replace') as f:
            line = f.readline().strip()
    except FileNotFoundError:
        return None
    except OSError:
        return 'its KEEP can\'t be read'
    until = written + UNDATED_DAYS * DAY
    date = re.match(r'until (\d{4}-\d\d-\d\d)', line, re.I)
    if date:
        try:
            until = time.mktime(time.strptime(date[1], '%Y-%m-%d')) + DAY
        except (ValueError, OverflowError):
            pass
        else:
            if not re.search(r"\balan's\b", line, re.I):
                until = min(until, written + HOLD_DAYS * DAY)
    return f'its KEEP holds it until {time.strftime("%Y-%m-%d %H:%M", time.localtime(until))}: {line[:80]}' if now < until else None


class Unit:
    """A folder that is cleared as one: build/NAME or build/scratch/NAME."""

    def __init__(self, tree, path, now):
        self.tree, self.path = tree, path
        self.files, self.last, self.why, self.old = [], 0, held(path, now), False
        try:
            top = os.lstat(path)
            self.old = born(top) < SINCE or valued(os.path.dirname(path))(os.path.basename(path))
            self.last = top.st_mtime
            if not self.old:
                self.look()
        except OSError as e:
            self.why = f'it can\'t be read ({e.strerror})'

    def look(self):
        went = []                       # what goes while we look: a program is at work in there
        stack = [self.path]
        while stack:
            folder = stack.pop()
            stays = valued(folder)
            for e, st in listed(folder, lambda: went.append(1)):
                if e.name == '.git':
                    self.why = self.why or 'it holds a git checkout'
                if is_link(st):
                    continue
                if e.name != 'KEEP':
                    self.last = max(self.last, st.st_mtime)
                if stays(e.name):
                    self.theirs = True
                    continue
                if stat.S_ISDIR(st.st_mode):
                    stack.append(e.path)
                else:
                    self.files.append((e.path, st))
        if went:
            self.last = time.time()

    theirs = False

    def raw(self):
        """[(path, stat)] of its files that aren't notes and that were made since SINCE."""
        notes = [(p, st) for p, st in self.files if is_note(p, st, NOTES)]
        kinds = NOTES if sum(st.st_size for _, st in notes) <= NOTES_MB * 1e6 else SCRIPTS
        return [(p, st) for p, st in self.files if not is_note(p, st, kinds) and may_go(st)]

    def unwritten(self):
        """[(path, stat)] of its files but the scripts, made since SINCE."""
        return [(p, st) for p, st in self.files if not is_note(p, st, WRITTEN) and may_go(st)]


def is_note(path, st, kinds):
    name = os.path.basename(path)
    kind = os.path.splitext(name)[1].lower()
    if name in ('KEEP', 'PATCHED.txt'):         # the second is tools/apply_patches.py's, beside its files
        return name == 'KEEP'
    return kind in kinds and (st.st_size <= NOTE_MB * 1e6 or kind in ('.exe', '.dll'))


def may_go(st):
    """Whether it was made since SINCE, or has another name that stays (a disc's audio tracks)."""
    return born(st) >= SINCE or st.st_nlink > 1


def own_size(files):
    return sum(st.st_size for _, st in files if st.st_nlink == 1)


def running():
    """The running programs' command lines, a NUL after each, spelt as spelt() does, or None if they can't be read."""
    r = subprocess.run(['powershell', '-NoProfile', '-Command',
                        '[Console]::OutputEncoding = [Text.Encoding]::UTF8; '
                        'Get-CimInstance Win32_Process | ForEach-Object { $_.CommandLine + [char]0 }'],
                       capture_output=True, text=True, encoding='utf-8', errors='replace')
    return spelt(r.stdout) if r.returncode == 0 and r.stdout.strip() else None


def spelt(text):
    return re.sub(r'/+', '/', text.replace('\\', '/')).lower()


def named(folder, tree, commands):
    """Whether a running program names the folder, in full or as seen from its checkout. One that names another
    worktree, and not this one, means that worktree's folder; the main checkout's tools serve them all."""
    inside = re.compile(re.escape(spelt(os.path.relpath(folder, tree))) + r'(?![\w.-])')
    mine = spelt(os.path.basename(tree))
    for line in commands.split('\0'):
        if inside.search(line):
            others = set(re.findall(r'/(daytonadecompv2-[\w.-]+)', line))
            if not others or mine in others:
                return True
    return False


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

def unit_paths(tree):
    """The folders of a checkout that are cleared as one."""
    build = os.path.join(tree, 'build')
    stay = PRODUCTS | MAIN_ONLY if os.path.isdir(os.path.join(tree, '.git')) else PRODUCTS    # a worktree's is a file
    out = []
    for top in (build, os.path.join(build, 'scratch')):
        for e, st in listed(top):
            if is_link(st) or not stat.S_ISDIR(st.st_mode) or e.name.endswith(GOING):
                continue
            if top == build and (e.name in stay or e.name.startswith('mednafen_')):
                continue
            out.append(e.path)
    return out


def loose(tree, now, idle_hours):
    """[(path, stat)] of the raw files straight under a checkout's build/ and build/scratch/ that can go."""
    out = []
    for top in (os.path.join(tree, 'build'), os.path.join(tree, 'build', 'scratch')):
        stays = valued(top)
        for e, st in listed(top):
            if (stat.S_ISREG(st.st_mode) and not is_link(st) and not is_note(e.path, st, NOTES) and st.st_nlink == 1 and
                    may_go(st) and now - st.st_mtime > idle_hours * HOUR and not e.name.startswith('housekeep.') and
                    not stays(e.name)):
                out.append((e.path, st))
    return out


def hours_of(tree, state):
    """How long raw output in a checkout may lie idle, by what tools/disk_cap.py counted."""
    tight = state and (state['total'] >= TIGHT_GB * GB or disk_cap.own_use(state, tree) >= TIGHT_TREE_GB)
    return TIGHT_HOURS if tight else IDLE_HOURS


def drop_files(files):
    """Removes files; returns those that went. One that is open stays."""
    gone = []
    for path, st in files:
        try:
            if not st.st_mode & stat.S_IWRITE and st.st_nlink == 1:
                os.chmod(path, stat.S_IWRITE)
            os.remove(path)
            gone.append((path, st))
        except OSError:
            pass
    return gone


def prune(folder):
    """Removes the folders in it that are empty, and itself if it is."""
    for e, st in listed(folder):
        if stat.S_ISDIR(st.st_mode) and not is_link(st):
            prune(e.path)
    try:
        os.rmdir(folder)
    except OSError:
        pass


def sweep(trees, dry, now=None, commands=None, state=None):
    """Clears; returns (what went or would go, what stays and why), each [(path, bytes, why)].
    state: what tools/disk_cap.py counted, for the tight limits."""
    now = now or time.time()
    gone, stay = [], []
    if not dry:
        finish(trees)
    if commands is None:
        commands = running()
    for tree in trees:
        # the main folder is held to the total alone: most of what it holds is older than SINCE
        hours = hours_of(None if tree is trees[0] else tree, state)
        with ThreadPoolExecutor(4) as pool:
            tops = [(tree, p) for p in unit_paths(tree)]
            looked = list(pool.map(lambda a: Unit(*a, now), tops))
        for u in looked:
            idle = (now - u.last) / HOUR
            if u.old or not u.files or idle <= hours:
                continue
            scratch = norm(os.path.dirname(u.path)) == norm(os.path.join(tree, 'build', 'scratch'))
            finished = scratch and idle > SCRATCH_DAYS * 24
            files = u.unwritten() if finished else u.raw()
            whole = finished and len(files) == len(u.files) and not u.theirs
            if not files:
                continue
            why = u.why or (None if commands else 'the running programs can\'t be listed') or \
                ('a running program names it' if named(u.path, tree, commands) else None)
            if why:
                stay.append((u.path, own_size(files), why))
                continue
            reason = f'{"a finished test" if finished else "raw output"}, idle for {idle:.0f} hours'
            if whole and not dry:
                if not remove(u.path):
                    stay.append((u.path, own_size(files), 'a program has a file in it open'))
                    continue
            elif not dry:
                files = drop_files(files)
                prune(u.path)
            if files:
                gone.append((u.path, own_size(files), f'{len(files)} files, {reason}'))
        files = loose(tree, now, hours)
        if commands is None:
            files = []
        files = [f for f in files if not named(f[0], tree, commands)]
        for path, st in files if dry else drop_files(files):
            gone.append((path, st.st_size, 'raw output'))
    for path, size, reason in step_files(trees[0], now):
        if not dry:
            try:
                os.remove(path)
            except OSError:
                continue                # open in a build, or gone already
        gone.append((path, size, reason))
    if not dry:
        log(trees[0], gone)
        note_waiting(trees)
    return gone, stay


def log(main_tree, gone):
    os.makedirs(os.path.join(main_tree, 'build'), exist_ok=True)
    with open(os.path.join(main_tree, 'build', 'housekeep.log'), 'a', encoding='utf-8') as f:
        for path, size, reason in gone:
            f.write(f'{time.strftime("%Y-%m-%d %H:%M")} removed {path} ({size / 1e6:.0f} MB): {reason}\n')
        f.write(f'{time.strftime("%Y-%m-%d %H:%M")} a run ended, {sum(g[1] for g in gone) / GB:.2f} GB removed\n')


def finish(trees):
    """Finishes removals that were cut short."""
    for tree in trees:
        for top in (os.path.join(tree, 'build'), os.path.join(tree, 'build', 'scratch')):
            for e, st in listed(top):
                if e.name.endswith(GOING) and not is_link(st):
                    try:
                        clear(e.path)
                    except OSError:
                        pass            # the next run tries again


def done(folders, trees, dry):
    """A test is finished: its raw output goes now. A KEEP, an open file and the rules for notes hold as ever."""
    gone, commands = [], running()
    for folder in map(os.path.abspath, folders):
        tree = next((t for t in trees if disk_cap.inside(folder, os.path.join(t, 'build'))), None)
        rel = os.path.relpath(folder, os.path.join(tree, 'build')).split(os.sep) if tree else []
        if not tree or rel == ['scratch'] or rel[0] in PRODUCTS - {'scratch'} or rel[0].startswith('mednafen_'):
            print(f'housekeep: {folder} is no test\'s folder under a checkout\'s build/, left alone')
            continue
        now = time.time()
        u = Unit(tree, folder, now)
        parent = os.path.join(tree, 'build', *rel[:2 if rel[0] == 'scratch' else 1])
        why = u.why or held(parent, now) or ('it is older than the rules, someone\'s own or the Saturn\'s' if u.old else None) or \
            (None if commands else 'the running programs can\'t be listed') or \
            ('a running program names it' if named(folder, tree, commands) else None)
        if why:
            print(f'housekeep: {folder} stays: {why}')
            continue
        files = u.raw() if dry else drop_files(u.raw())
        if not dry:
            prune(folder)
        gone.append((folder, own_size(files), f'{len(files)} files, the test is done'))
    if gone and not dry:
        log(trees[0], gone)
    return gone


def answered(paths, trees, result, dry):
    """What recordings of the Saturn were made for is answered: they go now. A KEEP or a program using them holds them."""
    gone, commands = [], running()
    if not os.path.isfile(result) or not os.path.getsize(result) or \
            any(disk_cap.inside(os.path.abspath(result), os.path.join(t, 'build')) for t in trees):
        print(f'housekeep: {result} holds no answer that lasts: write it in docs/ or OPEN_ISSUES.md first')
        return gone
    for path in map(os.path.abspath, paths):
        tree = next((t for t in trees if disk_cap.inside(path, os.path.join(t, 'build'))), None)
        rel = os.path.relpath(path, os.path.join(tree, 'build')).split(os.sep) if tree else ['.']
        if rel in (['.'], ['scratch']) or rel[0] in PRODUCTS - {'scratch'} or rel[0].startswith('mednafen_') or \
                any(THEIRS.match(r) for r in rel) or not os.path.exists(path):
            print(f'housekeep: {path} is no recording in a test\'s folder under a checkout\'s build/, left alone')
            continue
        above = [os.path.join(tree, 'build', *rel[:n + 1]) for n in range(len(rel))]
        why = next(filter(None, (held(a, time.time()) for a in above)), None) or \
            (None if commands else 'the running programs can\'t be listed') or \
            ('a running program names it' if any(named(a, tree, commands) for a in above if a != os.path.join(
                tree, 'build', 'scratch')) else None)
        if why:
            print(f'housekeep: {path} stays: {why}')
            continue
        files = recordings(path, any(saturn_in(os.path.dirname(a))(os.path.basename(a)) for a in above[:-1]))
        if not dry:
            files = drop_files(files)
            for folder in {os.path.dirname(p) for p, _ in files}:
                unlist(folder)
            if os.path.isdir(path):
                prune(path)
        gone.append((path, own_size(files), f'{len(files)} files, answered in {result}'))
    if gone and not dry:
        log(trees[0], gone)
    return gone


def unlist(folder):
    """Takes the names of files that have gone out of its FROM_SATURN.txt."""
    path = os.path.join(folder, SATURN_LIST)
    if os.path.exists(path):
        with open(path, encoding='utf-8') as f:
            left = [n for n in f.read().splitlines() if os.path.exists(os.path.join(folder, n))]
        if left:
            with open(path, 'w', encoding='utf-8') as f:
                f.write('\n'.join(left) + '\n')
        else:
            os.remove(path)


def note_waiting(trees):
    """Writes down, for each checkout, the recordings of the Saturn made since SINCE that have no answer yet."""
    waiting = {}
    for tree in trees:
        for top in (os.path.join(tree, 'build'), os.path.join(tree, 'build', 'scratch')):
            for e, _ in listed(top):
                if top.endswith('build') and (e.name in PRODUCTS or e.name.startswith(('mednafen_', 'housekeep.'))):
                    continue
                try:
                    found = [(p, st) for p, st in recordings(e.path) if born(st) >= SINCE]
                except OSError:
                    continue
                if found:
                    waiting.setdefault(norm(tree), []).append((e.path, own_size(found), max(st.st_mtime for _, st in found)))
    path = os.path.join(trees[0], 'build', WAITING)
    with open(f'{path}.{os.getpid()}', 'w', encoding='utf-8') as f:
        json.dump(waiting, f)
    os.replace(f'{path}.{os.getpid()}', path)


def tell_waiting(trees):
    """Says which recordings this checkout has with no answer yet, those of the last day aside."""
    try:
        with open(os.path.join(trees[0], 'build', WAITING), encoding='utf-8') as f:
            mine = json.load(f).get(norm(disk_cap.REPO), [])
    except (OSError, ValueError):
        return
    for path, size, last in mine:
        if time.time() - last > DAY and os.path.exists(path):
            print(f'housekeep: {path} has recordings of the Saturn ({size / 1e6:.0f} MB) with no answer yet. Is their question '
                  f'answered? Write the result in docs/, then: tools/housekeep.py answered {path} --result docs/FILE.md')


def due(main_tree):
    stamp = os.path.join(main_tree, 'build', 'housekeep.swept')
    try:
        if 0 <= time.time() - os.path.getmtime(stamp) < DUE_S:
            return False
    except OSError:
        pass
    os.makedirs(os.path.dirname(stamp), exist_ok=True)
    with open(stamp, 'w'):
        pass
    return True


def switched_on(main_tree):
    return os.path.exists(os.path.join(main_tree, 'build', 'housekeep.on'))


def start_if_due(trees):
    """Starts a run in a process of its own, that nobody waits for, if one is due. Never stops its caller."""
    try:
        if switched_on(trees[0]) and due(trees[0]):
            # at normal priority: below it, a PC full of builds and tests never lets it run
            subprocess.Popen([sys.executable, os.path.abspath(__file__)], stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL,
                             stderr=subprocess.DEVNULL, creationflags=getattr(subprocess, 'CREATE_NO_WINDOW', 0))
    except OSError:
        pass
    tell_waiting(trees)


def main():
    try:
        clean()
    except Exception as e:
        if '--if-due' not in sys.argv:
            raise
        print(f'housekeep: cleared nothing, the build goes on: {type(e).__name__}: {e}')


def clean():
    p = argparse.ArgumentParser(description='Clears what builds and tests leave behind')
    p.add_argument('what', nargs='*', metavar='done|answered PATH',
                   help='clear now: the raw output of these finished tests, or these answered recordings of the Saturn')
    p.add_argument('--result', help='with answered: the file that says what the recordings showed')
    p.add_argument('--dry-run', action='store_true')
    p.add_argument('--if-due', action='store_true')
    args = p.parse_args()
    if args.what and (args.what[0] not in ('done', 'answered') or len(args.what) < 2 or
                      (args.what[0] == 'answered') != bool(args.result)):
        p.error('say done DIR, or answered PATH --result FILE')
    trees = [t for t in disk_cap.worktrees() if os.path.isdir(t)]
    if args.if_due:
        return start_if_due(trees)
    on = switched_on(trees[0])
    dry = args.dry_run or not on
    if args.result:
        gone, stay = answered(args.what[1:], trees, args.result, dry), []
    elif args.what:
        gone, stay = done(args.what[1:], trees, dry), []
    else:
        state = disk_cap.fresh(trees, os.path.join(trees[0], 'build', 'disk_cap.json'))
        gone, stay = sweep(trees, dry, state=state)
    if gone:
        print(f'housekeep: {"would remove" if dry else "removed"} {sum(g[1] for g in gone) / GB:.2f} GB'
              + ('' if on else ' (switched off: no build/housekeep.on in the main folder)'))
    for path, size, reason in gone:
        print(f'  {size / 1e6:7.0f} MB  {path}: {reason}')
    if stay:
        print('stays:')
    for path, size, reason in stay:
        print(f'  {size / 1e6:7.0f} MB  {path}: {reason}')
    if not gone and not stay and not args.what:
        print('housekeep: nothing to clear')


if __name__ == '__main__':
    main()
