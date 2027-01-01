"""Runs make's long goals on Prime, the testing PC, and puts what they make in this checkout as if they had run here (docs/prime.md).

usage: onprime_make.py GOAL ... [NAME=VALUE ...]       make disc, check, test, driving-test and moved call it by themselves (GNUmakefile)

What goes there: this checkout's files as they are now, committed or not; what they are built with (Python and its packages, the
compiler, make, git), packed once and kept by Prime; the data tracks of both games; what slow steps made before (tools/cached.py).
The audio tracks stay here: there, files that hold their sizes stand in, and the disc that comes back gets links to the real ones, as
tools/mkdisc.py makes them. check and test build the disc there first, so they never look at an older one.

ONPRIME=here builds on this PC instead, only when Alan has said yes to that. It ends with make's exit code, or with 75 when
Prime gave no result: then nothing was built and nothing here has changed.
"""
import json
import os
import re
import shutil
import subprocess
import sys
import time
import zipfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import onprime  # noqa: E402
from cached import CACHE, PROGRAMS, main_checkout  # noqa: E402
from mkdisc import link  # noqa: E402

ROOT = onprime.ROOT
MAIN = main_checkout()
KIT = os.path.join(MAIN, 'build', 'onprime')        # what is packed once, for every worktree
BASE = '9be9283'                # the history up to here is packed once; a job brings only what is newer
THERE = 'onprime_make_there.py'
DISCS = 'external_resources'
CUES = ('Daytona USA - Circuit Edition (Japan)', 'Daytona USA (USA)')
SETTINGS = ('MUSIC', 'PROBE', 'STAFF_ROLL', 'AUTOTEST', 'BOT', 'CRASH_TEST', 'TRACE', 'REPLAY', 'FULL', 'ARCADE', 'COURSE_LISTS',
            'TUNING', 'VDP1X_CFLAGS', 'VX_MARK_ALL', 'TURNED_QUADS', 'FILES', 'DISC_OUT', *PROGRAMS)
PACKAGES = ('numpy', 'numpy.libs', 'PIL', 'cv2', 'capstone')
NOT_LIB = {'test', 'idlelib', 'tkinter', 'turtledemo', 'ensurepip', 'site-packages', '__pycache__'}
NOT_GCC = re.compile(r'share/|.*/?(cc1plus|lto1|lto-wrapper|sh2eb-elf-(lto-dump|c\+\+|g\+\+|gcov.*|gfortran))\.exe$|.*/c\+\+/|.*libstdc\+\+\.a$')
GIT = ('mingw64/bin/git.exe', 'mingw64/bin/libintl-8.dll', 'mingw64/bin/libpcre2-8-0.dll', 'mingw64/bin/libiconv-2.dll',
       'mingw64/bin/libwinpthread-1.dll', 'mingw64/bin/zlib1.dll', 'usr/bin/sh.exe', 'usr/bin/msys-2.0.dll')
STEPS_KEPT = 2                  # of each slow step, how many of its latest results go along
LIMITS = {'places': 4, 'ram_mb': 4000, 'disk_mb': 2000, 'results_mb': 250}
BUILDS = {'disc', 'check', 'moved'}             # these go before every waiting test on Prime, which allows them 30 minutes


def fast(goals):
    return set(goals) <= BUILDS


def minutes(goals):
    return 30 if fast(goals) else 60


def git(*args, **how):
    return subprocess.run(['git', '-C', ROOT, *args], check=True, stdout=subprocess.PIPE, **how).stdout


def pack(path, files):
    """A zip without dates, so that the same files make the same one. files: {place in it: path}."""
    with zipfile.ZipFile(path, 'w', zipfile.ZIP_DEFLATED, compresslevel=1) as z:
        for to, p in sorted(files.items()):
            with open(p, 'rb') as f:
                z.writestr(zipfile.ZipInfo(to), f.read(), zipfile.ZIP_DEFLATED)


def tree(top, to, skip=lambda r: False):
    found = {}
    for d, dirs, names in os.walk(top):
        dirs[:] = [x for x in dirs if x != '__pycache__']
        for n in names:
            r = os.path.relpath(os.path.join(d, n), top).replace(os.sep, '/')
            if not skip(r):
                found[f'{to}/{r}'] = os.path.join(d, n)
    return found


def python_files():
    base, site = sys.base_prefix, os.path.join(ROOT, '.venv', 'Lib', 'site-packages')
    files = {f'python/{n}': os.path.join(base, n) for n in os.listdir(base)
             if n == 'python.exe' or n.endswith('.dll')}
    files.update(tree(os.path.join(base, 'DLLs'), 'python/DLLs'))
    files.update(tree(os.path.join(base, 'Lib'), 'python/Lib', lambda r: r.split('/')[0] in NOT_LIB))
    for n in os.listdir(site):
        if n in PACKAGES or re.match(r'(numpy|pillow|opencv\w*|capstone)-.*\.dist-info$', n):
            files.update(tree(os.path.join(site, n), f'venv/Lib/site-packages/{n}', lambda r: 'videoio_ffmpeg' in r))
    files['venv/Scripts/python.exe'] = os.path.join(ROOT, '.venv', 'Scripts', 'python.exe')
    return files


