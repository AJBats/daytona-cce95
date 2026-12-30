"""Does another PC play the game exactly as this one? The same presses on the same frames from power-on, and a fingerprint of the
memory, the cycle count and the picture at every step (docs/prime.md).

usage: same_pc.py run CUE NAME [--exe gcc494] [--link] [--steps 12]
         build/scratch/same_pc/NAME.json: from boot into an Arcade race on Three Seven with the gas held. --link: two Mednafens on
         one cable (mednafen_link.exe), from boot into a linked race, and each character that crossed the cable. Its race is
         never quite the same twice, on one PC either (docs/prime.md)
       same_pc.py compare JSON JSON
"""
import argparse
import hashlib
import json
import os
import struct
import sys
import threading

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import bot_med  # noqa: E402
import emulators  # noqa: E402
import onprime  # noqa: E402

OUT = os.path.join(ROOT, 'build', 'scratch', 'same_pc')
AREAS = {'low RAM': (0x00200000, 0x100000), 'high RAM': (0x06000000, 0x100000), 'VDP1 VRAM': (0x05C00000, 0x80000),
         'VDP2 VRAM': (0x05E00000, 0x80000), 'colours': (0x05F00000, 0x1000), 'sound RAM': (0x05A00000, 0x80000)}


def sha(data):
    return hashlib.sha256(data).hexdigest()


def file_sha(path):
    with open(path, 'rb') as f:
        return sha(f.read())


def symbols():
    from cpu_med import symbols as of
    return {p: of(os.path.join(ROOT, 'build', p, p + '.elf')) for p in ('main', 'menu', 'race')}


class Consoles:
    """One Mednafen, or two on a cable, each with a home of its own, stepped side by side."""

    def __init__(self, cue, name, exe, count):
        self.sym, self.all, self.rows, self.frame = symbols(), [], [], 0
        self.exe = os.path.join(ROOT, 'tools', 'mednafen', f'mednafen_{exe}.exe')
        for k in range(count):
            out = os.path.join(OUT, f'{name}_{k}')
            bot_med.HOME = os.path.join(out, f'{os.getpid()}_home')         # empty backup RAM
            if count > 1:
                os.environ['MDFN_LINK'] = f'same{os.getpid()}'
                os.environ['MDFN_LINK_LOG'] = os.path.join(out, 'cable.txt')
                os.makedirs(out, exist_ok=True)
            self.all.append(bot_med.Mednafen(cue, out, exe=self.exe))
        os.environ.pop('MDFN_LINK', None)

    def side_by_side(self, f):
        wrong = []

        def one(m):
            try:
                f(m)
            except BaseException as e:          # SystemExit too, which a thread would swallow
                wrong.append(e)
        threads = [threading.Thread(target=one, args=(m,)) for m in self.all]
        [t.start() for t in threads]
        [t.join() for t in threads]
        if wrong:
            raise wrong[0]

    def frames(self, n):
        self.side_by_side(lambda m: m.frames(n))
        self.frame += n

    def tap(self, who, button, after):
        for m in who:
            m.send(f'input {button}', 'ok input')
        self.frames(6)
        for m in who:
            m.send(f'input_release {button}', 'ok input_release')
        self.frames(after)

    def byte(self, program, label, plus=0):
        return [m.read(self.sym[program][label] + plus, 1)[0] for m in self.all]

    def look(self, what):
        for k, m in enumerate(self.all):
            row = {'at': f'{what}, frame {self.frame}' + (f', console {k + 1}' if len(self.all) > 1 else ''),
                   'cycles': int(m.send('dump_cycle', 'ok dump_cycle').split('value=')[1].split()[0])}
            for area, (at, size) in AREAS.items():
                row[area] = sha(b''.join(m.read(a, 0x10000 if size > 0x10000 else size) for a in range(at, at + size, 0x10000)))
            shot = f'{self.frame:06d}'
            path = os.path.join(m.out, shot + '.png')
            if os.path.exists(path):
                os.remove(path)                 # Mednafen leaves an old one as it is
            m.shot(shot)
            row['picture'] = file_sha(path)
            self.rows.append(row)
        print(self.rows[-1]['at'], self.rows[-1]['cycles'], self.rows[-1]['high RAM'][:12], flush=True)

    def program(self):
        return self.byte('main', 'program_number', 1)

    def to_menu(self):
        self.frames(3000)               # in one go: a pause in the boot can hang it
        self.look('booted')
        for _ in range(150):
            at = list(zip(self.program(), self.byte('menu', 'title_state'), self.byte('menu', 'menu_state')))
            if all(s == (3, 7, 5) for s in at):
                break
            self.frames(5) if all(s[:2] == (3, 7) for s in at) else self.tap(self.all, 'START', 40)
        else:
            raise SystemExit(f'no main menu: {at}')
        self.frames(90)
        self.look('main menu')

    def choose(self, linked):
        """The menu's choices, up to the race's program."""
        if linked:
            for _ in range(16):
                if all(c == 13 for c in self.byte('menu', 'mode_cursor')):
                    break
                self.tap(self.all, 'DOWN', 20)
            else:
                raise SystemExit(f'LINK BATTLE never lit: {self.byte("menu", "mode_cursor")}')
            self.tap(self.all[:1], 'C', 60)
            self.tap(self.all[1:], 'C', 600)
        for _ in range(200):
            if all(p == 4 for p in self.program()):
                return
            for m in self.all:
                self.tap([m], 'C', 30)
        raise SystemExit(f'no race: {self.program()}')

    def quit(self):
        self.side_by_side(lambda m: m.quit())


