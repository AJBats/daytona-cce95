"""DUSA's coach and announcer in CCE's race sound files, called by engine_convert.py.

CCE keeps both voices in tone bank 2 and their lines, songs 0-22, in sequence bank 1. Here the bank holds
34 of DUSA's recordings instead (GAMED.BIN's program 3, tones 25-60) and the songs are DUSA's sequences 20-3A
of its sound group 11, which say when each part of a line starts and which are repeated softer as an echo
(song 24's is ours: DUSA's code never asks for the line).
Every number means what it did in CCE where DUSA has the line; the rest took the numbers that were silent
there. docs/coach.md lists them.

A step of a DUSA sequence is 1.134 ms, a tick of a CCE song 1/960 s. The announcer is as loud as CCE's own
was: the level of his record is CCE's, moved by how much louder DUSA's recordings are. The coach stands to him
as in DUSA. CCE sends its coach through a distorting radio effect (input 6 of its DSP program); DUSA's is
clean but for a faint reverb, which coach_reverb.py puts in the radio's place. Speed, side and levels are
DUSA's as its sound chip has them while it speaks (docs/coach.md).
"""
import math
import struct

import numpy as np

import coach_reverb

GAMED_BASE = 0x3000
BANK0_AT = 0xB000               # where a sound file is loaded in sound RAM
PROGRAM_3 = 0x37F4              # GAMED.BIN: a key's tone, pitch and level, 8 bytes each from +4
TONES = 0x322C
KEYS = 0x23
UNUSED_KEYS = {0x21: 'a line for its secret mode only'}
FIRST_COACH_KEY = 0x0B          # below it the announcer
NOTE = 0x20                     # key 0's note in our bank

BANK2 = {'DAY3': 0x3CF66, 'DAY4': 0x3D000}      # by the file's name; 3CE00 in DAYTONA.SND and DAYT2P
BANK2_SIZE = {'DAY3': 0x38A9C, 'DAY4': 0x38A9C}
SONGS_AT, SONGS_SIZE = 0x7F800, 0x800
SONG_COUNT = 26                 # play_sound has a control for each of 26 (bank_1_song_controls)
# Song 25 plays what the game has written at the end of tone bank 2: a line of the arcade's, unpacked as it plays
# (src/race/sound/arcade_lines.c, which has ARCADE_AT in DAYTONA.SND and DAYT2P.SND). Zeros until then
ARCADE_KEY, ARCADE_SIZE, ARCADE_AT = 0x23, 0x6900, 0x6F196
# The arcade's recordings have higher peaks, so they are stored 3 dB softer, and their tone is this much louder
ARCADE_LOUDER = 8

# CCE's records the announcer's level is held to: (voice, its recordings are 8-bit, 12 kHz)
CCE_PA = (16, 18, 19, 20, 21)

# The slots' pitch while DUSA speaks: octave -3 and this FNS, for the announcer's keys and the coach's
DUSA_FNS = (589, 303)
STEP_MS = 1.134                 # a step of a DUSA sequence

# The coach's direct send: level 7, 6 dB softer on one side. DUSA's two sends of him add up to 4.6 dB
COACH_SEND, COACH_PAN = 7 << 5, 64 + 4 * 2
# and his TL over the announcer's
COACH_UNDER = 14

# Our song: DUSA's sequence as (steps from the start, key, echo) by its notes; 0 is the line, the others softer
LOUD, ECHO_1, ECHO_2, ECHO_3 = 127, 123, 121, 111    # a channel's level: 0.75 dB a step. DUSA's 7F, 50, 40, 30
SONGS = {
    0: ('Hey! You\'re off the track', [(0, 0x14), (384, 0x15)]),
    1: ('Seven laps to go. Hang in there', [(0, 0x0B), (1024, 0x0C)]),
    2: ('Five laps to go', [(0, 0x0D)]),
    3: ('Guard that rear bumper', [(0, 0x17)]),
    4: ('Are you all right?', [(0, 0x19)]),
    5: ('Turn around, you\'re heading the wrong way', [(0, 0x20)]),
    6: ('Try to go easy on the car', [(0, 0x1F)]),
    7: ('Nice recovery', [(0, 0x18)]),
    8: ('Great driving', [(0, 0x10), (256, 0x11)]),
    9: ('Careful, you\'ll melt the tires', [(0, 0x1D), (512, 0x1E)]),
    10: ('Check your position', [(0, 0x1B)]),
    11: ('Look out behind you', [(0, 0x22)]),
    12: ('You\'re looking good', [(0, 0x16)]),
    13: ('You can take him', [(0, 0x1C)]),
    14: ('Great! Your time has been extended', [(0, 0x0E), (512, 0x0F)]),
    15: ('Terrific! Another time extension', [(0, 0x12), (640, 0x13)]),
    16: ('And they\'re underway', [(0, 0x00), (256, 0x00, ECHO_2)]),
    17: ('The white flag is out. This is the final lap',
         [(0, 0x01), (256, 0x01, ECHO_2), (1536, 0x02), (1792, 0x02, ECHO_2), (1792, 0x03), (2048, 0x03, ECHO_2),
          (2048, 0x04), (2304, 0x04, ECHO_2)]),
    18: ('One', [(0, 0x07), (256, 0x07, ECHO_2)]),
    19: ('Two', [(0, 0x06), (256, 0x06, ECHO_2)]),
    20: ('Three', [(0, 0x05), (256, 0x05, ECHO_2)]),
    21: ('Go!', [(0, 0x08), (256, 0x08, ECHO_1), (512, 0x08, ECHO_2), (768, 0x08, ECHO_3)]),
    22: ('Time extension', [(0, 0x09), (128, 0x09, ECHO_2)]),
    23: ('Time extension, the other take', [(0, 0x0A), (128, 0x0A, ECHO_2)]),
    24: ('Better keep an eye on your time', [(0, 0x1A)]),
    25: ('The arcade\'s lines', [(0, ARCADE_KEY)]),
}


