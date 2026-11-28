"""Put a recorded race on a copy of a disc as a course's developer ghost (DAYTONA/CS<course>_GST.PAD).

usage: ghost_put.py <disc dir> <out dir> <course 0-4> <recording.bin>
  Copies the disc's cue and data track to <out dir>, hard-links its audio tracks (never written), and
  writes the recording over the course's ghost file, padded with zeros to the file's 12,288 bytes.

A ghost file is the race's replay recording as the race writes it at 00200000 (header, then the pad
input from +20; docs/bot.md, Ghosts): take 12,288 bytes from there after a Time Attack race.
"""
import os
import re
import shutil
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import cdimage  # noqa: E402

SIZE = 12288


def main():
    src, out, course, rec = sys.argv[1], sys.argv[2], int(sys.argv[3]), sys.argv[4]
    data = open(rec, 'rb').read()[:SIZE]
    data = data.rstrip(b'\x00')
    assert data[:4] == b'\x00\x00\x00\x01', f'not a replay recording: {data[:8].hex()}'
    data += bytes(SIZE - len(data))
    os.makedirs(out, exist_ok=True)
    cue = [f for f in os.listdir(src) if f.endswith('.cue')][0]
    tracks = re.findall(r'FILE "([^"]+)"', open(os.path.join(src, cue)).read())
    shutil.copyfile(os.path.join(src, cue), os.path.join(out, cue))
    for t in tracks[1:]:
        if not os.path.exists(os.path.join(out, t)):
            os.link(os.path.join(src, t), os.path.join(out, t))
    img = cdimage.Image(os.path.join(src, tracks[0]))
    files = {p.upper().lstrip('/'): (lba, size) for p, lba, size in img.files()}
    lba, size = files[f'DAYTONA/CS{course}_GST.PAD']
    assert size == SIZE, size
    img.write(lba, data)
    img.save(os.path.join(out, tracks[0]))
    print(f'CS{course}_GST.PAD: {len(data.rstrip(bytes(1)))} bytes of recording, in {os.path.join(out, cue)}')


if __name__ == '__main__':
    main()
