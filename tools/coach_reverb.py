"""DUSA's faint reverb on the coach, in the effect program of CCE's race sound files. Called by coach_convert.py.

CCE's program (a 0x40-byte header after tone bank 2, then the DSP's registers 700-BFF) uses 70 of its 128
steps: the sounds' tunnel echo, the engine's low-pass, and on input 6 a radio that only CCE's coach went through.
Here the radio's steps are empty and input 6 goes through DUSA's reverb: two delay lines side by side,
each fed back through a low-pass, read twice for left and right.

DUSA's lines are 2,646 and 2,234 samples behind a wait of 882; the ring buffer has 4,096 samples the
echo doesn't use, so ours are 2,205 and 1,846 without the wait. Their low-pass is set so that the
coach's voice dies away as in DUSA (docs/coach.md).
"""
import struct

HEADER = 0x40
RADIO_STEPS = (*range(14, 38), 68, 69)
FIRST_STEP = 71                 # odd: only odd steps reach the memory
INPUT = 6
LEFT, RIGHT = 6, 7              # the effect returns, silent in all of CCE's mixer tables
RETURNS = bytes([0x9F, 0x8F])   # level 4, hard left and right
SEND = INPUT << 3 | 5           # a voice's effect send: 32 dB under the voice in all, before the reverb's own loss
COACH_GAIN = 0.8                # DUSA's, of its input 1

FREE = 0x3000                   # the ring buffer from here on is the reverb's; the echo reads up to 2FFF
LINES = ((2205, 0.0688, 0.361), (1846, 0.0718, 0.339))         # samples, feedback, input
LOW_PASS = 0.82
COEF_AT, MADRS_AT, MEMS_AT, TEMP_AT = 27, 3, 4, 20             # the first the echo leaves free


class Program:
    def __init__(self, image):
        self.coef = list(struct.unpack_from('>64H', image, 0))
        self.madrs = list(struct.unpack_from('>32H', image, 0x80))
        self.steps = [list(struct.unpack_from('>4H', image, 0x100 + 8 * s)) for s in range(128)]
        self.coefs, self.places = COEF_AT, MADRS_AT

    def image(self):
        return (struct.pack('>64H', *self.coef) + struct.pack('>32H', *self.madrs) + bytes(0x40)
                + b''.join(struct.pack('>4H', *s) for s in self.steps))

    def number(self, value):
        assert not self.coef[self.coefs], 'the coefficient is taken'
        self.coef[self.coefs] = round(value * 4096) << 3
        self.coefs += 1
        return self.coefs - 1

    def place(self, address):
        assert not self.madrs[self.places], 'the address is taken'
        self.madrs[self.places] = address
        self.places += 1
        return self.places - 1

    # A step adds to a step's words: the parts of one step work side by side
    def add(self, step, *words):
        for i, w in enumerate(words):
            assert not self.steps[step][i] & w, f'step {step} is taken'
            self.steps[step][i] |= w

    def times(self, step, coef, temp=None, source=None, first=False):
        """ACC = temp or source x coef, + ACC unless first."""
        self.add(step, 0 if temp is None else temp << 8, 0x2000 | (0 if source is None else 0x8000 | source << 6),
                 2 if first else 1, coef << 9)

    def keep(self, step, temp):
        self.add(step, 0x80 | temp)

    def read(self, step, place, mems):
        """Memory -> MEMS, there two steps later."""
        assert step & 1
        self.add(step, 0, 0, 0x2000, place << 2)
        self.add(step + 2, 0, 0x20 | mems)

    def write(self, step, place):
        assert step & 1
        self.add(step, 0, 0, 0x4000, place << 2)

    def out(self, step, efreg):
        self.add(step, 0, 0, 0x1000 | efreg << 8)


def reverb(image):
    p = Program(image)
    for s in RADIO_STEPS:
        p.steps[s] = [0] * 4
    assert not any(any(s) for s in p.steps[FIRST_STEP - 1:]), "not CCE's program"
    low_pass, half = p.number(LOW_PASS), p.number(0.5)
    starts = (FREE, FREE + LINES[0][0] + 3)
    assert starts[1] + LINES[1][0] + 1 < 0x4000
    at, mems = FIRST_STEP, MEMS_AT
    ends = []
    for start, (length, _, _) in zip(starts, LINES):            # the line's end, two samples of it
        for k in (0, 1):
            p.read(at, p.place(start + length + k), mems)
            ends.append(mems)
            at, mems = at + 2, mems + 1
    for i, (start, (_, feedback, gain)) in enumerate(zip(starts, LINES)):
        temp, back = TEMP_AT + 2 * i, p.number(feedback)
        p.times(at, low_pass, temp=temp + 1, first=True)
        p.times(at + 1, back, source=ends[2 * i])
        p.times(at + 2, back, source=ends[2 * i + 1])
        p.times(at + 3, p.number(gain * COACH_GAIN), source=0x20 + INPUT)
        p.keep(at + 3, temp)                                    # the low-pass, before the input is added
        at += 4
        p.write(at, p.place(start))
    at += 2
    for early in ((1, 1), (5, 63)):                             # left, right: a little before each line's end
        for start, (length, _, _), e in zip(starts, LINES, early):
            p.read(at, p.place(start + length - e), mems)
            at, mems = at + 2, mems + 1
    at += 1
    for efreg, m in ((LEFT, mems - 4), (RIGHT, mems - 2)):
        p.times(at, half, source=m, first=True)
        p.times(at + 1, half, source=m + 1)
        p.out(at + 2, efreg)
        at += 2
    return p.image()


def convert(snd, program_at):
    """The effect program at file offset program_at and bank 0's mixer table, changed in place."""
    assert snd[program_at:program_at + 11] == b'Q_demo5.EXB', 'the effect program is not where it was'
    at = program_at + HEADER
    snd[at:at + 0x500] = reverb(bytes(snd[at:at + 0x500]))
    mixer = struct.unpack_from('>H', snd, 0)[0]
    assert not any(snd[mixer + LEFT:mixer + RIGHT + 1]), 'the effect returns are taken'
    snd[mixer + LEFT:mixer + RIGHT + 1] = RETURNS
