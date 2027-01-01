"""Tests tools/onprime.py against a stand-in for Prime: a share in a temporary folder whose prime.py runs the job on this PC as
Prime would, or ends as Prime does when it can't. No emulator starts and nothing leaves the PC. usage: test_onprime.py"""
import json
import os
import shutil
import subprocess
import sys
import tempfile
import unittest
from concurrent.futures import ThreadPoolExecutor
from unittest import mock

import mkdisc
import onprime_make

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

PRIME = '''
import json, os, shutil, subprocess, sys
share = os.path.dirname(os.path.abspath(__file__))
if sys.argv[1] == 'cancel':
    open(os.path.join(share, 'cancelled'), 'w').close()
    sys.exit()
if sys.argv[1] == 'collect':                    # the first time it still runs
    later = os.path.join(share, 'later')
    if not os.path.exists(os.path.join(share, 'asked')):
        open(os.path.join(share, 'asked'), 'w').close()
        sys.exit('prime: that job is running')
    shutil.copytree(later, sys.argv[4], dirs_exist_ok=True)
    sys.exit(int(open(os.path.join(share, 'code.txt')).read()))
job, out = sys.argv[2], sys.argv[4]
spec = json.load(open(job))
json.dump(spec, open(os.path.join(share, 'got.json'), 'w'))
says = int(open(os.path.join(share, 'says.txt')).read())
stops = says == 1000                    # the client stops, the job goes on
if stops:
    out, says = os.path.join(share, 'later'), 0
if says:
    sys.exit(says)
work, results = os.path.join(share, 'work'), os.path.join(share, 'results')
for f in spec['files']:
    if f['to'].endswith('.exe') or 'mednafen_sent_home' in f['to']:
        continue
    to = os.path.join(work, *f['to'].split('/'))
    os.makedirs(os.path.dirname(to), exist_ok=True)
    shutil.copy2(f['from'], to)
    if not f.get('copy'):
        os.chmod(to, 0o444)
os.makedirs(results)
env = dict(os.environ, PRIME_JOB='1', PRIME_PLACES=str(spec['places']), PRIME_WORK=work, PRIME_RESULTS=results, TEMP=share)
env.pop('ONPRIME', None)
with open(os.path.join(results, 'output.txt'), 'w') as f:
    code = subprocess.run([sys.executable] + spec['command'], cwd=work, env=env, stdout=f, stderr=f).returncode
shutil.copytree(results, out, dirs_exist_ok=True)
json.dump({'number': 7, 'message': '', 'facts': {'run_s': 1, 'peak_ram_mb': 2}, 'waited_s': 3}, open(os.path.join(out, 'prime_result.json'), 'w'))
if stops:
    open(os.path.join(share, 'code.txt'), 'w').write(str(1 if code else 0))
    print('prime: gave up. The job is not lost; later run: prime.py collect ' + '12ab' * 8, file=sys.stderr)
    sys.exit(77)
sys.exit(1 if code else 0)
'''

TEST = '''
import os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), *['..'] * 3, 'tools'))
import emulators, onprime
def main():
    given, out, code = sys.argv[1:]
    os.makedirs(out, exist_ok=True)
    print('writes', os.path.abspath(out))
    with open(os.path.join(out, 'made.txt'), 'w') as f:
        f.write(f"{'PRIME_JOB' in os.environ} {emulators.TOTAL} {emulators.patience(10)} {open(given).read()}")
    sys.exit(int(code))
if __name__ == '__main__':
    onprime.run(main, places=2)
'''