def run(a):
    os.makedirs(OUT, exist_ok=True)
    exe = 'link' if a.link else a.exe
    with emulators.together(2 if a.link else 1, 'same_pc'):
        c = Consoles(a.cue, a.name, exe, 2 if a.link else 1)
        try:
            c.to_menu()
            c.choose(a.link)
            c.look('race loading')
            for m in c.all:
                m.send('input B', 'ok input')
            for _ in range(a.steps):
                c.frames(300)
                c.look('race')
            racing = c.byte('race', 'RACE_STATE')
        finally:
            c.quit()
    if racing != [1] * len(c.all):
        raise SystemExit(f'the race never began: {racing}')
    if a.link:
        for k, m in enumerate(c.all):
            data = open(os.path.join(m.out, 'cable.txt'), 'rb').read()
            c.rows.append({'at': f'cable, console {k + 1}', 'bytes': len(data), 'characters': sha(data)})
    path = os.path.join(OUT, a.name + '.json')
    with open(path, 'w', newline='\n') as f:
        json.dump({'emulator': file_sha(c.exe), 'track 1': file_sha(os.path.join(os.path.dirname(a.cue), 'track01.bin')),
                   'steps': c.rows}, f, indent=1)
    print(path)


def compare(a):
    one, two = (json.load(open(p)) for p in a.json)
    wrong = [k for k in ('emulator', 'track 1') if one[k] != two[k]]
    if len(one['steps']) != len(two['steps']):
        wrong.append(f'{len(one["steps"])} steps and {len(two["steps"])}')
    for x, y in zip(one['steps'], two['steps']):
        wrong += [f'{x["at"]}: {k}' for k in x if x[k] != y.get(k)]
    print(f'the same in everything, {len(one["steps"])} steps' if not wrong else 'DIFFERENT: ' + '; '.join(wrong[:12]))
    sys.exit(bool(wrong))


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest='do', required=True)
    p = sub.add_parser('run')
    p.add_argument('cue')
    p.add_argument('name')
    p.add_argument('--exe', default='gcc494', help='gcc494, cart, ml or link')
    p.add_argument('--link', action='store_true')
    p.add_argument('--steps', type=int, default=12, help='of 300 frames, in the race')
    p = sub.add_parser('compare')
    p.add_argument('json', nargs=2)
    a = ap.parse_args()
    compare(a) if a.do == 'compare' else run(a)


if __name__ == '__main__':
    onprime.run(main, only=('run',), places=lambda args: 2 if '--link' in args else 1)
