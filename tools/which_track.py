"""Which CD track is playing in a recording (Mednafen's -soundrecord WAV, or the Saturn's sound
from an OBS capture turned into a WAV), second by second.

usage: which_track.py <wav> <cue> <track>...
For each 2 s window of the recording, the best normalized cross-correlation against each
candidate track (mono, 11025 Hz), and the level.
"""
import os
import re
import sys
import wave

import numpy as np

RATE = 11025


def mono(pcm, rate):
    a = np.frombuffer(pcm, '<i2').astype(np.float32).reshape(-1, 2).mean(1)
    step = 4
    a = a[: len(a) // step * step].reshape(-1, step).mean(1)           # low-pass and decimate
    t = np.arange(0, len(a) * step / rate, 1 / RATE)
    return np.interp(t, np.arange(len(a)) * step / rate, a).astype(np.float32)


def track_audio(cue, n):
    d = os.path.dirname(cue)
    files = re.findall(r'FILE "([^"]+)"', open(cue).read())
    return mono(open(os.path.join(d, files[n - 1]), 'rb').read(), 44100)


def best(window, ref):
    n = len(window)
    size = 1 << int(np.ceil(np.log2(len(ref) + n)))
    w = (window - window.mean()) / (window.std() + 1e-9)
    R = np.fft.rfft(ref, size)
    W = np.fft.rfft(w[::-1], size)
    c = np.fft.irfft(R * W, size)[n - 1:len(ref)]
    # normalize by the reference's local energy
    cs = np.concatenate([[0], np.cumsum(ref ** 2)])
    e = np.sqrt(np.maximum(cs[n:len(ref) + 1] - cs[:len(ref) - n + 1], 0))
    e = np.maximum(e, 0.05 * e.max())           # the track's quiet ends don't count as matches
    c = c[: len(e)] / e / np.sqrt(n)
    k = int(np.argmax(c))
    return c[k], k / RATE


wav, cue, tracks = sys.argv[1], sys.argv[2], [int(t) for t in sys.argv[3:]]
w = wave.open(wav)
rec = mono(w.readframes(w.getnframes()), w.getframerate())
refs = {t: track_audio(cue, t) for t in tracks}
win = 2 * RATE
for start in range(0, len(rec) - win, win):
    seg = rec[start:start + win]
    level = 20 * np.log10(np.sqrt((seg ** 2).mean()) / 32768 + 1e-9)
    if level < -60:
        print(f'{start / RATE:5.0f}s  silent ({level:.0f} dB)')
        continue
    scores = {t: best(seg, r) for t, r in refs.items()}
    top = max(scores, key=lambda t: scores[t][0])
    print(f'{start / RATE:5.0f}s  {level:4.0f} dB  ' + '  '.join(
        f'{t}:{s:.2f}@{p:.0f}s' for t, (s, p) in scores.items()) + f'   -> {top if scores[top][0] > 0.5 else "?"}')
