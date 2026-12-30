"""Runs an emulator test on Prime, the testing PC, instead of here, and lays its results in this checkout as
if it had run here (docs/prime.md). The long tools do it by themselves: their last lines call

    onprime.run(main, places=2, ...)        what the command line asks for, on Prime; main() here when that isn't possible

and any other script of the checkout goes there with

    onprime.py [--places N] [--minutes N] [--ram MB] [--results MB] [--with PATH ...] SCRIPT [ARGS ...]

It runs here instead, and says why, when Prime is off, has no room for WAIT minutes or can't run the job, when the script lacked a
file there, and when an argument names a place outside this checkout to write to. A test that fails on Prime has failed: it doesn't run again here. The last
line says which PC ran it, and build/onprime.log keeps that line for every run.

In the environment: ONPRIME=no runs here without asking, ONPRIME=only never does, ONPRIME_WAIT=MINUTES another wait.
ONPRIME_LOG=FILE is another file for that line: the tests' own.

What is sent: the tools, src, the programs built (their labels), the bot's lines, the emulators, Mednafen's settings and BIOS,
and what the arguments name: a disc with all its tracks, a file, a folder. Prime keeps what it has been sent, by content, so
the audio tracks went there once and a new build is its track 1. A run there starts with an empty backup RAM (BOT_HOME names
a home to send). Prime's queue and its limits are in prime.py in its share, whose
place ~/.saturn-rig.json gives (tools/homerig.py), or PRIME_SHARE.
"""
import argparse
import glob
import json
import os
import re
import socket
import subprocess
import sys
import tempfile
import time
import zipfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import homerig  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
WAIT = 10                       # minutes in Prime's queue before the test runs here
LOG = os.environ.get('ONPRIME_LOG') or os.path.join(ROOT, 'build', 'onprime.log')
LOOK, MISSES = 5, 60            # seconds between looks for a result whose client stopped, and the looks in a row that may fail
CANNOT = {75: 'it had no room', 77: 'it had trouble of its own', 78: 'it refused the job'}
CODE = 'code.zip'
THERE = 'onprime_there.py'
HOME = 'build/mednafen_sent_home'
EMULATORS = ['tools/mednafen/mednafen_%s.exe' % n for n in ('gcc494', 'cart', 'ml', 'link', 'tr')] + \
            ['build/mednafen_%s.exe' % n for n in ('sat2', 'linksat')]
PROGRAMS = ('main', 'race', 'menu', 'name', 'backup', 'result2p', 'ending', 'tuning', 'sound', 'crash', 'trace', 'replay',
            'attract', 'vdp1x')
PATHS = ('RACE', 'MAIN', 'MENU', 'NAME_BIN', 'BACKUP_BIN', 'RESULT2P_BIN', 'ENDING_BIN', 'TUNING', 'CPU_MED_EXE',
         'LINK_MED_EXE', 'BOT_HOME')            # settings of the tools that name a file or a folder
WORDS = ('CPU_MED_SLOW', 'BOT_MDFN_ARGS', 'COURSE_LISTS')      # and the others
FOLDER_MB = 300                 # the largest folder an argument sends


class Here(Exception):
    """Why a test has to run on this PC."""


def rel(path):
    """path as the checkout has it (tools/x.py), or None when it lies outside."""
    try:
        r = os.path.relpath(os.path.abspath(path), ROOT).replace(os.sep, '/')
    except ValueError:                  # another drive
        return None
    return None if r == '..' or r.startswith('../') else r


def under(folder):
    for d, dirs, names in os.walk(folder):
        dirs[:] = [x for x in dirs if x not in ('__pycache__', 'ipc')]
        for n in names:
            yield os.path.join(d, n)


def tracks(cue):
    """A disc's files: the .cue and what it names."""
    with open(cue, encoding='utf-8', errors='replace') as f:
        return [cue] + [os.path.join(os.path.dirname(cue), n) for n in re.findall(r'FILE "([^"]+)"', f.read())]