def dusa_line(gamed, key):
    """A key of DUSA's program 3 -> (8-bit samples, how many semitones under 44.1 kHz it plays)."""
    tone, pitch = struct.unpack_from('>HB', gamed, PROGRAM_3 - GAMED_BASE + 4 + 8 * key)
    start, length = struct.unpack_from('>II', gamed, TONES - GAMED_BASE + 16 * tone)
    assert start >> 24 == 0x80 and not length >> 31, f'key {key:02X}: not a one-shot 8-bit tone'
    coach = key >= FIRST_COACH_KEY
    assert pitch == (0xD4 if coach else 0xD8), f'key {key:02X}: another pitch than the others'
    at = (start & 0x7FFFF) - GAMED_BASE
    return gamed[at:at + length], 36 - 12 * math.log2(1 + DUSA_FNS[coach] / 1024)


def loudness(data, wide=False):
    """dB of the loud half of a recording, by 256ths of it: silence at its ends doesn't count."""
    s = np.frombuffer(data, '>i2').astype(float) / 256 if wide else np.frombuffer(data, np.int8).astype(float)
    n = max(len(s) // 64, 1)
    power = np.sort([np.mean(s[i:i + n] ** 2) for i in range(0, len(s) - n + 1, n)])
    return 10 * math.log10(np.mean(power[len(power) // 2:]) + 1e-9)


def cce_level(snd, base, voices):
    """CCE's voices of the bank at file offset base: a record to copy, and their level in dB."""
    records, levels = [], []
    for v in voices:
        at = base + struct.unpack_from('>H', snd, base + 8 + 2 * v)[0]
        r = snd[at + 4:at + 36]
        flags, low, _, last = struct.unpack_from('>4H', r, 2)
        assert snd[at + 2] == 0 and flags & 0x10, f'voice {v} is not one 8-bit recording'
        sample = base + ((flags & 15) << 16 | low)
        records.append(r)
        # TL is 0.375 dB a step; the direct send, the top three bits of +0x18, 6 dB
        levels.append(loudness(snd[sample:sample + last]) - 0.375 * r[0x0F] + 6 * ((r[0x18] >> 5) - (records[0][0x18] >> 5)))
    return records[0], float(np.mean(levels))


def song(notes, lines):
    """A song as the driver reads it: a channel for each level, note, wait, end."""
    levels = sorted({n[2] if len(n) > 2 else LOUD for n in notes}, reverse=True)
    # one program for the announcer, one for the coach
    program = 0 if notes[0][1] < FIRST_COACH_KEY else 1
    out = bytearray()
    for ch, level in enumerate(levels):
        out += bytes([0xB0 | ch, 0x20, 2, 0])                       # tone bank 2
    for ch in range(len(levels)):
        out += bytes([0xC0 | ch, program, 0])
    for ch, level in enumerate(levels):                             # a program change would undo the pan
        out += bytes([0xB0 | ch, 7, level, 0, 0xB0 | ch, 10, COACH_PAN if program else 64, 0])
    out[-1] = 2                     # the slots get the settings first
    timed = []
    for n in notes:
        data, down = lines[n[1]]
        ticks = lambda steps: round(steps * STEP_MS * 0.96)
        gate = round(len(data) / (44100 * 2 ** (-down / 12)) * 960) + 24
        timed.append((ticks(n[0]), n[1], levels.index(n[2] if len(n) > 2 else LOUD), gate))
    timed.sort()
    end = max(t + gate for t, _, _, gate in timed)
    now = 0
    for t, key, ch, gate in timed:
        out += split(gate, ((0x8B, 0x2000), (0x8A, 0x1000), (0x89, 0x800), (0x88, 0x200)))
        out += split(t - now, WAITS)
        out += bytes([ch | (gate % 0x200 >> 8) << 6, NOTE + key, 127, gate & 0xFF, (t - now) & 0xFF])
        now = t
    out.append(0x83)                # the driver ends the song with its last note
    return struct.pack('>4HII', 480, 1, 0x10, 8, end + 2, 500000) + out


# An event's last byte is the wait before it; these in front of it make it longer
WAITS = ((0x8F, 0x1000), (0x8E, 0x800), (0x8D, 0x200), (0x8C, 0x100))


def split(n, codes):
    out = bytearray()
    for code, size in codes:
        while n >= size:
            out.append(code)
            n -= size
    return out


def convert(name, snd, gamed):
    """One race sound file, changed in place -> a line for the report."""
    kind = name.rsplit('/', 1)[-1][:4]
    base = BANK2.get(kind, 0x3CE00) - BANK0_AT
    size = BANK2_SIZE.get(kind, 0x38C96)
    lines = {k: dusa_line(gamed, k) for k in range(KEYS) if k not in UNUSED_KEYS}
    lines[ARCADE_KEY] = bytes(ARCADE_SIZE), lines[FIRST_COACH_KEY][1]
    used = {n[1] for _, notes in SONGS.values() for n in notes}
    # two keys may name one recording, but every one we take has a song
    assert used == set(lines), f'keys without a song: {sorted(set(lines) - used)}'

    announcer, coach = [k for k in lines if k < FIRST_COACH_KEY], [k for k in lines if k >= FIRST_COACH_KEY]
    record, level = cce_level(snd, base, CCE_PA)
    ours = float(np.mean([loudness(lines[k][0]) for k in announcer]))
    level = min(max(round((ours - level) / 0.375), 0), 255)
    clean = bytearray(record)
    clean[0x17] = coach_reverb.SEND
    clean[0x18] = COACH_SEND
    voices = [(announcer, record, level), (coach, clean, level + COACH_UNDER)]

    first = struct.unpack_from('>H', snd, base)[0]                  # the mixer and the other tables, as CCE has them
    tables = bytes(snd[base + first:base + struct.unpack_from('>H', snd, base + 8)[0]])
    offsets = [o - first + 12 for o in struct.unpack_from('>4H', snd, base)]
    at = [12 + len(tables)]
    at.append(at[0] + 4 + 32 * len(voices[0][0]))
    bank = bytearray(struct.pack('>6H', *offsets, *at)) + tables
    samples_at = at[1] + 4 + 32 * len(voices[1][0])
    samples = bytearray()
    for keys, record, level in voices:
        bank += bytes([2, 0, len(keys) - 1, 0])
        for k in keys:
            data, down = lines[k]
            sa = samples_at + len(samples) if k != ARCADE_KEY else size - ARCADE_SIZE
            r = bytearray(record)
            r[0:2] = bytes([NOTE + k] * 2)
            struct.pack_into('>4H', r, 2, 0x0010 | sa >> 16, sa & 0xFFFF, 0, len(data) - 1)
            r[0x0F] = level if k != ARCADE_KEY else level - ARCADE_LOUDER
            r[0x19] = NOTE + k + round(down)
            r[0x1A] = round((round(down) - down) * 256) & 0xFF      # the key's fine tuning, 256ths of a semitone
            bank += r
            if k != ARCADE_KEY:
                samples += data + bytes(2)
    bank += samples
    room = size - ARCADE_SIZE - len(bank)
    assert room >= 0, f'{name}: the voices need {-room} more bytes'
    assert kind != 'DAYT' or BANK0_AT + base + size - ARCADE_SIZE == ARCADE_AT, name
    snd[base:base + size] = bank + bytes(size - len(bank))
    coach_reverb.convert(snd, base + size)

    songs = [song(SONGS[i][1], lines) for i in range(SONG_COUNT)]
    head, body = 2 + 4 * SONG_COUNT, bytearray()
    index = struct.pack('>H', SONG_COUNT)
    for s in songs:
        body += bytes(len(body) & 1)
        index += struct.pack('>I', head + len(body))
        body += s
    songs = index + body
    assert len(songs) <= SONGS_SIZE, f'{name}: the songs need {len(songs) - SONGS_SIZE} more bytes'
    # the driver takes a whole area; what the file has of it is all there is
    at = SONGS_AT - BANK0_AT
    end = min(at + SONGS_SIZE, len(snd))
    assert at + len(songs) <= end, f'{name}: the songs run past the file'
    snd[at:end] = songs + bytes(end - at - len(songs))
    return (f'{len(lines) - 1} recordings, {room} bytes free in tone bank 2; {SONG_COUNT} songs, '
            f'{len(songs)} bytes; levels {voices[0][2]} (announcer) and {voices[1][2]} (coach)')