def tool_files():
    files = tree(os.path.join(ROOT, 'tools', 'sh-gcc'), 'sh-gcc', lambda r: bool(NOT_GCC.match(r)))
    found = shutil.which('git')
    top = os.path.dirname(found)
    while not os.path.exists(os.path.join(top, GIT[0])):
        if top == os.path.dirname(top):
            raise onprime.NotRun(f'{found} is not Git for Windows\'s')
        top = os.path.dirname(top)
    files.update({'bin/' + os.path.basename(n): os.path.join(top, n) for n in GIT})
    files['bin/make.exe'] = shutil.which('make')
    return files


def fonts(source):
    """The Windows fonts that the tools name: Prime has no Office, and another Windows' letters may differ."""
    named = set()
    for n, p in source.items():
        if re.match(r'tools/[^/]+\.py$', n):
            with open(p, encoding='utf-8') as f:
                named.update(re.findall(r'[\w-]+\.tt[fc]', f.read(), re.I))
    folder = os.path.join(os.environ.get('WINDIR', 'C:/Windows'), 'Fonts')
    return {n: os.path.join(folder, n) for n in sorted(named) if os.path.isfile(os.path.join(folder, n))}


def kit(name, files):
    """The zip of these files, packed again only when one of them has changed."""
    key = json.dumps(sorted((to, os.path.getsize(p), int(os.path.getmtime(p))) for to, p in files.items()))
    path, listing = os.path.join(KIT, name + '.zip'), os.path.join(KIT, name + '.json')
    if os.path.exists(path) and os.path.exists(listing):
        with open(listing) as f:
            if f.read() == key:
                return path
    print(f'onprime: packing {name} for Prime, once', flush=True)
    os.makedirs(KIT, exist_ok=True)
    mine = f'{path}.{os.getpid()}'
    pack(mine, files)
    os.replace(mine, path)
    with open(f'{listing}.{os.getpid()}', 'w') as f:
        f.write(key)
    os.replace(f'{listing}.{os.getpid()}', listing)
    return path


def history(folder):
    """git's objects: those up to BASE, packed once, and the newer ones."""
    base = os.path.join(KIT, f'history_{BASE}.pack')
    if not os.path.exists(base):
        os.makedirs(KIT, exist_ok=True)
        with open(f'{base}.{os.getpid()}', 'wb') as f:
            f.write(git('pack-objects', '--revs', '--stdout', '-q', input=f'{BASE}\n'.encode()))
        os.replace(f'{base}.{os.getpid()}', base)
    newer = os.path.join(folder, 'newer.pack')
    with open(newer, 'wb') as f:
        f.write(git('pack-objects', '--revs', '--stdout', '-q', input=f'HEAD\n^{BASE}\n'.encode()))
    return base, newer


def steps():
    """The latest results of each slow step, {place in the store: path}."""
    store, found = CACHE, {}
    for e in os.scandir(store) if os.path.isdir(store) else ():
        if e.name == 'blobs':
            continue
        records = sorted((r for r in os.scandir(e.path) if r.name.endswith('.json')), key=lambda r: -r.stat().st_mtime)
        for r in records[:STEPS_KEPT]:
            with open(r.path, encoding='utf-8') as f:
                blobs = {f'blobs/{d}': os.path.join(store, 'blobs', d) for d in json.load(f)['outputs'].values()}
            if all(map(os.path.isfile, blobs.values())):
                found.update(blobs)
                found[f'{e.name}/{r.name}'] = r.path
    return found


def first(rel):
    """A file of build/ that git hasn't got: this checkout's, or the main one's."""
    return next((p for p in (os.path.join(t, *rel.split('/')) for t in (ROOT, MAIN)) if os.path.isfile(p)), None)


def setting(name, value, source):
    """A setting as the build there gets it. One that names a program of ours takes the program along, and its labels."""
    if name in ('FILES', 'DISC_OUT') or not os.path.exists(os.path.join(ROOT, value)) or not re.search(r'[\\/]', value):
        return value
    place = onprime.rel(os.path.join(ROOT, value))
    if not place:
        raise onprime.NotRun(f'{name}: {value} is outside this checkout')
    folder = os.path.dirname(os.path.join(ROOT, value))
    if place.startswith('build/'):
        for n in os.listdir(folder):
            p = os.path.join(folder, n)
            if os.path.isfile(p) and os.path.getsize(p) < 8 << 20:
                source[f'{os.path.dirname(place)}/{n}'] = p
    return place


def sources(said):
    """This checkout's files as they are, what build/ must have before a build, and the settings."""
    names = git('ls-files', '-co', '--exclude-standard', '-z').decode().split('\0')
    source = {n: os.path.join(ROOT, n) for n in names if n and os.path.isfile(os.path.join(ROOT, n))}
    for rel in ('build/attract/dusa_cars.npz', 'build/attract/course_vis.npz', 'build/proof/kept.json'):
        if first(rel):
            source[rel] = first(rel)
    if 'build/attract/dusa_cars.npz' not in source:
        raise onprime.NotRun('no checkout here has build/attract/dusa_cars.npz')
    settings = {k: os.environ[k] for k in SETTINGS if os.environ.get(k)}
    settings.update(said)
    return source, {k: setting(k, v, source) for k, v in settings.items()}