class Parcel:
    """The files of a job, by their place there; a given file from outside the checkout goes to given/N/."""

    def __init__(self):
        self.files, self.changed, self.outside = {}, set(), {}

    def place(self, path):
        r = rel(path)
        if r:
            return r
        folder = os.path.dirname(os.path.abspath(path))
        return 'given/%d/%s' % (self.outside.setdefault(folder.lower(), len(self.outside)), os.path.basename(path))

    def give(self, path):
        """Sends what a path names, and gives its place there."""
        path = os.path.abspath(path)
        to = self.place(path)
        if os.path.isdir(path):
            found = list(under(path))
            if sum(os.path.getsize(p) for p in found) > FOLDER_MB * 1e6 and not any(p.endswith('.cue') for p in found):
                raise Here(f'{path} is a large folder')
            for p in found:
                self.add(p, to + '/' + os.path.relpath(p, path).replace(os.sep, '/'))
        elif path.lower().endswith('.cue'):
            for p in tracks(path):
                self.add(p, self.place(p))
        else:
            self.add(path, to)
        return to

    def add(self, path, to):
        self.files[to] = path
        if not to.endswith(('.exe', '.bin', '.cue')):
            self.changed.add(to)            # the test may write to it: a copy of its own


def is_path(arg):
    return not arg.startswith('-') and ('/' in arg or os.sep in arg or '.' in arg and os.path.exists(arg))


def argument(parcel, arg):
    """An argument as the job gets it, its files sent with it."""
    if arg.startswith('--') and '=' in arg:
        option, _, value = arg.partition('=')
        return option + '=' + argument(parcel, value)
    if not is_path(arg):
        return arg
    if os.path.exists(arg):
        r = rel(arg)
        if os.path.isdir(arg) and r is None and not any(p.endswith('.cue') for p in os.listdir(arg)):
            raise Here(f'{arg} is outside this checkout')      # to write to, more likely than to read
        if r == '.':
            return arg
        return parcel.give(arg)
    r = rel(arg)
    if r is None:
        raise Here(f'{arg} is outside this checkout')
    return r


def code(path):
    """The tools, the source and the small files the tools read, in one file: thousands would take the share a minute."""
    found = {}
    for top, skip in (('tools', ('mednafen', 'sh-gcc', 'ymir', 'mednafen_prebuilt', 'crash_dumps', '__pycache__')), ('src', ())):
        for d, dirs, names in os.walk(os.path.join(ROOT, top)):
            dirs[:] = [x for x in dirs if x not in skip]
            for n in names:
                found[rel(os.path.join(d, n))] = os.path.join(d, n)
    for n in PROGRAMS:
        for p in under(os.path.join(ROOT, 'build', n)):
            if p.endswith(('.elf', '.bin', '.json')) and os.path.getsize(p) < 4 << 20:
                found[rel(p)] = p
    for folder in ('build/bot_lines', 'build/bot/lines'):
        for p in under(os.path.join(ROOT, folder)):
            if p.endswith('.csv'):
                found[rel(p)] = p
    gcc = os.path.join(ROOT, 'tools', 'sh-gcc', 'bin')
    for n in os.listdir(gcc):
        if n.endswith('.dll') or n == 'sh2eb-elf-nm.exe':
            found['tools/sh-gcc/bin/' + n] = os.path.join(gcc, n)
    with zipfile.ZipFile(path, 'w', zipfile.ZIP_DEFLATED, compresslevel=1) as z:
        for to, p in sorted(found.items()):
            with open(p, 'rb') as f:                # no dates: the same files make the same zip, which Prime has already
                z.writestr(zipfile.ZipInfo(to), f.read(), zipfile.ZIP_DEFLATED)


def job(script, args, folder, places, minutes, ram, disk, results, extra=()):
    """prime.py's job for a script of the checkout. folder: where its zip can lie until it is sent."""
    parcel = Parcel()
    args = [argument(parcel, a) for a in args]
    for p in extra:
        for q in glob.glob(os.path.join(ROOT, p)):
            parcel.give(q)
    env = {k: os.environ[k] for k in WORDS if os.environ.get(k)}
    for k in PATHS:
        if os.environ.get(k):
            there = os.path.exists(os.environ[k])       # if not, a home the test makes itself
            if not there and not rel(os.environ[k]):
                raise Here(f'{k} names no file')
            env[k] = '{work}/' + (parcel.give if there else rel)(os.environ[k])
    for e in EMULATORS:
        if os.path.exists(os.path.join(ROOT, e)):
            parcel.add(os.path.join(ROOT, e), e)
    home = os.environ.get('MEDNAFEN_HOME') or os.path.expanduser('~/.mednafen')
    parcel.add(os.path.join(home, 'mednafen.cfg'), HOME + '/mednafen.cfg')
    for n in os.listdir(os.path.join(home, 'firmware')):
        parcel.add(os.path.join(home, 'firmware', n), f'{HOME}/firmware/{n}')
    if rel(script).split('/')[0] != 'tools':
        near = os.path.dirname(script)          # a script of its own, and the ones beside it that it may import
        for n in os.listdir(near):
            if n.endswith('.py'):
                parcel.add(os.path.join(near, n), rel(os.path.join(near, n)))
    code(os.path.join(folder, CODE))
    parcel.add(os.path.join(folder, CODE), CODE)
    parcel.add(os.path.join(ROOT, 'tools', THERE), THERE)
    parcel.changed -= {CODE, THERE}
    name = os.path.splitext(os.path.basename(script))[0]
    return {'project': 'daytona', 'name': name, 'reason': f'{os.path.basename(ROOT)}: {name} {" ".join(args)}'[:150],
            'places': places, 'ram_mb': ram * places, 'disk_mb': disk, 'results_mb': results, 'limit_s': int(minutes * 60),
            'command': [THERE, json.dumps({'env': env, 'root': ROOT}), rel(script)] + args,
            'files': [dict({'from': p, 'to': to}, **({'copy': True} if to in parcel.changed else {}))
                      for to, p in sorted(parcel.files.items())]}


