"""Every VDP1 list of a race driven on the pad, and which of them VDP1 didn't finish in time.

usage: vdp1_race.py run CUE NAME [--course t7] [--ticks 1200] [--skill 3] [--place 12] [--elfs build]
         races in Mednafen as tools/cpu_trace.py does (tools/cpu_med.py's driver, from GO on) and keeps, each tick, the
         command table VDP1 draws from, the race's own count of late frames (vdp1x_list_copy) and the pack:
         build/scratch/vdp1_race/NAME/ (lists.gz, race.json, vram.bin, a picture of every late frame up to 40)
       vdp1_race.py show NAME [NAME ...]
         each list drawn alone, whole, with the calibrated costs (tools/vdp1lib.py): its share of a frame, what the
         commands past VDP1's time were, and what the time goes to

--place N: no gas while the player is in a better place than N, to stay in the pack. --skill: Options > DIFFICULTY.
A command's owner is the texture file its texture came from.
"""
import argparse
import ctypes
import gzip
import json
import os
import struct
import sys

import numpy as np

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
OUT = os.path.join(ROOT, 'build', 'scratch', 'vdp1_race')
TABLE = 0xC000          # both CPUs' commands
FRAME = 28636360 / 30
BUDGET = 0.927


def run(a):
    from cpu_med import Driver, Mednafen, race_state, symbols
    race = symbols(os.path.join(a.elfs, 'race', 'race.elf'))
    late_at = (race['vdp1x_list_go'] + 13) & ~3         # the pool after it: EDSR's address, then the count
    late_at = race['.L_pool_vdp1x_count'] if '.L_pool_vdp1x_count' in race else late_at
    out = os.path.join(OUT, a.name)
    os.makedirs(out, exist_ok=True)
    m = Mednafen(a.cue, 'vdp1_' + a.name)
    lists, notes = gzip.open(os.path.join(out, 'lists.gz'), 'wb', 4), []
    shots = 0
    try:
        race_state(m, a.course, os.path.join(ROOT, 'build', 'scratch', 'cpu_med', 'states_vdp1_' + a.name), a.skill)
        print('difficulty', m.word(0x002FC39A, '>B'), flush=True)
        driver = Driver(m, race, os.path.join(ROOT, 'build', 'bot_lines', a.course + '.csv'))
        for _ in range(900):
            if m.word(race['RACE_STATE'], '>B') == 1:
                break
            m.frames(4)
        m.send(f'dump_region vdp1_vram {os.path.join(out, "vram.bin")}', 'dump_region')
        count = symbols(os.path.join(a.elfs, 'main', 'main.elf'))['frame_count']
        at, late = m.word(count), m.word(late_at)
        for tick in range(a.ticks):
            x, z, kmh = driver.step()
            view, _, ahead = m.read(race['ARCADE_AI'] + 13, 3)
            if a.place and ahead + 1 < a.place:
                driver.hold(driver.held - {'B'})
            m.frames(2)
            n = 2
            while m.word(count) == at and n < 20:
                m.frames(1)
                n += 1
            at = m.word(count)
            now = m.word(late_at)
            lists.write(m.read(0x25C00000, TABLE))
            notes.append([driver.at, kmh, ahead + 1, view, n, now - late])
            if now != late and shots < 40:
                m.shot(os.path.join(out, f'late_{tick:04d}.png'))
                shots += 1
            late = now
            if tick % 200 == 0:
                print(f'tick {tick}: {kmh} km/h, place {ahead + 1}, {view} in view, late so far '
                      f'{sum(r[5] for r in notes)}', flush=True)
    finally:
        lists.close()
        json.dump({'name': a.name, 'course': a.course, 'notes': notes}, open(os.path.join(out, 'race.json'), 'w'))
        m.quit()
    print(f'{a.name}: {sum(r[5] for r in notes)} of {len(notes)} lists late, {sum(r[4] > 2 for r in notes)} ticks late')


