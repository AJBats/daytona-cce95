"""The coach's lines that only the arcade's Daytona USA has, from the player's own ROM, for the 95 coach.

usage: arcade_voices.py <out dir> [<daytona.zip>]       writes DAYTONA/ARC*.BIN under <out dir>, a course's lines each: blank
                                                        without the ROM. With it, sets arcade_lines in DAYTONA/0 too, and the
                                                        game says them
       arcade_voices.py --measure <daytona.zip> <dusa extracted dir>
                                                        works tools/arcade_voices.json out again

The recordings are in the arcade's second MultiPCM's ROM, 8-bit at 14,850 Hz. Six of the coach's lines are there and on the
Saturn disc of Daytona USA (DUSA) as the same takes, so what Sega did to them for the Saturn can be measured: 7,144 Hz, more
below 1 kHz and less above 2. --measure puts that into a filter of whole numbers, which every line goes through. No
recording is in the json, only the filter, where each line is in the ROM, how loud it has to be made, and the SHA-1 of
what comes out. The disc builder does the same in Rust (patcher/core/src/arcade.rs), from the same numbers.

A file is 32 entries of (offset from the file's start, samples), 4 bytes each and by the line's number in LINES; 0 samples
is a line that isn't there. A line is blocks of 34 bytes: 32 times the size of a step, then 16 words of three 5-bit
numbers of steps, the first in the top bits. A sample is 14/16 of the one before plus the steps, with 4 bits under the
8-bit sample's.
"""
import hashlib
import json
import math
import os
import struct
import sys
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
PARAMS = os.path.join(HERE, 'arcade_voices.json')
ROM_RATE, TAPS, PHASES = 14850, 96, 64
RATE = 44100 / 8 * (1 + 303 / 1024)     # the 95 coach's (coach_convert.DUSA_FNS)
ENTRIES, BLOCK, SHIFTS = 32, 48, 9
# The line's number in the file: (its place in the ROM's list of recordings, as at its start; its words)
LINES = {
    0: (67, 'There\'s a crash coming out of turn three, so watch yourself!'),
    1: (54, 'Two laps to go'),
    2: (78, 'Coming down to the finish line'),
    3: (79, 'You\'re in the final stretch'),
    4: (80, 'Try to make a hole through there'),
    5: (94, 'Watch that red line on the tach'),
    6: (95, 'You\'re falling way behind'),
    7: (97, 'You\'re running last'),
    8: (83, 'You\'re running a good race'),
    9: (85, 'What\'s your speed in the turns?'),
    10: (88, 'Try to stay low in them turns'),
    11: (90, 'Better pick it up a little'),
    12: (91, 'You\'re slipping and sliding'),
    13: (86, 'You got plenty of gas'),
    14: (89, 'You\'re all over the track! Let\'s see some control!'),
    15: (81, 'A new winner!'),
    16: (63, 'This is your crew chief. You\'re in a rolling start. Good luck!'),
    17: (64, 'This is your crew chief. The course is tough, so good luck!'),
    **{18 + n: (100 + n, f'You\'re running {w}') for n, w in enumerate(
        ('first', 'second', 'third', 'fourth', 'fifth', 'sixth', 'seventh', 'eighth', 'ninth'))},
}
# Both games' takes: (number in the ROM's list, DUSA's key)
PAIRS = ((66, 0x22), (93, 0x1C), (68, 0x17), (65, 0x1F), (50, 0x18), (77, 0x1A))
MAIN_BASE = 0x06005200          # where DAYTONA/0 is loaded
# The files on the disc, by the course's number, and the lines each has
PLACES = tuple(range(18, 27))
FILES = {'ARC0.BIN': (0, 1, 2, 4, 5, 6, 7, 9, 10, 11, 13, 14, 15, 16, *PLACES),
         'ARC1.BIN': (3, 8, 9, 10, 11, 12, 13, 14, 15, 17, *PLACES),
         'ARC2.BIN': (3, 8, 9, 10, 11, 13, 14, 15, 17)}
ROM_FILES = ('mpr-16493.4', 'mpr-16494.5')


def params():
    with open(PARAMS) as f:
        return json.load(f)


def rom_files(path, p):
    """The ROM's two files, found by what is in them: they have other names in other sets."""
    found = {}
    with zipfile.ZipFile(path) as z:
        for i in z.infolist():
            for want in p['roms']:
                if i.file_size == want['size'] and want['sha1'] not in found:
                    data = z.read(i)
                    if hashlib.sha1(data).hexdigest() == want['sha1']:
                        found[want['sha1']] = data
    if len(found) < len(p['roms']):
        sys.exit(f'{path}: not the ROM files of Daytona USA that have the voices')
    return b''.join(found[w['sha1']] for w in p['roms'])


