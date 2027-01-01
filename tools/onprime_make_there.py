"""Prime's end of tools/onprime_make.py: lays out the checkout with what it is built with, runs make's goals one after another, and hands
back the disc, the programs and what the tests wrote. Prime's runner starts it with its own Python (PRIME_WORK, PRIME_RESULTS)."""
import json
import os
import shutil
import subprocess
import sys
import time
import zipfile

WORK = os.path.abspath(os.environ['PRIME_WORK'])
RESULTS = os.path.abspath(os.environ['PRIME_RESULTS'])
TOP = os.path.join(WORK, 'daytona', 'DaytonaDecompV2')      # tools/disk_cap.py counts the folder daytona
BIN = os.path.join(WORK, 'bin')
DISCS = 'external_resources'


def unzip(name, to, places={}):
    """places: {a folder of the zip: where it goes instead}. Windows may refuse to move a folder that was unpacked a moment ago."""
    with zipfile.ZipFile(os.path.join(WORK, 'kit', name)) as z:
        for member in z.infolist():
            top, _, rest = member.filename.partition('/')
            if top in places:
                member.filename = rest
            z.extract(member, places.get(top, to))


def lay_out(how):
    unzip('source.zip', TOP)
    unzip('python.zip', WORK, {'venv': os.path.join(TOP, '.venv')})
    unzip('tools.zip', WORK, {'sh-gcc': os.path.join(TOP, 'tools', 'sh-gcc')})
    unzip('fonts.zip', os.path.join(WORK, 'windows', 'Fonts'))
    with open(os.path.join(TOP, '.venv', 'pyvenv.cfg'), 'w') as f:
        f.write(f'home = {os.path.join(WORK, "python")}\ninclude-system-site-packages = false\n')
    shutil.copytree(os.path.join(WORK, DISCS), os.path.join(TOP, DISCS))
    for name, size in how['audio'].items():
        with open(os.path.join(TOP, name), 'w') as f:      # stands in for the track: tools/mkdisc.py
            f.write(str(size))
    if os.path.isdir(os.path.join(WORK, 'steps')):
        shutil.copytree(os.path.join(WORK, 'steps'), os.path.join(TOP, 'build', 'steps'), copy_function=shutil.copyfile)
    if os.path.isdir(os.path.join(WORK, 'proof')):
        shutil.copytree(os.path.join(WORK, 'proof'), os.path.join(TOP, 'build', 'proof'), copy_function=shutil.copyfile,
                        dirs_exist_ok=True)


def environment(how):
    env = {k: v for k, v in os.environ.items() if not k.startswith('PRIME_')}      # the tests of these tools see no Prime
    config = os.path.join(WORK, 'gitconfig')
    with open(config, 'w') as f:
        f.write(f'[safe]\n\tdirectory = *\n[core]\n\tautocrlf = {how["autocrlf"] or "false"}\n[init]\n\tdefaultBranch = main\n')
    env.update(PATH=BIN + os.pathsep + env['PATH'], GIT_CONFIG_GLOBAL=config, GIT_CONFIG_NOSYSTEM='1', OS='Windows_NT',
               WINDIR=os.path.join(WORK, 'windows'), PYTHONUNBUFFERED='1', OPENBLAS_NUM_THREADS='1', ONPRIME='here', BUILD_JOBS=str(how['jobs']), PYTHON_CPU_COUNT=str(how['cpus']))
    env.update({k: v for k, v in how['settings'].items() if k not in how['said']})
    return env


def repository(how, env):
    def git(*args, **more):
        subprocess.run([os.path.join(BIN, 'git.exe'), '-C', TOP, *args], env=env, check=True, **more)

    git('init', '-q')
    for name in ('base.pack', 'newer.pack'):
        with open(os.path.join(WORK, 'kit', name), 'rb') as f:
            git('index-pack', '--stdin', '--fix-thin', stdin=f, stdout=subprocess.DEVNULL)
    git('update-ref', 'HEAD', how['commit'])
    git('read-tree', 'HEAD')
    if how['mednafen']:
        os.makedirs(os.path.join(TOP, 'tools', 'mednafen'), exist_ok=True)


def show(proc, home):
    here = TOP.encode(), TOP.replace(os.sep, '/').encode()
    for line in proc.stdout:                # the paths it prints are where the files will be
        sys.stdout.buffer.write(line.replace(here[0], home.encode()).replace(here[1], home.replace(os.sep, '/').encode()))
        sys.stdout.buffer.flush()
    return proc.wait()


def files(folder):
    for d, _, names in os.walk(os.path.join(TOP, folder)):
        for n in names:
            yield os.path.join(d, n)


def hand_back(path, to):
    to = os.path.join(RESULTS, to)
    os.makedirs(os.path.dirname(to), exist_ok=True)
    shutil.copyfile(path, to)


def main():
    with open(os.path.join(WORK, 'how.json'), encoding='utf-8') as f:
        how = json.load(f)
    how['cpus'] = how['jobs'] = how['places']
    began = time.time()
    lay_out(how)
    env = environment(how)
    repository(how, env)
    before = {os.path.relpath(p, TOP) for p in files('build')}
    tracks = {(s.st_dev, s.st_ino): n for n in how['audio'] for s in [os.stat(os.path.join(TOP, n))]}
    print(f'laid out in {time.time() - began:.0f} s', flush=True)
    asked = how['goals']
    goals = asked if {'disc', 'moved'} & set(asked[:1]) else ['disc'] + [g for g in asked if g != 'disc']
    code, links = 0, {}
    for goal in goals:
        t = time.time()
        command = [os.path.join(BIN, 'make.exe'), '--no-print-directory', '-f', 'Makefile', goal]
        code = show(subprocess.Popen(command + [f'{k}={how["settings"][k]}' for k in how['said']], cwd=TOP, env=env,
                                     stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.STDOUT), how['root'])
        print(f'make {goal}: exit {code}, {time.time() - t:.0f} s', flush=True)
        if code:
            break
        if goal in ('disc', 'moved') and goal in asked:
            for p in files('build'):
                r, s = os.path.relpath(p, TOP), os.stat(p)
                if (s.st_dev, s.st_ino) in tracks:
                    links[r.replace(os.sep, '/')] = tracks[s.st_dev, s.st_ino]
                elif r not in before and r.split(os.sep)[1] not in ('steps', 'proof', 'disk_cap.json') and not r.endswith('.pyc'):
                    hand_back(p, os.path.join('checkout', r))
    for p in files('build/steps'):
        if os.path.relpath(p, TOP) not in before:
            hand_back(p, os.path.relpath(p, os.path.join(TOP, 'build')))
    kept = os.path.join(TOP, 'build', 'proof', 'kept.json')
    for p in [*files('build/test'), *[kept] * os.path.exists(kept)]:
        hand_back(p, os.path.join('checkout', os.path.relpath(p, TOP)))
    with open(os.path.join(RESULTS, 'links.json'), 'w', encoding='utf-8') as f:      # the last: all is handed back
        json.dump(links, f, indent=1)
    sys.exit(code)


main()
