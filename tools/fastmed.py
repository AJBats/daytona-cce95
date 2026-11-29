"""A private Mednafen driven over the fork's fast link (`fast_link`, tools/mednafen/src/drivers/
automation.cpp): a frame or a game tick per request over a TCP connection, states kept in memory
slots. For tools that run the game many times from saved states, like the driving bot's learner
(tools/race_ml.py).

Mednafen is tools/mednafen/mednafen_ml.exe (the fork's ml branch), started like tools/bot_med.py's
(its own home, --automation, sound off and unthrottled, deterministic). The link opens at frame 0,
before anything has run, and from then on nothing runs except what is asked for. Mednafen exits when
the link closes, so a tool that dies leaves no emulator behind.
"""
import os
import socket
import struct
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from bot_med import Mednafen  # noqa: E402

ML_EXE = os.path.join(ROOT, 'tools', 'mednafen', 'mednafen_ml.exe')

# Port 1's buttons in the link's bit order (BTN_* in automation.cpp)
Z, Y, X, R, UP, DOWN, LEFT, RIGHT = (1 << b for b in range(8))
B, C, A, START = (1 << b for b in range(8, 12))
L = 1 << 15

# The game's pad word (B 0x0100 ... RIGHT 0x8000, R 0x80 ... L 0x08) to the link's bits and back
_GAME_BITS = [(0x0100, B), (0x0200, C), (0x0400, A), (0x0800, START), (0x1000, UP), (0x2000, DOWN),
              (0x4000, LEFT), (0x8000, RIGHT), (0x0080, R), (0x0040, X), (0x0020, Y), (0x0010, Z), (0x0008, L)]


def from_game(word):
    return sum(link for game, link in _GAME_BITS if word & game)


def to_game(bits):
    return sum(game for game, link in _GAME_BITS if bits & link)


def free_port():
    s = socket.socket()
    s.bind(('127.0.0.1', 0))
    port = s.getsockname()[1]
    s.close()
    return port


class Link:
    def __init__(self, cue, out):
        self.med = Mednafen(cue, out, exe=ML_EXE)
        port = free_port()
        self.med.send(f'fast_link {port}', 'ok fast_link')
        self.sock = socket.create_connection(('127.0.0.1', port), timeout=600)
        self.sock.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)

    def _recv(self, n):
        buf = bytearray()
        while len(buf) < n:
            got = self.sock.recv(n - len(buf))
            if not got:
                raise ConnectionError('Mednafen closed the link: see ' + self.med.err.name)
            buf += got
        return bytes(buf)

    def _req(self, op, payload=b''):
        self.sock.sendall(struct.pack('<cI', op, len(payload)) + payload)
        n, = struct.unpack('<I', self._recv(4))
        if n & 0x80000000:
            raise RuntimeError(f'{op}: ' + self._recv(n & 0x7FFFFFFF).decode())
        return self._recv(n)

    def read(self, addr, n):
        return self._req(b'r', struct.pack('<II', addr, n))

    def u8(self, addr):
        return self.read(addr, 1)[0]

    def u16(self, addr):
        return struct.unpack('>H', self.read(addr, 2))[0]

    def u32(self, addr):
        return struct.unpack('>I', self.read(addr, 4))[0]

    def write(self, addr, data):
        self._req(b'w', struct.pack('<I', addr) + bytes(data))

    def save(self, slot):
        return struct.unpack('<I', self._req(b's', struct.pack('<I', slot)))[0]

    def load(self, slot):
        self._req(b'l', struct.pack('<I', slot))

    def get(self, slot):
        return self._req(b'g', struct.pack('<I', slot))

    def put(self, slot, state):
        self._req(b'p', struct.pack('<I', slot) + state)

    def frames(self, n, buttons=0):
        """Run n frames with the buttons held. Returns the frame count."""
        return struct.unpack('<Q', self._req(b'f', struct.pack('<HHI', buttons, 0, n)))[0]

    def tick(self, buttons, watch, width, max_frames, reads):
        """Run with the buttons held until the width-byte value at watch changes, or max_frames.
        Returns (frames run, [bytes of each (addr, n) in reads])."""
        payload = struct.pack('<HHIII', buttons, width, watch, max_frames, len(reads))
        payload += b''.join(struct.pack('<II', a, n) for a, n in reads)
        data = self._req(b't', payload)
        out, at = [], 4
        for _, n in reads:
            out.append(data[at:at + n])
            at += n
        return struct.unpack('<I', data[:4])[0], out

    def shot(self, path):
        self._req(b'i', os.path.abspath(path).encode())

    def quit(self):
        try:
            self._req(b'q')
        except Exception:
            pass
        try:
            self.sock.close()
            self.med.proc.wait(timeout=30)
        except Exception:
            pass
