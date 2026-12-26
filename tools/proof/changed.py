"""Files of the race program that a branch changes on purpose, new ones too: the computer's cars, the drawing.

The proof holds everything else to the before, with these files as they were at the commit in changed.txt, and the new ones
left out. What the program does in these files the proof says nothing about, and the test names them each time. The player's
car is still driven with the program as it is, these files in it.

changed.txt has a line 'at <commit>', and one a file: the SHA-1 of its text, its path, and why it is changed. The digest is
of what was looked at: once a file is changed again, the test fails until --add is run for it. race.s is listed when the
order of the files changed; then the files stand in the commit's order for the proof.

usage: changed.py --add COMMIT WHY FILE [...]     writes or renews the lines of these files. A folder: every file in it that
                                                  is not as at the commit
       changed.py --list                          what differs from the commit in changed.txt and isn't listed
"""
import hashlib
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from proof import race  # noqa: E402

LIST = os.path.join(ROOT, 'tools', 'proof', 'changed.txt')
MASTER = 'src/race/race.s'
INCLUDE = re.compile(r'^\s*\.include\s+"([^"]+)"', re.M)


def digest(path):
    path = os.path.join(ROOT, path)
    return hashlib.sha1(open(path, 'rb').read().replace(b'\r', b'')).hexdigest() if os.path.exists(path) else 'gone'


def read(path=LIST):
    """(commit or None, {file: (digest, why)})"""
    commit, files = None, {}
    for line in open(path, encoding='utf-8'):
        f = line.split(None, 2)
        if not f or f[0].startswith('#'):
            continue
        if f[0] == 'at':
            commit = f[1]
        else:
            files[f[1]] = f[0], f[2].strip()
    if files and not commit:
        raise SystemExit(f'{path} has files and no commit')
    return commit, files


def stale():
    """The files that aren't as they were when they were listed."""
    return [f for f, (was, _) in read()[1].items() if digest(f) != was]


def at(commit, path):
    """A file's text at a commit, or None."""
    names = race.git('ls-tree', '--full-tree', '--name-only', commit, '--', path)
    return race.git('show', f'{commit}:{path}') if names.strip() else None


def differing(commit):
    """The files of src/race, and the ones race.s takes from build/race, that aren't as at the commit; and the ones it
    doesn't take any more."""
    old = {line.split('\t')[1]: line.split()[2] for line in race.git('ls-tree', '--full-tree', '-r', commit, 'src/race').decode().splitlines()}
    now = set()
    for folder, _, names in os.walk(os.path.join(ROOT, 'src', 'race')):
        now |= {os.path.relpath(os.path.join(folder, n), ROOT).replace(os.sep, '/') for n in names}
    out = sorted(old.keys() - now)
    for f in sorted(now):
        data = open(os.path.join(ROOT, f), 'rb').read().replace(b'\r\n', b'\n')
        if old.get(f) != hashlib.sha1(b'blob %d\0' % len(data) + data).hexdigest():
            out.append(f)
    taken = INCLUDE.findall(open(os.path.join(ROOT, MASTER)).read())
    left = set(INCLUDE.findall(race.git('show', f'{commit}:{MASTER}').decode())) - set(taken)
    return out + sorted(left - set(out)) + [f for f in taken if f.startswith('build/')]


def main():
    a = sys.argv[1:]
    if a[:1] == ['--add'] and len(a) > 3:
        commit = race.git('rev-parse', '--short=12', a[1]).decode().strip()
        old, files = read()
        if old and files and old != commit:
            raise SystemExit(f'changed.txt is at {old}: one commit for all its files')
        differ = differing(commit)
        for f in a[3:]:
            f = f.replace('\\', '/').rstrip('/')
            mine = [x for x in differ if x == f or x.startswith(f + '/')]
            if not mine:
                raise SystemExit(f'{f} is as it was at {commit}')
            for x in mine:
                files[x] = digest(x), a[2]
        head = [line for line in open(LIST, encoding='utf-8') if line.startswith('#')]
        with open(LIST, 'w', encoding='utf-8', newline='\n') as f:
            f.write(''.join(head) + f'at {commit}\n' + ''.join(f'{d} {p} {why}\n' for p, (d, why) in sorted(files.items())))
    elif a == ['--list']:
        commit, files = read()
        if not commit:
            raise SystemExit('changed.txt names no commit')
        print('\n'.join(f for f in differing(commit) if f not in files) or 'nothing')
    else:
        raise SystemExit(__doc__)


if __name__ == '__main__':
    main()
