"""A private Mednafen for the driving bot's tools (tools/bot_lines.py, tools/bot_run.py): its own home
(build/mednafen_bot_home, a copy of ~/.mednafen's cfg and firmware) and automation folder, started with
--automation and driven through tools/record_replay.py. With cart=True it has the 4 MB extended RAM
cart, and runs tools/mednafen/mednafen_cart.exe, whose debugger reads and writes reach the cartridge
slot (02000000-04FFFFFF).

Sound is off, so Mednafen runs as fast as it can; pass sound_to=<wav> to record it silently (it then
runs at the Saturn's speed).

Tests put their output in build/scratch/NAME, which clears itself (docs/disk.md)."""
import os
import shutil
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import disk_cap  # noqa: E402
import emulators  # noqa: E402
import logcap  # noqa: E402
import record_replay  # noqa: E402

PLAIN_EXE = os.path.join(ROOT, 'tools', 'mednafen', 'mednafen_gcc494.exe')
CART_EXE = os.path.join(ROOT, 'tools', 'mednafen', 'mednafen_cart.exe')
HOME = os.environ.get('BOT_HOME') or os.path.join(ROOT, 'build', 'mednafen_bot_home')   # BOT_HOME: a fresh
                                                                          # one for runs that must start alike


_checked = False


def check_disk():
    """Once a process: no emulator starts, and no test writes its pictures and dumps, with Daytona at its limit."""
    global _checked
    if not _checked and not emulators.ON_PRIME and not disk_cap.room():
        sys.exit('no room for a test\'s output under Daytona\'s disk limit')
    _checked = True


def link_or_copy(src, dst):
    """The BIOS files are only read: a home gets a second name for them, not a second megabyte."""
    try:
        os.link(src, dst)
    except OSError:
        shutil.copyfile(src, dst)       # another drive, or a file with all the names NTFS allows it


def make_home():
    if os.path.exists(HOME):
        return
    src = os.environ.get('MEDNAFEN_HOME') or os.path.expanduser('~/.mednafen')
    os.makedirs(os.path.join(HOME, 'firmware'))
    shutil.copyfile(os.path.join(src, 'mednafen.cfg'), os.path.join(HOME, 'mednafen.cfg'))
    for n in os.listdir(os.path.join(src, 'firmware')):
        link_or_copy(os.path.join(src, 'firmware', n), os.path.join(HOME, 'firmware', n))


class Mednafen:
    def __init__(self, cue, out, cart=False, sound_to=None, exe=None):
        check_disk()
        self.out = out
        self.ipc = os.path.join(out, 'ipc')
        os.makedirs(self.ipc, exist_ok=True)
        for n in ('mednafen_action.txt', 'mednafen_ack.txt'):
            p = os.path.join(self.ipc, n)
            if os.path.exists(p):
                os.remove(p)
        make_home()
        args = [exe or (CART_EXE if cart else PLAIN_EXE), '-video.frameskip', '0', '-cd.image_memcache', '1',
                '-ss.input.port1', 'gamepad', '-ss.cart', 'extram4' if cart else 'none']
        if sound_to:
            args += ['--sound', '1', '-sound.volume', '0', '-soundrecord', sound_to]
        else:
            args += ['--sound', '0']
        args += os.environ.get('BOT_MDFN_ARGS', '').split()      # e.g. calibrated timing, tools/vdp1_lap.py
        args += ['--automation', self.ipc, os.path.abspath(cue)]
        env = dict(os.environ, MEDNAFEN_HOME=HOME, MEDNAFEN_ALLOWMULTI='1')
        self.err = open(os.path.join(out, 'stderr.txt'), 'w')
        self.proc = emulators.start(args, os.path.basename(os.path.normpath(out)), stdin=subprocess.DEVNULL,
                                    stdout=subprocess.DEVNULL, stderr=self.err, env=env)
        logcap.watch(self.proc, self.err.name)
        record_replay.seq = int.from_bytes(os.urandom(3), 'big')
        emulators.ready(self.proc, self.ipc)
        self.send('hide_window', 'hide')
        self.send('deterministic', 'deterministic')

    def send(self, cmd, key, timeout=900):
        if self.proc.poll() is not None:
            sys.exit(f'Mednafen exited: see {self.err.name}')
        return record_replay.send(self.ipc, cmd, key, emulators.patience(timeout))

    def frames(self, n):
        self.send(f'frame_advance {n}', 'done frame_advance')

    def hold(self, key, n=6, after=60):
        self.send(f'input {key}', 'input')
        self.frames(n)
        self.send(f'input_release {key}', 'input_release')
        self.frames(after)

    def read(self, addr, n):
        path = os.path.join(self.ipc, 'mem.bin')
        self.send(f'dump_mem_bin {addr:08X} {n:X} {path}', 'dump_mem_bin')
        return open(path, 'rb').read()

    def poke(self, addr, data):
        self.send(f'poke {addr:08X} ' + ' '.join(f'{b:02X}' for b in data), 'ok poke')

    def shot(self, name):
        self.send(f'screenshot {os.path.join(self.out, name)}.png', 'screenshot')

    def quit(self):
        try:
            self.send('quit', 'quit', 30)
            self.proc.wait(timeout=30)
        except Exception:
            pass
