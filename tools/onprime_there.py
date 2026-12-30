"""Prime's end of tools/onprime.py: unpacks the tools beside the files that were sent, runs the script as in a checkout, and
hands back the files it made or changed under build/ and src/. Prime's runner starts it (PRIME_WORK, PRIME_RESULTS).

    onprime_there.py '{"env": {...}, "root": "the checkout\'s path"}' SCRIPT [ARGS ...]
"""
import json
import os
import shutil
import subprocess
import sys
import zipfile

WORK = os.path.abspath(os.environ['PRIME_WORK'])
RESULTS = os.path.abspath(os.environ['PRIME_RESULTS'])
LEFT = ('home', 'ipc', 'firmware', '__pycache__')       # an emulator's own folders: of no use once it has ended


def files():
    found = {}
    for top in ('build', 'src'):
        for d, dirs, names in os.walk(os.path.join(WORK, top)):
            dirs[:] = [x for x in dirs if x not in LEFT and not x.endswith('_home')]
            for n in names:
                p = os.path.join(d, n)
                s = os.stat(p)
                found[os.path.relpath(p, WORK)] = (s.st_size, s.st_mtime_ns)
    return found


def main():
    sent = json.loads(sys.argv[1])
    try:
        with zipfile.ZipFile(os.path.join(WORK, 'code.zip')) as z:      # a file sent by itself too is there already, read-only
            z.extractall(WORK, [n for n in z.namelist() if not os.path.exists(os.path.join(WORK, *n.split('/')))])
    except OSError as e:
        sys.exit(f'not unpacked: {e}')
    before = files()
    env = dict(os.environ, MEDNAFEN_HOME=os.path.join(WORK, 'build', 'mednafen_sent_home'), PYTHONUNBUFFERED='1',
               EMULATORS=os.path.join(os.environ.get('TEMP') or WORK, 'emulators.json'),        # not one of its results
               **{k: v.replace('{work}', WORK) for k, v in sent['env'].items()})
    proc = subprocess.Popen([sys.executable] + sys.argv[2:], cwd=WORK, env=env, stdin=subprocess.DEVNULL,
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    here, home = WORK.encode(), sent['root'].encode()
    for line in proc.stdout:            # the paths it prints are where the files will be
        sys.stdout.buffer.write(line.replace(here, home))
        sys.stdout.buffer.flush()
    code = proc.wait()
    for r, seen in files().items():
        if before.get(r) != seen:
            to = os.path.join(RESULTS, 'checkout', r)
            os.makedirs(os.path.dirname(to), exist_ok=True)
            shutil.copy2(os.path.join(WORK, r), to)
    sys.exit(code)


main()