def owners(vram, files):
    """[(first byte, past the last, name)] of the texture files in a dump of VDP1's memory."""
    found = []
    for d in files:
        for n in sorted(os.listdir(d)):
            if not n.endswith('.TEX'):
                continue
            t = open(os.path.join(d, n), 'rb').read()
            for k in (len(t) // 2 & ~31, len(t) // 4 & ~31, 0x400):
                i = vram.find(t[k:k + 64]) if len(set(t[k:k + 64])) > 5 else -1
                if i >= k and vram[i - k:i - k + 256] == t[:256]:
                    if not any(f[0] == i - k for f in found):
                        found.append((i - k, i - k + len(t), n[:-4]))
                    break
    return sorted(found)


def group(name):
    if name is None:
        return 'other'
    if name.startswith('PLCAR'):
        return "the player's car"
    if name.startswith('EMCAR'):
        return "the computer's cars"
    return {'CAREFC': 'wheels, smoke, sparks'}.get(name, 'the course')


def draw(v, table):
    """Each command drawn from table (big-endian words), alone in its place in the list: rows of (place in the table,
    cycles, lines, pixels, texels); the place in slots of 8 bytes."""
    v.vram[:TABLE // 2] = np.frombuffer(table, '>u2')
    _, log = v.plot(4000)
    return np.array([(c.addr, c.cycles, c.lines, c.pixels, c.texels) for c in log], np.int64)


def load(name, files):
    from vdp1lib import Vdp1
    d = os.path.join(OUT, name)
    race = json.load(open(os.path.join(d, 'race.json')))
    vram = open(os.path.join(d, 'vram.bin'), 'rb').read()
    raw = gzip.open(os.path.join(d, 'lists.gz')).read()
    v = Vdp1(dll=os.path.join(ROOT, 'tools', 'mednafen', 'vdp1lib.dll'))
    v.load_vram(vram)
    rows = [draw(v, raw[i:i + TABLE]) for i in range(0, len(raw) - TABLE + 1, TABLE)]
    return race, owners(vram, files), raw, rows


def commands(table):
    """The table's commands, 16 words each."""
    return np.frombuffer(table, '>u2').reshape(-1, 16)


def owner(tex, own):
    """Whose the texture at a byte of VDP1's memory is. The tail of the player's car's file holds the strips the
    course's near quads are cut into (tools/vdp1x_eval.py), and the computer's cars' files follow it."""
    car = max((a for a, _, n in own if n.startswith('PLCAR')), default=None)
    if car is not None and tex >= car:
        past = next(b for a, b, _ in own if a == car)
        return "the player's car" if tex < past - 19288 else "the course's strips" if tex < past else "the computer's cars"
    return group(next((n for a, b, n in own if a <= tex < b), None))


def show(names, files, budget):
    for name in names:
        race, own, raw, lists = load(name, files)
        notes = race['notes']
        share = np.array([r[:, 1].sum() / FRAME for r in lists])
        late = np.array([n[5] for n in notes[:len(lists)]])
        print(f'{name}: {len(lists)} lists; {late.sum()} late by the race\'s own count, {sum(n[4] > 2 for n in notes)} ticks late')
        print(f'  VDP1, % of a frame: mean {100 * share.mean():.1f}, 90th {100 * np.percentile(share, 90):.1f}, '
              f'99th {100 * np.percentile(share, 99):.1f}, most {100 * share.max():.1f}')
        for x in (0.75, 0.8, 0.85, 0.9, BUDGET, 1.0):
            print(f'    over {100 * x:.1f}%: {(share > x).sum()}')
        # a late list, counted at the next list's copy: this list's row or the row before
        for shift in (0, 1, 2):
            a = share[:len(share) - shift][late[shift:] > 0]
            if len(a):
                print(f'  lists counted late {shift} ticks on: their share {100 * a.min():.1f} to {100 * a.max():.1f}')
        heavy = np.argsort(-share)[:max(1, len(share) // 10)]
        heaviest = set(heavy.tolist())
        total, top, count, lost = {}, {}, {}, {}
        for i, r in enumerate(lists):
            w = commands(raw[i * TABLE:(i + 1) * TABLE])[r[:, 0] // 4]
            spent = np.cumsum(r[:, 1])
            for k, (ctrl, tex) in enumerate(zip(w[:, 0] & 15, w[:, 4].astype(np.int64) * 8)):
                if ctrl in (8, 9, 10) or r[k, 1] == 0:
                    g = 'setup'
                elif ctrl == 4:
                    g = 'untextured'
                else:
                    g = owner(tex, own)
                total[g] = total.get(g, 0) + r[k, 1]
                count[g] = count.get(g, 0) + 1
                if i in heaviest:
                    top[g] = top.get(g, 0) + r[k, 1]
                if spent[k] > budget * FRAME:
                    lost.setdefault(i, {}).setdefault(g, 0)
                    lost[i][g] += 1
        print('  % of a frame: all lists | the heaviest tenth | commands a list')
        for g in sorted(total, key=lambda g: -total[g]):
            print(f'    {100 * total[g] / FRAME / len(lists):6.2f} | {100 * top.get(g, 0) / FRAME / len(heavy):6.2f} | '
                  f'{count[g] / len(lists):6.1f}  {g}')
        print(f'  past {100 * budget:.1f}% of a frame: {len(lost)} lists; commands lost there:')
        for i in list(lost)[:40]:
            print(f'    tick {i}: {100 * share[i]:.1f}%, point, km/h, place, in view {notes[i][:4]}: {lost[i]}')



def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    s = p.add_subparsers(dest='do', required=True)
    r = s.add_parser('run')
    r.add_argument('cue')
    r.add_argument('name')
    r.add_argument('--course', default='t7')
    r.add_argument('--ticks', type=int, default=1200)
    r.add_argument('--skill', type=int)
    r.add_argument('--place', type=int)
    r.add_argument('--elfs', default=os.path.join(ROOT, 'build'))
    s1 = s.add_parser('show')
    s1.add_argument('names', nargs='+')
    s1.add_argument('--files', default=os.path.join(ROOT, 'build', 'cce_files', 'DAYTONA'))
    s1.add_argument('--budget', type=float, default=BUDGET)
    a = p.parse_args()
    if a.do == 'run':
        run(a)
    else:
        show(a.names, [a.files, os.path.join(ROOT, 'extracted', 'cce', 'DAYTONA')], a.budget)


if __name__ == '__main__':
    import onprime
    onprime.run(main, only=('run',), results=400)
