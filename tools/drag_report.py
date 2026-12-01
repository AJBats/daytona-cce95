"""Car benchmarks, step 1: tables from tools/drag.py's runs.

usage: drag_report.py <plain out dir> <ours out dir>

For each car and gearbox, on the plain CCE disc and on ours:
- National Park (standing start): ticks to 100, 150, 200 and 240 km/h from the first tick, and the
  speed at each upshift in the first 20 seconds. A target not reached before the first lift or brake is
  left blank.
- Three Seven (a rolling start, nearly flat out): the top speed, and whether it has levelled off: the
  speed gained over the last 2 seconds before the top.
"""
import csv
import os
import sys

CARS = ['hornet', 'gallop', 'max', 'phoenix', 'oriole', 'magic', 'wolf', 'balance']
GAS = 0x100                 # the link's B: TYPE A's gas
TARGETS = (100, 150, 200, 240)


def load(path):
    if not os.path.exists(path):
        return None
    return [{k: (float(v) if k in ('x', 'z', 's') else int(v)) for k, v in r.items()} for r in csv.DictReader(open(path))]


def standing(rows):
    """Ticks to each target km/h while the gas stays down from the start, and the upshifts' speeds."""
    out = {}
    for r in rows:
        if not r['buttons'] & GAS and r['kmh'] > 0:
            break
        for t in TARGETS:
            if t not in out and r['kmh'] >= t:
                out[t] = r['tick']
    shifts = []
    for a, b in zip(rows, rows[1:]):
        if b['tick'] > 600:
            break
        if b['gear'] > a['gear']:
            shifts.append(f"{a['gear'] + 1}>{b['gear'] + 1} {a['kmh']}")
    return out, shifts


def top(rows):
    i = max(range(len(rows)), key=lambda n: rows[n]['kmh'])
    before = rows[max(0, i - 60)]['kmh']
    return rows[i]['kmh'], rows[i]['kmh'] - before, rows[i]['gear'] + 1, rows[i]['rpm']


def main():
    plain, ours = sys.argv[1], sys.argv[2]
    for gb in ('at', 'mt'):
        print(f'\n== {gb.upper()} ==')
        print(f"{'car':8} {'disc':5} " + ' '.join(f'to{t:<4}' for t in TARGETS) + '  T7 top (gain 2 s, gear, rpm)   upshifts on NP')
        for car in CARS:
            for tag, d in (('plain', plain), ('ours', ours)):
                np_rows = load(os.path.join(d, f'np_{car}_{gb}.csv'))
                t7_rows = load(os.path.join(d, f't7_{car}_{gb}.csv'))
                cells = []
                shifts = []
                if np_rows:
                    reach, shifts = standing(np_rows)
                    cells = [f'{reach[t] / 30:5.2f}s' if t in reach else '   -  ' for t in TARGETS]
                else:
                    cells = ['   ?  '] * len(TARGETS)
                t = '?'
                if t7_rows:
                    k, gain, g, rpm = top(t7_rows)
                    t = f'{k:3d} (+{gain}, {g}, {rpm})'
                print(f"{car:8} {tag:5} " + ' '.join(cells) + f'  {t:28} ' + ', '.join(shifts))


if __name__ == '__main__':
    main()