def answers(share):
    """Whether Prime's PC answers at all: an open of a share that isn't there takes Windows half a minute."""
    host = re.match(r'\\\\([^\\]+)\\', share)
    if not host:
        return os.path.isdir(share)
    try:
        socket.create_connection((host.group(1), 445), timeout=3).close()
        return True
    except OSError:
        return False


def send(prime, path, out, wait, minutes):
    """prime.py's exit code for a job. When its client stops while the job goes on, the result is collected once it is there."""
    def ours():
        return os.path.exists(os.path.join(out, 'prime_result.json'))

    proc = subprocess.Popen([sys.executable, '-I', prime, 'run', path, '--out', out, '--wait-max', str(wait)],
                            stderr=subprocess.PIPE, text=True, errors='replace')
    job_id = None
    for line in proc.stderr:
        sys.stderr.write(line)
        sys.stderr.flush()
        found = re.search(r'\b[0-9a-f]{32}\b', line)
        job_id = found.group() if found else job_id
    code = proc.wait()
    if ours() or code in (75, 76, 78, 130):
        return code
    if not job_id:
        return 77                       # no result: whatever it says, the test hasn't failed
    note(f'the wait for job {job_id} stopped early, and its result is collected when it is there')
    until, missed = time.monotonic() + (wait + minutes) * 60, 0
    while time.monotonic() < until and missed < MISSES:
        r = subprocess.run([sys.executable, '-I', prime, 'collect', job_id, '--out', out], stderr=subprocess.PIPE, text=True,
                           errors='replace')
        if ours():
            return r.returncode
        missed = 0 if 'that job is' in r.stderr else missed + 1         # it still waits or runs
        time.sleep(LOOK)
    subprocess.run([sys.executable, '-I', prime, 'cancel', job_id])     # it is to run here instead
    return 77


def note(line):
    print('onprime: ' + line, flush=True)
    os.makedirs(os.path.dirname(LOG), exist_ok=True)
    with open(LOG, 'a', encoding='utf-8') as f:
        f.write(time.strftime('%Y-%m-%d %H:%M  ') + line + '\n')


def bring(out):
    """What the test made there, put in its place here: how many files."""
    tree, n = os.path.join(out, 'checkout'), 0
    for p in list(under(tree)):
        r = os.path.relpath(p, tree).replace(os.sep, '/')
        if not r.startswith(('build/', 'src/')):
            continue
        to = os.path.join(ROOT, *r.split('/'))
        os.makedirs(os.path.dirname(to), exist_ok=True)
        os.replace(p, to)
        n += 1
    return n