class Case(unittest.TestCase):
    def setUp(self):
        self.share = tempfile.mkdtemp()
        self.addCleanup(self.clear, self.share)
        os.makedirs(os.path.join(ROOT, 'build', 'scratch'), exist_ok=True)
        self.dir = tempfile.mkdtemp(prefix='test_onprime_', dir=os.path.join(ROOT, 'build', 'scratch'))
        self.addCleanup(shutil.rmtree, self.dir, True)
        self.put(self.share, 'prime.py', PRIME)
        self.put(self.share, 'says.txt', '0')
        self.script = self.put(self.dir, 'a_test.py', TEST)
        self.given = self.put(self.dir, 'given.txt', 'hello')
        self.out = os.path.join(self.dir, 'out')
        self.user = os.path.join(self.share, 'user')            # a PC without a Mednafen of its own has none to send
        os.makedirs(os.path.join(self.user, '.mednafen', 'firmware'))
        self.put(os.path.join(self.user, '.mednafen'), 'mednafen.cfg', '')

    def clear(self, folder):
        for d, _, names in os.walk(folder):
            for n in names:
                os.chmod(os.path.join(d, n), 0o666)             # Windows deletes no read-only file
        shutil.rmtree(folder, True)

    def put(self, folder, name, text):
        path = os.path.join(folder, name)
        with open(path, 'w') as f:
            f.write(text)
        return path

    def go(self, code=0, out=None, given=None, **env):
        keep = {k: v for k, v in os.environ.items() if not k.startswith(('ONPRIME', 'PRIME_', 'MEDNAFEN_'))}
        r = subprocess.run([sys.executable, self.script, given or self.given, out or self.out, str(code)], capture_output=True,
                           text=True, env={**keep, 'PRIME_SHARE': self.share, 'USERPROFILE': self.user,
                                      'ONPRIME_LOG': os.path.join(self.dir, 'onprime.log'), **env})
        return r.returncode, r.stdout + r.stderr

    def made(self, out=None):
        with open(os.path.join(out or self.out, 'made.txt')) as f:
            return f.read()

    def did_not_run(self, code, text, why=''):
        self.assertEqual((code, os.path.exists(self.out)), (75, False), text)
        self.assertIn('did not run (' + why, text)

    def test_runs_there_and_brings_back(self):
        code, text = self.go()
        self.assertEqual((code, self.made()), (0, 'True 2 30 hello'), text)
        self.assertIn('ran on Prime', text)
        self.assertIn('writes ' + self.out, text)               # its paths are this checkout's

    def test_a_failure_there_is_the_result(self):
        code, text = self.go(code=1)
        self.assertEqual((code, self.made()), (1, 'True 2 30 hello'), text)
        self.assertNotIn('not on Prime', text)

    def test_never_runs_here_when_prime_cannot(self):
        for says in (75, 77, 78):
            self.put(self.share, 'says.txt', str(says))
            self.did_not_run(*self.go(code=3), "Prime can't")
    def test_a_client_that_stops_loses_no_result(self):
        for code in (0, 1):
            self.setUp()                        # a share of its own
            self.put(self.share, 'says.txt', '1000')
            got, text = self.go(code=code)
            self.assertEqual((got, self.made()), (code, 'True 2 30 hello'), text)
            self.assertNotIn('not on Prime', text)

    def test_a_client_that_crashes_is_no_failed_test(self):
        self.put(self.share, 'says.txt', '1')
        self.did_not_run(*self.go())
    def test_a_program_named_in_the_environment(self):
        race = os.path.join(ROOT, 'build', 'race', 'race.bin')          # make names it: sent by itself and with the tools
        if not os.path.exists(race):
            self.skipTest('needs build/race/race.bin')
        code, text = self.go(RACE=race)
        self.assertEqual((code, self.made()), (0, 'True 2 30 hello'), text)

    def test_lacking_a_file_there_is_no_result(self):
        self.put(self.dir, 'a_test.py', TEST.replace("    given, out", "    if 'PRIME_JOB' in os.environ:\n        open('none.bin')\n    given, out"))
        self.did_not_run(*self.go(), 'it lacked something there')
    def test_a_limit_there_is_no_reason_to_run_again(self):
        self.put(self.share, 'says.txt', '76')
        code, text = self.go()
        self.assertEqual((code, os.path.exists(self.out)), (76, False), text)
        self.assertIn('no result', text)

    def test_never_runs_here_when_prime_is_off(self):
        self.did_not_run(*self.go(PRIME_SHARE=os.path.join(self.share, 'none')), 'Prime is off')
    def test_the_settings_file_names_the_share(self):
        rig = self.put(self.dir, 'rig.json', json.dumps({'prime_share': self.share}))
        code, text = self.go(PRIME_SHARE='', SATURN_RIG=rig)
        self.assertEqual((code, self.made()), (0, 'True 2 30 hello'), text)

    def test_no_settings_file_is_no_reason_to_run_here(self):
        code, text = self.go(PRIME_SHARE='', SATURN_RIG=os.path.join(self.dir, 'none.json'))
        self.did_not_run(code, text)
        self.assertIn('none.json is missing', text)
    def test_here_when_told_so(self):
        code, text = self.go(ONPRIME='here')
        self.assertEqual((code, self.made()), (0, 'False 8 10 hello'), text)
        self.assertFalse(os.path.exists(os.path.join(self.share, 'got.json')))
    def test_a_place_outside_to_write_to_is_refused(self):
        out = os.path.join(self.share, 'out')
        self.did_not_run(*self.go(out=out), out)
        self.assertFalse(os.path.exists(out))
    def test_a_file_from_outside_goes_along(self):
        code, text = self.go(given=self.put(self.share, 'far.txt', 'from afar'))
        self.assertEqual((code, self.made()), (0, 'True 2 30 from afar'), text)

    def make(self, *args, **env):
        keep = {k: v for k, v in os.environ.items() if not k.startswith(('ONPRIME', 'PRIME_', 'MAKE', 'MFLAGS'))}
        r = subprocess.run(['make', '-n', *args], cwd=ROOT, capture_output=True, text=True, env={**keep, **env})
        return r.stdout + r.stderr

    def test_make_sends_its_long_goals(self):
        rig = self.put(self.dir, 'rig.json', '{}')
        text = self.make('test', 'check', 'MUSIC=original', SATURN_RIG=rig)
        self.assertEqual(text.splitlines()[0].split(), '.venv/Scripts/python.exe tools/onprime_make.py test check MUSIC=original'.split())
        for args, env in ((['check'], {'SATURN_RIG': os.path.join(self.dir, 'none.json')}),         # anyone else's PC
                          (['check'], {'SATURN_RIG': rig, 'ONPRIME': 'here'}), (['race'], {'SATURN_RIG': rig})):
            text = self.make(*args, **env)
            self.assertIn('car_convert.py' if 'check' in args else 'race', text)
            self.assertNotIn('onprime_make', text)

    def test_only_a_whole_build_is_brought_back(self):
        here, out, track = (os.path.join(self.dir, n) for n in ('here', 'out', 'here/rips/two.bin'))
        for p, text in ((track, 'two'), (os.path.join(out, 'checkout/build/disc/track01.bin'), 'one')):
            os.makedirs(os.path.dirname(p), exist_ok=True)
            self.put(os.path.dirname(p), os.path.basename(p), text)
        with mock.patch.multiple(onprime_make, ROOT=here, CACHE=os.path.join(here, 'steps')):
            self.assertEqual(onprime_make.bring(out, 1e9), 0)               # Prime stopped it on the way
            self.assertFalse(os.path.exists(os.path.join(here, 'build')))
            self.put(out, 'links.json', json.dumps({'build/disc/track02.bin': 'rips/two.bin'}))
            self.assertEqual(onprime_make.bring(out, 1e9), 1)
        self.assertEqual(os.path.getmtime(os.path.join(here, 'build/disc/track01.bin')), 1e9)
        self.assertTrue(os.path.samefile(os.path.join(here, 'build/disc/track02.bin'), track))

    def test_a_small_file_stands_in_for_a_track(self):
        self.assertEqual(mkdisc.sectors(self.put(self.dir, 'a.bin', str(5000 * 2352))), 5000)
        self.assertEqual(mkdisc.sectors(self.put(self.dir, 'b.bin', 'x' * 3 * 2352)), 3)

    def test_a_disc_goes_with_its_tracks(self):
        self.put(self.dir, 'track01.bin', 'one')
        self.put(self.dir, 'other.bin', 'not on it')
        cue = self.put(self.dir, 'x.cue', 'FILE "track01.bin" BINARY')
        code, text = self.go(given=cue)
        self.assertEqual(code, 0, text)
        with open(os.path.join(self.share, 'got.json')) as f:
            sent = [os.path.basename(x['to']) for x in json.load(f)['files']]
        self.assertIn('track01.bin', sent)
        self.assertNotIn('other.bin', sent)


def main():
    cases = list(unittest.defaultTestLoader.loadTestsFromTestCase(Case))
    with ThreadPoolExecutor(5) as pool:         # each waits for processes of its own
        bad = [text for r in pool.map(lambda c: c.run(), cases) for _, text in r.failures + r.errors]
    print('\n'.join('FAIL ' + t for t in bad) or f'{len(cases)} tests: OK')
    sys.exit(bool(bad))


if __name__ == '__main__':
    main()