def resample(data, p, gain):
    """8-bit samples of the ROM -> the Saturn's, as whole numbers all the way."""
    taps, step = p['filter'], p['step']
    s = [b - 256 if b > 127 else b for b in data]
    s = [0] * (TAPS // 2) + s + [0] * TAPS
    out = []
    for n in range((len(data) << 16) // step):
        at = n * step
        h = (at >> 10 & PHASES - 1) * TAPS
        i = at >> 16
        v = sum(s[i + k] * taps[h + k] for k in range(TAPS))
        out.append(max(-128, min(127, (v * gain + (1 << 25)) >> 26)))
    return out


def pack(samples):
    out, was = bytearray(), 0
    samples = samples + [0] * (-len(samples) % BLOCK)
    for i in range(0, len(samples), BLOCK):
        best = None
        for shift in range(SHIFTS):
            p, wrong, steps = was, 0, []
            for v in samples[i:i + BLOCK]:
                v <<= 4
                before = p * 14 >> 4
                n = max(-16, min(15, (v - before + (1 << shift >> 1)) >> shift))
                while before + (n << shift) > 2047:
                    n -= 1
                while before + (n << shift) < -2048:
                    n += 1
                if not -16 <= n <= 15:
                    break
                p = before + (n << shift)
                wrong += (v - p) ** 2
                steps.append(n & 31)
            if len(steps) == BLOCK and (best is None or wrong < best[0]):
                best = wrong, shift, steps, p
        _, shift, steps, was = best
        out += struct.pack('>H', 32 << shift)
        for k in range(0, BLOCK, 3):
            out += struct.pack('>H', steps[k] << 10 | steps[k + 1] << 5 | steps[k + 2])
    return bytes(out)


def unpack(data):
    """What the game makes of a line, for the tests."""
    out, p = [], 0
    for i in range(0, len(data), 34):
        size, *words = struct.unpack_from('>17H', data, i)
        for w in words:
            for at in (10, 5, 0):
                n = w >> at & 31
                p = (p * 14 >> 4) + (n - 32 if n > 15 else n) * (size >> 5)
                out.append(p >> 4)
    return out


def build(rom, p, lines):
    """A file of the disc from the ROM's files: lines are its lines' numbers."""
    head, body = bytearray(8 * ENTRIES), bytearray()
    for line in (x for x in p['lines'] if x['id'] in lines):
        samples = resample(rom[line['at']:line['at'] + line['length']], p, line['gain'])
        struct.pack_into('>II', head, 8 * line['id'], len(head) + len(body), len(samples))
        body += pack(samples)
    return bytes(head + body)


def measure(path, dusa):
    import re
    import numpy as np
    import coach_convert as C
    with zipfile.ZipFile(path) as z:
        files = [z.read(n) for n in ROM_FILES]
    rom = b''.join(files)
    gamed = open(os.path.join(dusa, 'GAMED.BIN'), 'rb').read()
    wave = lambda b: np.frombuffer(b, np.int8).astype(float)

    def record(i):
        """A recording's place: the list at the ROM's start has 12 bytes each, and its addresses are in the chip's banks."""
        bank, last, at = 0, 0, 0
        for k in range(44, i + 1):
            h = rom[12 * k:12 * k + 12]
            a = (h[0] << 16 | h[1] << 8 | h[2]) & 0x3FFFFF
            if not bank and a >= 0x100000:
                bank = 1
            elif bank and a < last - 0x40000:
                bank += 1
            last, at = a, a if a < 0x100000 else a - 0x100000 + bank * 0x100000
        return at, 0x10000 - (h[5] << 8 | h[6])

    def sound(i):
        at, n = record(i)
        return rom[at:at + n]

    def spectrum(x, rate, n=512):
        x = x / np.sqrt(np.mean(x[np.abs(x) > 3] ** 2))
        s = np.mean([np.abs(np.fft.rfft(x[i:i + n] * np.hanning(n))) ** 2 for i in range(0, len(x) - n, n // 2)], 0)
        return np.fft.rfftfreq(n, 1 / rate), 10 * np.log10(s / rate)

    at = np.arange(0, 3573, 25.)
    change = []
    for i, key in PAIRS:
        ours, theirs = spectrum(wave(sound(i)), ROM_RATE), spectrum(wave(C.dusa_line(gamed, key)[0]), RATE)
        change.append(np.interp(at, *theirs) - np.interp(at, *ours))
    change = np.convolve(np.pad(np.mean(change, 0), 6, 'edge'), np.ones(13) / 13, 'valid')
    change = np.clip(change - change.max(), -20, 0)
    f = np.fft.rfftfreq(4096, 1 / ROM_RATE)
    want = np.where((f < 80) | (f > 3500), 0, 10 ** (np.interp(f, at, change) / 20))
    taps = []
    for phase in range(PHASES):
        t = np.arange(TAPS) - TAPS // 2 - phase / PHASES
        h = np.array([np.sum(want * np.cos(2 * np.pi * f * x / ROM_RATE)) for x in t]) * 2 / 4096
        taps += [round(float(v) * 32768) for v in h * np.cos(np.pi * t / (TAPS + 2)) ** 2]
    assert max(map(abs, taps)) < 32768
    p = {'roms': [{'name': n, 'size': len(d), 'sha1': hashlib.sha1(d).hexdigest()} for n, d in zip(ROM_FILES, files)],
         'step': round(ROM_RATE / RATE * 65536), 'filter': taps, 'lines': []}
    level = float(np.mean([C.loudness(C.dusa_line(gamed, key)[0]) for _, key in PAIRS])) - 0.375 * C.ARCADE_LOUDER
    as_bytes = lambda s: np.array(s, np.int8).tobytes()
    for n, (i, words) in LINES.items():
        start, length = record(i)
        loud = np.nonzero(np.convolve(np.abs(wave(sound(i))), np.ones(200) / 200, 'same') > 1.2)[0]
        start, length = start + int(loud[0]), int(loud[-1] - loud[0])
        gain = 2048
        for _ in range(8):
            gain = round(gain * 10 ** ((level - C.loudness(as_bytes(resample(rom[start:start + length], p, gain)))) / 20))
        # quieter where the peaks don't fit: the 95 lines have 1 sample in 1,000 at full scale
        while np.mean(np.abs(resample(rom[start:start + length], p, gain)) >= 127) > 0.003:
            gain = gain * 63 // 64
        p['lines'].append({'id': n, 'words': words, 'at': start, 'length': length, 'gain': gain})
    made = {name: build(rom, p, lines) for name, lines in FILES.items()}
    p['files'] = [{'name': name, 'lines': list(FILES[name]), 'size': len(d), 'sha1': hashlib.sha1(d).hexdigest()}
                  for name, d in made.items()]
    text = json.dumps(p, indent=1)
    text = re.sub(r'("filter": \[)([^\]]*)', lambda m: m[1] + ' '.join(m[2].split()), text)
    with open(PARAMS, 'w', newline='\n') as f:
        f.write(text + '\n')
    for line in p['lines']:
        data = resample(rom[line['at']:line['at'] + line['length']], p, line['gain'])
        back = unpack(pack(data))[:len(data)]
        x, y = np.array(data, float), np.array(back, float)
        print(f"{line['words']} {len(data)} samples, {len(data) / RATE:.2f} s, gain {line['gain']}, packing noise "
              f'{10 * math.log10(np.sum((x - y) ** 2) / np.sum(x ** 2)):.1f} dB, clipped {np.mean(np.abs(x) >= 127):.2%}, '
              f'{C.loudness(as_bytes(data)) - level:+.1f} dB to where it should be')
    for f in p['files']:
        print(f"{f['name']}: {len(f['lines'])} lines, {f['size']} bytes, SHA-1 {f['sha1']}")


def main():
    if sys.argv[1] == '--measure':
        return measure(sys.argv[2], sys.argv[3])
    sys.path.insert(0, HERE)
    import main_syms
    out, p = sys.argv[1], params()
    made = {f['name']: bytes(f['size']) for f in p['files']}
    if len(sys.argv) > 2:
        rom = rom_files(sys.argv[2], p)
        for f in p['files']:
            made[f['name']] = build(rom, p, f['lines'])
            assert hashlib.sha1(made[f['name']]).hexdigest() == f['sha1'], f'{f["name"]} came out other than measured'
        program = os.path.join(out, 'DAYTONA', '0')
        with open(program, 'r+b') as f:
            f.seek(main_syms.at('arcade_lines') - MAIN_BASE)
            assert f.read(1) == b'\0'
            f.seek(-1, 1)
            f.write(b'\1')
    for name, data in made.items():
        with open(os.path.join(out, 'DAYTONA', name), 'wb') as f:
            f.write(data)
    path = os.path.join(out, 'PATCHED.txt')
    names = open(path).read().split() if os.path.exists(path) else []
    with open(path, 'w') as f:
        f.write('\n'.join(sorted({*names, *('DAYTONA/' + name for name in made)})) + '\n')
    print(f"{', '.join(made)}: {sum(map(len, made.values()))} bytes, {len(p['lines']) if len(sys.argv) > 2 else 'no'} lines of the arcade's")


if __name__ == '__main__':
    main()