def there(script, args, **limits):
    """The script's exit code from Prime. Here, when it couldn't run there."""
    share = os.environ.get('PRIME_SHARE')
    if not share:
        try:
            share = homerig.setting('prime_share')
        except SystemExit as e:
            raise Here(e) from None
    prime = os.path.join(share, 'prime.py')
    if not answers(share):
        raise Here('Prime is off')
    if not os.path.exists(prime):
        raise Here('Prime\'s share does not open: is this PC signed in to it?')
    what = ' '.join([rel(script)] + args)
    wait = float(os.environ.get('ONPRIME_WAIT') or WAIT)
    with tempfile.TemporaryDirectory(prefix='onprime_') as folder:
        try:
            spec = job(script, args, folder, **limits)
        except OSError as e:
            raise Here(f'a file it needs isn\'t there: {e}') from None
        out = os.path.join(ROOT, 'build', 'scratch', 'onprime', f'{spec["name"]}_{time.strftime("%m%d_%H%M%S")}_{os.getpid()}')
        os.makedirs(out)
        path = os.path.join(folder, 'job.json')
        with open(path, 'w', encoding='utf-8') as f:
            json.dump(spec, f, indent=1)
        code = send(prime, path, out, wait, limits['minutes'])
    if code in CANNOT:
        raise Here(f'Prime can\'t: {CANNOT[code]}')
    printed = os.path.join(out, 'output.txt')
    if os.path.exists(printed):
        with open(printed, encoding='utf-8', errors='replace') as f:
            text = f.read()
        print(text, end='', flush=True)
        lacked = re.search('.*(FileNotFoundError|ModuleNotFoundError|not unpacked).*', text)
        if code == 1 and lacked:            # if the test itself is at fault, it says the same here
            raise Here(f'it lacked something there: {lacked.group().strip()}')
    if code == 130:
        note(f'cancelled on Prime: {what}')
        return code
    n = bring(out)
    r = {}
    if os.path.exists(os.path.join(out, 'prime_result.json')):
        with open(os.path.join(out, 'prime_result.json'), encoding='utf-8') as f:
            r = json.load(f)
    facts = r.get('facts') or {}
    limit = f', stopped at a limit of Prime\'s ({r.get("message")}): no result' if code == 76 else ''
    note(f'ran on Prime: {what}: exit {code}{limit}; job {r.get("number")}, waited {r.get("waited_s", 0):.0f} s, ran '
         f'{facts.get("run_s", 0):.0f} s, at most {facts.get("peak_ram_mb")} MB; {n} files brought back')
    return code


def run(main, only=(), places=1, minutes=120, ram=1000, disk=600, results=150, extra=()):
    """main(), or this script with its command line on Prime. only: the first arguments that mean a long run (others stay
    here). places: the emulators it runs at once, or a function of the arguments. ram: MB for each. extra: what else it reads of
    this checkout's build/, where it is there (* in it)."""
    script, args = os.path.abspath(sys.argv[0]), sys.argv[1:]
    how = os.environ.get('ONPRIME', '')
    asked = not args or {'-h', '--help'} & set(args) or only and args[0] not in only
    if 'PRIME_JOB' in os.environ or how == 'no' or asked:
        return main()
    try:
        n = places(args) if callable(places) else places
        code = there(script, args, places=n, minutes=minutes, ram=ram, disk=disk, results=results, extra=extra)
    except Here as why:
        if how == 'only':
            sys.exit(f'onprime: {why}, and ONPRIME=only')
        what = f'on {socket.gethostname()}, not on Prime ({why}): {" ".join([rel(script)] + args)}'
        note('runs ' + what)
        try:
            return main()
        except SystemExit as e:
            note(f'ran {what}: exit {e.code or 0}')
            raise
    sys.exit(code)


def command():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--places', type=int, default=1, help='emulators it runs at once')
    ap.add_argument('--minutes', type=float, default=120)
    ap.add_argument('--ram', type=int, default=1000, help='MB for each emulator')
    ap.add_argument('--disk', type=int, default=600, help='MB it writes')
    ap.add_argument('--results', type=int, default=150, help='MB that come back')
    ap.add_argument('--with', dest='extra', action='append', default=[], help='another file or folder it reads')
    ap.add_argument('script')
    ap.add_argument('args', nargs=argparse.REMAINDER)
    a = ap.parse_args()
    if not rel(a.script):
        ap.error('the script has to lie in this checkout, build/scratch for one')
    try:
        sys.exit(there(os.path.abspath(a.script), a.args, places=a.places, minutes=a.minutes, ram=a.ram, disk=a.disk,
                       results=a.results, extra=[os.path.abspath(p) for p in a.extra]))
    except Here as why:
        if os.environ.get('ONPRIME') == 'only':
            sys.exit(f'onprime: {why}, and ONPRIME=only')
        what = f'on {socket.gethostname()}, not on Prime ({why}): {" ".join([rel(a.script)] + a.args)}'
        note('runs ' + what)
        code = subprocess.run([sys.executable, a.script] + a.args, env=dict(os.environ, ONPRIME='no')).returncode
        note(f'ran {what}: exit {code}')
        sys.exit(code)


if __name__ == '__main__':
    command()
