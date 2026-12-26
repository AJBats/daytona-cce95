"""A Mednafen of its own for timing the race's CPUs, and a driver that races a real race on the pad.

The Mednafen is the Tomb Raider project's fork (branch sat-cost) with the timing it calibrated on a real Saturn:
both caches emulated, the multiplier's waits, VDP1's prices, and both SH-2s slowed by the share that made its CPU
work match the Saturn's there (TombRaiderSaturn docs/measuring-without-the-saturn.md). That share was set on Tomb
Raider, not on this game: the Saturn has the last word on a total.

CPU_MED_EXE names another Mednafen, CPU_MED_SLOW another pair of shares ("0,0": none).
"""
import csv
import math
import os
import struct
import subprocess
import sys
import threading
import time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import medguard  # noqa: E402
from vdp1_lap import CALIBRATED  # noqa: E402

EXE = os.environ.get('CPU_MED_EXE', os.path.join(ROOT, 'build', 'mednafen_sat2.exe'))
SLOW = os.environ.get('CPU_MED_SLOW', '1350,1380').split(',')
NM = os.path.join(ROOT, 'tools', 'sh-gcc', 'bin', 'sh2eb-elf-nm')
CLOCK = 28636360
LOG_MOST = 50_000_000
COURSES = ['t7', 'dino', 'sea', 'np', 'desert']


def symbols(elf):
    out = subprocess.run([NM, elf], capture_output=True, text=True, check=True).stdout
    return {p[2]: int(p[0], 16) for p in (line.split() for line in out.splitlines()) if len(p) == 3}


class Mednafen:
    def __init__(self, cue, name, life=3600):
        self.dir = os.path.join(ROOT, 'build', 'scratch', 'cpu_med', name)
        home = os.path.join(self.dir, 'home')
        self.ipc = os.path.join(self.dir, 'ipc')
        os.makedirs(self.ipc, exist_ok=True)
        for n in ('mednafen_action.txt', 'mednafen_ack.txt'):
            if os.path.exists(os.path.join(self.ipc, n)):
                os.remove(os.path.join(self.ipc, n))
        if not os.path.exists(home):
            src = os.environ.get('MEDNAFEN_HOME', os.path.expanduser('~/.mednafen'))
            os.makedirs(os.path.join(home, 'firmware'))
            for n in ['mednafen.cfg'] + ['firmware/' + f for f in os.listdir(os.path.join(src, 'firmware'))]:
                open(os.path.join(home, n), 'wb').write(open(os.path.join(src, n), 'rb').read())
        # its log in this run's ipc folder: by itself it keeps one beside the .exe, for all
        env = dict(os.environ, MEDNAFEN_HOME=home, MEDNAFEN_ALLOWMULTI='1', MEDNAFEN_NOSTDREDIR='1')
        self.err = open(os.path.join(self.ipc, 'stderr.txt'), 'w')
        self.proc = subprocess.Popen(
            [EXE, '--sound', '0', '-cd.image_memcache', '1', '-video.frameskip', '0'] + CALIBRATED
            + ['-ss.sh2.cost.slow', SLOW[0], '-ss.sh2.cost.slow_slave', SLOW[1], '--automation', self.ipc,
               os.path.abspath(cue)], stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=self.err, env=env)
        medguard.guard(self.proc, name, life)
        threading.Thread(target=self.cap_log, daemon=True).start()
        self.seq = int.from_bytes(os.urandom(3), 'big')
        time.sleep(4)

    def cap_log(self):
        """Ends the emulator once its log is past LOG_MOST: a crashed game writes hundreds of MB a minute."""
        with open(self.err.name, 'rb') as f:        # by a handle: the folder shows an open file's old size
            while self.proc.poll() is None:
                if f.seek(0, 2) > LOG_MOST:
                    print(f'stopped: {self.err.name} is past {LOG_MOST // 1000000} MB', flush=True)
                    self.proc.kill()
                    return
                time.sleep(1)

    def send(self, cmd, key, timeout=600):
        """cmd, and its answer: the acknowledgement that has key in it."""
        action, ack = (os.path.join(self.ipc, f'mednafen_{n}.txt') for n in ('action', 'ack'))
        last = open(ack).read().strip() if os.path.exists(ack) else None
        self.seq += 1
        with open(action + '.tmp', 'w', newline='\n') as f:
            f.write(f'# {self.seq}{"." * (self.seq % 16)}\n{cmd}\n')
        end = time.time() + timeout
        while True:
            try:
                os.replace(action + '.tmp', action)
                break
            except PermissionError:
                if time.time() > end:
                    raise
                time.sleep(0.001)
        n = 0
        while time.time() < end:
            try:
                got = open(ack).read().strip()
            except OSError:
                got = None
            if got and got != last:
                if key in got:
                    return got
                if got.startswith('error'):
                    raise SystemExit(f'{cmd[:80]}: {got}')
            n += 1
            if n % 200 == 0 and medguard.ended(self.proc):
                raise SystemExit(f'Mednafen has gone: {self.err.name}')
            time.sleep(0.001)
        raise SystemExit(f'{cmd[:80]}: timed out')

    def frames(self, n):
        self.send(f'frame_advance {n}', 'done frame_advance')

    def tap(self, button, after):
        self.send(f'input {button}', 'ok input')
        self.frames(6)
        self.send(f'input_release {button}', 'ok input_release')
        self.frames(after)

    def read(self, addr, size):
        path = os.path.join(self.ipc, 'read.bin')
        self.send(f'dump_mem_bin {addr:08X} {size:X} {path}', 'dump_mem_bin')
        return open(path, 'rb').read()

    def word(self, addr, kind='>I'):
        return struct.unpack(kind, self.read(addr, struct.calcsize(kind)))[0]

    def shot(self, path):
        if os.path.exists(path):
            os.remove(path)
        self.send(f'screenshot {path}', 'screenshot')

    def save(self, path):
        self.send(f'save_state {path}', 'save_state')

    def load(self, path):
        self.send(f'load_state {path}', 'load_state')

    def quit(self):
        try:
            self.send('quit', 'quit', 30)
            self.proc.wait(timeout=30)
        except (SystemExit, subprocess.TimeoutExpired):
            self.proc.kill()