def audio():
    """{track file: size}, of the audio tracks of both games."""
    sizes = {}
    for name in CUES:
        cue = os.path.join(ROOT, DISCS, name, name + '.cue')
        for p in onprime.tracks(cue)[2:]:
            sizes[f'{DISCS}/{name}/{os.path.basename(p)}'] = os.path.getsize(p)
    return sizes


def job(goals, said, folder):
    source, settings = sources(said)
    pack(os.path.join(folder, 'source.zip'), source)
    pack(os.path.join(folder, 'fonts.zip'), fonts(source))
    base, newer = history(folder)
    files = {'kit/python.zip': kit('python', python_files()), 'kit/tools.zip': kit('tools', tool_files()),
             'kit/fonts.zip': os.path.join(folder, 'fonts.zip'), 'kit/source.zip': os.path.join(folder, 'source.zip'),
             'kit/base.pack': base, 'kit/newer.pack': newer,
             THERE: os.path.join(ROOT, 'tools', THERE)}
    for name in CUES:
        cue = os.path.join(ROOT, DISCS, name, name + '.cue')
        for p in onprime.tracks(cue)[:2]:
            files[f'{DISCS}/{name}/{os.path.basename(p)}'] = p
    if settings.get('ARCADE'):
        files[f'{DISCS}/daytona.zip'] = os.path.join(ROOT, DISCS, 'daytona.zip')
    files.update({f'steps/{to}': p for to, p in steps().items()})
    if {'test', 'driving-test'} & set(goals):
        for n in ('ram', 'ram_rivals'):
            files.update(tree(os.path.join(MAIN, 'build', 'proof', n), f'proof/{n}'))
    how = {'goals': goals, 'settings': settings, 'said': list(said), 'commit': git('rev-parse', 'HEAD').decode().strip(),
           'audio': audio(), 'root': ROOT, 'places': LIMITS['places'],
           'autocrlf': subprocess.run(['git', '-C', ROOT, 'config', 'core.autocrlf'], capture_output=True, text=True).stdout.strip(),
           # the version on the crash screen says whether the emulator's folder is at the commit git names
           'mednafen': not git('status', '--porcelain', '--untracked-files=no', 'tools/mednafen').strip()}
    with open(os.path.join(folder, 'how.json'), 'w', encoding='utf-8') as f:
        json.dump(how, f, indent=1)
    files['how.json'] = os.path.join(folder, 'how.json')
    what = ' '.join(['make'] + goals + [f'{k}={v}' for k, v in said.items()])
    return {'project': 'daytona', 'name': 'make_' + goals[-1], 'reason': f'{os.path.basename(ROOT)}: {what}'[:150],
            **LIMITS, 'limit_s': minutes(goals) * 60, 'command': [THERE], **({'fast': True} if fast(goals) else {}),
            'files': [{'from': p, 'to': to} for to, p in sorted(files.items())]}


def place(path, to, when):
    os.makedirs(os.path.dirname(to), exist_ok=True)
    os.utime(path, (when, when))        # no younger than the source it is made from, which may have changed since
    os.replace(path, to)


def bring(out, sent):
    """Puts what came back in its place: how many files. Nothing, when Prime stopped the job before everything was handed back."""
    links = os.path.join(out, 'links.json')
    if not os.path.exists(links):
        return 0
    tops = (('steps/blobs', os.path.join(CACHE, 'blobs')), ('steps', CACHE),
            ('checkout', ROOT))         # a step's record after the files it names
    n = 0
    for top, here in tops:
        found = list(onprime.under(os.path.join(out, *top.split('/'))))
        for p in sorted(found, key=lambda p: p.endswith('.cue')):
            place(p, os.path.join(here, os.path.relpath(p, os.path.join(out, *top.split('/')))), time.time() if top != 'checkout' else sent)
            n += 1
    with open(links, encoding='utf-8') as f:
        for disc, track in json.load(f).items():
            link(os.path.join(ROOT, track), os.path.join(ROOT, disc))
    return n


def main():
    goals = ['disc' if a == 'all' else a for a in sys.argv[1:] if '=' not in a]
    if not goals or {'-h', '--help'} & set(goals):
        sys.exit(__doc__)
    said = dict(a.split('=', 1) for a in sys.argv[1:] if '=' in a)
    tools = [os.path.join(ROOT, 'tools', n) for n in ('housekeep.py', 'disk_cap.py')]      # the disk that fills is this PC's
    subprocess.run([sys.executable, tools[0], '--if-due'])
    full = subprocess.run([sys.executable, tools[1], '--check']).returncode
    if full:
        sys.exit(full)
    sent = time.time()
    sys.exit(onprime.delivered(' '.join(['make'] + sys.argv[1:]), lambda folder: job(goals, said, folder), minutes(goals),
                               lambda out: bring(out, sent)))


if __name__ == '__main__':
    main()