def race_state(m, course, folder):
    """A state of an Arcade race on course as it goes to the grid, made from boot once and kept in folder. The first
    car, the automatic gearbox."""
    os.makedirs(folder, exist_ok=True)
    state = os.path.join(folder, course + '.mcs')
    if os.path.exists(state):
        m.load(state)
        return state
    menu = os.path.join(folder, 'course_select.mcs')
    if os.path.exists(menu):
        m.load(menu)
        m.frames(2)
    else:
        m.send('deterministic', 'deterministic')
        m.frames(3000)      # in one go: a pause in the boot can hang it
        m.tap('START', 150)
        m.tap('START', 350)
        m.tap('C', 400)
        m.shot(menu[:-4] + '.png')
        m.save(menu)
    for _ in range(COURSES.index(course)):
        m.tap('DOWN', 30)
    m.tap('C', 60)
    m.tap('C', 200)
    m.tap('C', 60)
    m.frames(700)
    m.shot(state[:-4] + '.png')
    m.save(state)
    return state


class Driver:
    """Drives the player's car round a line (build/bot/lines: x, z, km/h a tick) with the pad's d-pad, gas and brake."""

    def __init__(self, m, race, line):
        self.m, self.car = m, race['CARS']
        rows = list(csv.DictReader(open(line)))
        self.line = [(int(r['x']) / 65536, int(r['z']) / 65536, float(r['kmh'])) for r in rows]
        self.at, self.held = None, set()

    def hold(self, want):
        for b in sorted(self.held - want):
            self.m.send(f'input_release {b}', 'ok input_release')
        for b in sorted(want - self.held):
            self.m.send(f'input {b}', 'ok input')
        self.held = set(want)

    def step(self):
        """Reads the car and sets the pad for the next tick; the car's x, z and km/h."""
        d = self.m.read(self.car, 0x48)
        x, z = struct.unpack_from('>i', d, 0)[0] / 65536, struct.unpack_from('>i', d, 8)[0] / 65536
        yaw = struct.unpack_from('>H', d, 0xE)[0] * math.tau / 65536
        kmh = struct.unpack_from('>i', d, 0x34)[0]
        n = len(self.line)
        near = range(n) if self.at is None else [(self.at + k) % n for k in range(-5, 40)]
        self.at = min(near, key=lambda i: (self.line[i][0] - x) ** 2 + (self.line[i][1] - z) ** 2)
        ax, az, _ = self.line[(self.at + 5 + int(kmh / 40)) % n]
        want = math.atan2(ax - x, az - z)       # the heading is minus the yaw (src/bot/drive.c)
        off = (want + yaw + math.pi) % math.tau - math.pi
        keys = set()
        if off > 0.028:
            keys.add('RIGHT')
        elif off < -0.028:
            keys.add('LEFT')
        slow = min(self.line[(self.at + k) % n][2] for k in range(6, 26))
        top = max(p[2] for p in self.line)
        limit = 999 if slow > 0.93 * top else slow
        if kmh < limit + 4:
            keys.add('B')
        elif kmh > limit + 18:
            keys.add('C')
        self.hold(keys)
        return x, z, kmh
