"""Tests tools/housekeep.py, tools/disk_cap.py's limits, tools/logcap.py and tools/bot_med.py's homes on a throwaway
repository with a worktree, in a temporary folder. usage: test_housekeep.py"""
import json
import os
import shutil
import subprocess
import sys
import tempfile
import time
import unittest
from unittest import mock

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import bot_med  # noqa: E402
import disk_cap  # noqa: E402
import housekeep as hk  # noqa: E402
import logcap  # noqa: E402

DAY = 86400


class Case(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.tmp = tempfile.TemporaryDirectory(ignore_cleanup_errors=True)
        cls.addClassCleanup(cls.tmp.cleanup)
        cls.home = os.path.join(os.path.realpath(cls.tmp.name), 'daytona')
        cls.main, cls.tree = (os.path.join(cls.home, n) for n in ('Main', 'Main-x'))
        os.makedirs(cls.main)
        git = lambda *a: subprocess.run(['git', '-C', cls.main, '-c', 'user.name=t', '-c', 'user.email=t', *a], check=True,
                                        capture_output=True)
        git('init', '-q')
        git('commit', '-q', '--allow-empty', '-m', 'x')
        git('worktree', 'add', '-q', cls.tree)
        was = disk_cap.REPO
        cls.addClassCleanup(lambda: setattr(disk_cap, 'REPO', was))
        disk_cap.REPO = cls.main
        cls.trees = disk_cap.worktrees()

    def tearDown(self):
        for tree in (self.main, self.tree):
            if os.path.exists(os.path.join(tree, 'build')):
                shutil.rmtree(os.path.join(tree, 'build'))

    def file(self, *path, size=1000, days=0.0):
        p = os.path.join(*path)
        os.makedirs(os.path.dirname(p), exist_ok=True)
        with open(p, 'wb') as f:
            f.write(b'x' * size)
        self.age(p, days)
        return p

    def age(self, p, days):
        t = time.time() - days * DAY
        os.utime(p, (t, t))

    def scratch(self, name, days, tree=None, size=1000):
        top = os.path.join(tree or self.main, 'build', 'scratch', name)
        self.file(top, 'run', 'dump.bin', size=size, days=days)
        self.age(os.path.join(top, 'run'), days)
        self.age(top, days)
        return top

    def disc(self, name, days, tree=None):
        build = os.path.join(tree or self.main, 'build')
        rip = self.file(self.home, 'rips', 'track02.bin')
        d, f = os.path.join(build, 'disc_' + name), os.path.join(build, 'cce_files_' + name)
        self.file(d, 'track01.bin', days=days)
        os.link(rip, os.path.join(d, 'track02.bin'))
        self.file(d, 'cce.cue', days=days)
        self.file(f, 'DAYTONA', '0', days=days)
        self.file(f, 'PATCHED.txt', days=days)
        for p in (rip, os.path.join(f, 'DAYTONA'), f, d):
            self.age(p, days)
        return d, f, rip

    def unit(self, name, hours, *files, tree=None):
        """A folder straight under build/, last written these hours ago."""
        top = os.path.join(tree or self.main, 'build', name)
        for f in files or ('dump.bin',):
            self.file(top, *f.split('/'), days=hours / 24)
        for d, _, _ in os.walk(top):
            self.age(d, hours / 24)
        return top

    def sweep(self, dry=False, commands='x', state=None):
        return hk.sweep(self.trees, dry, commands=commands, state=state)

    def left(self, top):
        return sorted(os.path.relpath(os.path.join(d, f), top).replace(os.sep, '/') for d, _, fs in os.walk(top) for f in fs)

    def test_raw_output_goes_wherever_it_is(self):
        files = ('go.py', 'run/a.bin', 'run/b.png', 'run/state.mcs', 'notes.md', 'run/table.csv')
        a, b = self.unit('odd name', 13, *files), self.unit('proof', 13, *files, tree=self.tree)
        c, new = self.unit('scratch/t', 13, *files), self.unit('new', 11, *files)
        self.sweep(dry=True)
        self.assertEqual(self.left(a), sorted(files))
        self.sweep()
        for p in (a, b, c):
            self.assertEqual(self.left(p), ['go.py', 'notes.md', 'run/table.csv'])
        self.assertEqual(self.left(new), sorted(files))
        with open(os.path.join(self.main, 'build', 'housekeep.log'), encoding='utf-8') as f:
            self.assertIn(a, f.read())

    def test_one_late_write_holds_the_whole_folder(self):
        top = self.unit('a', 30, 'x/old.bin', 'y/old.bin')
        self.file(top, 'y', 'new.log', days=0)
        self.sweep()
        self.assertEqual(self.left(top), ['x/old.bin', 'y/new.log', 'y/old.bin'])

    def test_large_notes_go_and_scripts_stay(self):
        top = self.unit('a', 13, 'go.py', 'small.log', 'big.log')
        self.file(top, 'big.log', size=1_100_000, days=1)
        many = self.unit('b', 13, 'go.py', *(f't{i}.csv' for i in range(30)))
        for i in range(30):
            self.file(many, f't{i}.csv', size=900_000, days=1)
        for p in (top, many):
            self.age(p, 1)
        self.sweep()
        self.assertEqual(self.left(top), ['go.py', 'small.log'])
        self.assertEqual(self.left(many), ['go.py'])

    def test_loose_files_go(self):
        old, new = self.file(self.main, 'build', 'shot.png', days=1), self.file(self.main, 'build', 'new.png')
        note = self.file(self.main, 'build', 'run.sh', days=9)
        own = self.file(self.main, 'build', 'housekeep.on', days=9)
        self.sweep()
        self.assertEqual([os.path.exists(p) for p in (old, new, note, own)], [False, True, True, True])

    def test_products_and_saves_stay(self):
        tops = [self.unit(n, 900) for n in ('disc', 'cce_files', 'bot', 'release', 'race', 'mednafen_wheel')]
        self.sweep()
        self.assertTrue(all(self.left(p) == ['dump.bin'] for p in tops))

    def test_the_main_folders_proof_stays(self):
        main, other = self.unit('proof', 99), self.unit('proof', 99, tree=self.tree)
        self.sweep()
        self.assertEqual((self.left(main), self.left(other)), (['dump.bin'], []))

    def test_what_was_there_before_stays(self):
        old, new = self.unit('old', 90), self.unit('new', 90, 'made.bin', 'moved_in.bin')
        was = lambda st: hk.SINCE - 1 if st.st_ino in before else hk.SINCE + 1
        before = {os.stat(p).st_ino for p in (old, os.path.join(new, 'moved_in.bin'))}
        with mock.patch.object(hk, 'born', was):
            self.sweep()
        self.assertEqual(self.left(old), ['dump.bin'])
        self.assertEqual(self.left(new), ['moved_in.bin'])

    def test_a_file_made_now_is_new(self):
        self.assertLess(abs(hk.born(os.stat(self.file(self.main, 'x', days=99))) - time.time()), 60)

    def test_what_is_someones_own_stays(self):
        top = self.unit('a', 200, 'alan_states/spot.mcs', 'user_save.mcs', 'x.mcs')
        scratch, own = self.unit('scratch/b', 200, 'Alan/spot.mcs', 'x.mcs'), self.unit('alans', 200)
        self.sweep()
        self.assertEqual(self.left(top), ['alan_states/spot.mcs', 'user_save.mcs'])
        self.assertEqual(self.left(scratch), ['Alan/spot.mcs'])
        self.assertEqual(self.left(own), ['dump.bin'])

    def test_a_finished_scratch_folder_goes_but_its_scripts(self):
        old, new = self.unit('scratch/old', 73, 'run.log', 'a.bin'), self.unit('scratch/new', 71, 'run.log', 'a.bin')
        wrote = self.unit('scratch/wrote', 73, 'x/go.py', 'x/race.c', 'run.log', 'a.bin')
        gone, _ = self.sweep()
        self.assertFalse(os.path.exists(old))
        self.assertEqual(self.left(new), ['run.log'])
        self.assertEqual(self.left(wrote), ['x/go.py'], 'a script may be the only copy')
        self.assertEqual({os.path.basename(g[0]) for g in gone}, {'old', 'new', 'wrote'})

    def test_what_the_saturn_showed_stays(self):
        import hw
        top = self.unit('scratch/a', 200, 'shot.png', 'made.png', 'run.mkv', 'photos_hw/1.png', 'hw_menu.png', 'shw.png')
        loose = [self.file(self.main, 'build', n, days=9) for n in ('hw_test_1.png', 'x.png', 'seen.png')]
        for p in (os.path.join(top, 'shot.png'), os.path.join(top, 'shot.png'), loose[2]):
            hw.from_saturn(p)
        self.age(os.path.join(top, 'FROM_SATURN.txt'), 9)
        self.age(top, 9)
        self.sweep()
        self.assertEqual(self.left(top), ['FROM_SATURN.txt', 'hw_menu.png', 'photos_hw/1.png', 'run.mkv', 'shot.png'])
        self.assertEqual([os.path.exists(p) for p in loose], [True, False, True])
        with open(os.path.join(top, 'FROM_SATURN.txt')) as f:
            self.assertEqual(f.read(), 'shot.png\n')

    def test_a_recording_goes_once_its_question_is_answered(self):
        result = self.file(self.main, 'docs', 'x.md')
        top = self.unit('scratch/a', 40, 'shot.png', 'run.mkv', 'photos_hw/1.png', 'photos_hw/go.py', 'dump.bin')
        self.file(top, 'FROM_SATURN.txt')
        with open(os.path.join(top, 'FROM_SATURN.txt'), 'w') as f:
            f.write('shot.png\n')
        kept, alans = self.unit('kept_hw', 40), self.unit('alan_hw', 40)
        self.file(kept, 'KEEP')
        with mock.patch.object(hk, 'running', lambda: 'x'), mock.patch('builtins.print') as said:
            hk.answered([top], self.trees, os.path.join(self.main, 'docs', 'none.md'), False)
            hk.answered([top], self.trees, os.path.join(top, 'dump.bin'), False)
            self.assertEqual(len(self.left(top)), 6, 'no answer written')
            hk.note_waiting(self.trees)
            hk.tell_waiting(self.trees)
            self.assertIn('kept_hw', str(said.mock_calls))
            self.assertIn(os.path.basename(top), str(said.mock_calls))
            hk.answered([top, kept, alans, os.path.join(self.main, 'build')], self.trees, result, False)
        self.assertEqual(self.left(top), ['dump.bin', 'photos_hw/go.py'])
        self.assertEqual((self.left(kept), self.left(alans)), (['KEEP', 'dump.bin'], ['dump.bin']))

    def test_keep(self):
        day = lambda n: time.strftime('%Y-%m-%d', time.localtime(time.time() + n * DAY))
        cases = {'plain': ('', 1, True), 'plain_old': ('', 8, False), 'dated': (f'until {day(2)}: for a look', 1, True),
                 'past': (f'until {day(-2)}: for a look', 5, False), 'far': (f'until {day(300)}: x', 15, False),
                 'his': (f"until {day(300)}: Alan's laps", 99, True), 'nonsense': ('until 2026-99-99: x', 1, True)}
        for name, (line, written, _) in cases.items():
            top = self.unit(name, 100)
            with open(os.path.join(top, 'KEEP'), 'w') as f:
                f.write(line)
            self.age(os.path.join(top, 'KEEP'), written)
            self.age(top, 4)
        _, stay = self.sweep()
        for name, (_, _, holds) in cases.items():
            top = os.path.join(self.main, 'build', name)
            self.assertEqual(os.path.exists(os.path.join(top, 'dump.bin')), holds, name)
            self.assertEqual(top in {s[0] for s in stay}, holds, name)

    def test_tight_limits(self):
        a, b = self.unit('a', 4), self.unit('b', 4, tree=self.tree)
        roomy = {'total': 0, 'trees': {self.tree: 0}}
        self.sweep(state=roomy)
        self.assertEqual([self.left(a), self.left(b)], [['dump.bin']] * 2)
        self.sweep(state={'total': 0, 'trees': {self.tree: 2.5 * hk.GB}})
        self.assertEqual([self.left(a), self.left(b)], [['dump.bin'], []])
        self.sweep(state={'total': 41 * hk.GB, 'trees': {}})
        self.assertEqual(self.left(a), [])

    def test_what_stays(self):
        checkout, used, opened = (self.scratch(n, 9) for n in ('checkout', 'used', 'opened'))
        self.file(checkout, 'sub', '.git', days=9)
        for p in (os.path.join(checkout, 'sub'), checkout):
            self.age(p, 9)
        with open(os.path.join(opened, 'run', 'dump.bin'), 'rb'):
            _, stay = self.sweep(commands=hk.spelt('python x.py ' + used + '\\run\\cce.cue'))
        self.assertEqual({s[0] for s in stay}, {checkout, used, opened})
        for p in (checkout, used, opened):
            self.assertTrue(os.path.exists(os.path.join(p, 'run', 'dump.bin')), p)

    def test_nothing_goes_when_programs_cannot_be_listed(self):
        old, file = self.scratch('old', 9), self.file(self.main, 'build', 'a.png', days=9)
        with mock.patch.object(hk, 'running', lambda: None):
            hk.sweep(self.trees, False)
        self.assertTrue(os.path.exists(old) and os.path.exists(file))

    def test_links_are_not_followed(self):
        outside = self.file(self.home, 'outside', 'rip.bin')
        for old, days in ((self.scratch('old', 9), 9), (self.unit('odd', 13), 13 / 24)):
            subprocess.run(['cmd', '/c', 'mklink', '/J', os.path.join(old, 'j'), os.path.dirname(outside)], check=True,
                           capture_output=True)
            os.link(outside, os.path.join(old, 'rip.bin'))
            self.age(outside, 9)
            self.age(old, days)
        self.sweep()
        self.assertFalse(os.path.exists(os.path.join(self.main, 'build', 'odd', 'rip.bin')))
        self.assertFalse(os.path.exists(os.path.join(self.main, 'build', 'scratch', 'old')))
        self.assertEqual(os.path.getsize(outside), 1000)

    def test_discs(self):
        old, files, rip = self.disc('old', 0.6)
        new, new_files, _ = self.disc('new', 0.3, self.tree)
        self.age(rip, 9)
        plain = os.path.dirname(self.file(self.main, 'build', 'disc', 'track01.bin', days=30))
        self.sweep()
        self.assertEqual([os.path.exists(p) for p in (old, files, new, new_files, plain)], [False, False, True, True, True])
        self.assertEqual(os.path.getsize(rip), 1000)

    def test_done(self):
        now, sub = self.unit('scratch/now', 0, 'go.py', 'a.bin'), self.unit('t', 0, 'one/a.bin', 'two/a.bin')
        kept, disc = self.unit('kept', 0, 'a.bin', 'KEEP'), self.unit('disc', 0)
        with mock.patch.object(hk, 'running', lambda: 'x'):
            hk.done([now, os.path.join(sub, 'one'), kept, disc, os.path.join(self.main, 'build', 'scratch'), self.home],
                    self.trees, False)
        self.assertEqual([self.left(p) for p in (now, sub, kept, disc)],
                         [['go.py'], ['two/a.bin'], ['KEEP', 'a.bin'], ['dump.bin']])

    def test_whose_folder_a_program_means(self):
        d = 'C:\\p\\daytona\\DaytonaDecompV2'
        named = lambda line: hk.named(d + '-ai\\build\\proof', d + '-ai', hk.spelt('x\0' + line + '\0'))
        self.assertTrue(named('python tools/x.py build/proof/a'), 'from any checkout')
        self.assertTrue(named(d + '-ai\\.venv\\python.exe x.py build/proof'))
        self.assertTrue(named(d + '\\tools\\mednafen.exe --automation build/proof/ipc'), 'the main checkout\'s emulator')
        self.assertFalse(named(d + '-mp\\.venv\\python.exe x.py build/proof'), 'another worktree\'s')
        self.assertFalse(named(d + '-ai\\.venv\\python.exe x.py build/proof2'))

    def test_a_check_clears_before_it_refuses(self):
        top = self.unit('a', 13)
        self.file(top, 'dump.bin', size=5_000_000, days=1)
        self.age(top, 1)
        self.file(self.main, 'build', 'housekeep.on')
        cache = os.path.join(self.main, 'build', 'disk_cap.json')
        with mock.patch.object(disk_cap, 'STOP_GB', 4_500_000 / disk_cap.GB), mock.patch.object(hk, 'running', lambda: 'x'):
            self.assertEqual(disk_cap.check(self.trees, cache), 0)
            self.file(self.main, 'build', 'b', 'dump.bin', size=5_000_000)
            os.remove(cache)            # else the count just made still holds
            self.assertEqual(disk_cap.check(self.trees, cache), 1)

    def test_a_check_starts_a_run_once_an_hour(self):
        self.file(self.main, 'build', 'x', 'y')
        cache = os.path.join(self.main, 'build', 'disk_cap.json')
        with mock.patch.object(hk.subprocess, 'Popen') as started:
            hk.start_if_due(self.trees)
            self.assertEqual(started.call_count, 0, 'not switched on')
            self.file(self.main, 'build', 'housekeep.on')
            for _ in range(3):
                hk.start_if_due(self.trees)
            self.assertEqual(started.call_count, 1)

    def step(self, name, days, *blobs):
        steps = os.path.join(self.main, 'build', 'steps')
        for b in blobs:
            self.file(steps, 'blobs', b, size=400, days=days)
        path = self.file(steps, 'tool-1', name + '.json', days=days)
        with open(path, 'w') as f:
            json.dump({'outputs': {'<out>/' + b: b for b in blobs}}, f)
        self.age(path, days)
        return [os.path.join(steps, 'blobs', b) for b in blobs] + [path]

    def test_build_steps_go_when_unused(self):
        old, new = self.step('old', 15, 'a', 'both'), self.step('new', 1, 'b', 'both')
        self.sweep(dry=True)
        self.assertTrue(all(map(os.path.exists, old + new)))
        self.sweep()
        self.assertEqual([os.path.exists(p) for p in old], [False, True, False])
        self.assertTrue(all(map(os.path.exists, new)))

    def test_build_steps_over_their_size_go_oldest_first(self):
        old, new = self.step('old', 2, 'a'), self.step('new', 1, 'b')
        was, hk.STEPS_GB = hk.STEPS_GB, 700 / hk.GB
        try:
            self.sweep()
        finally:
            hk.STEPS_GB = was
        self.assertEqual([os.path.exists(p) for p in old + new], [False, False, True, True])

    def test_a_removal_cut_short_is_finished(self):
        left = self.scratch('old', 0) + hk.GOING
        os.rename(left[:-len(hk.GOING)], left)
        self.sweep()
        self.assertFalse(os.path.exists(left))

    def test_limits(self):
        self.file(self.tree, 'build', 'big', 'dump.bin', size=5000)
        cache = os.path.join(self.main, 'build', 'disk_cap.json')
        self.file(self.main, 'build', 'x', 'y')
        was = disk_cap.WORKTREE_STOP_GB, disk_cap.STOP_GB
        try:
            self.assertEqual(disk_cap.check(self.trees, cache), 0)
            disk_cap.WORKTREE_STOP_GB = 4000 / disk_cap.GB
            self.assertEqual(disk_cap.check(self.trees, cache), 0, 'the main folder goes on')
            disk_cap.REPO = self.tree
            self.assertEqual(disk_cap.check(self.trees, cache), 1, 'the full worktree stops')
            disk_cap.REPO, disk_cap.STOP_GB = self.main, 4000 / disk_cap.GB
            self.assertEqual(disk_cap.check(self.trees, cache), 1)
        finally:
            disk_cap.WORKTREE_STOP_GB, disk_cap.STOP_GB = was

    def vanishing(self, *names):
        """os.lstat, where files of these names are gone by the time they are looked at."""
        real = os.lstat

        def lstat(path, *a, **k):
            if os.path.basename(os.fspath(path)) in names:
                raise FileNotFoundError(2, 'No such file or directory', path)
            return real(path, *a, **k)
        return mock.patch('os.lstat', lstat)

    def test_a_file_that_vanishes_is_passed_over(self):
        old, busy = self.scratch('old', 5), self.scratch('busy', 5, tree=self.tree)
        self.file(busy, 'run', 'action.txt.tmp', days=5)
        for p in (os.path.join(busy, 'run'), busy):
            self.age(p, 5)
        with self.vanishing('action.txt.tmp'):
            self.sweep()
            self.assertGreater(disk_cap.count(self.trees)['total'], 0)
        self.assertFalse(os.path.exists(old))
        self.assertTrue(os.path.exists(busy), 'a program is at work in it')

    def test_a_count_passes_over_what_vanishes(self):
        gone = self.file(self.main, 'build', 'gone', 'a.bin')
        self.file(self.main, 'build', 'here', 'a.bin')
        with self.vanishing('gone'):
            built = disk_cap.count(self.trees)['build']
        self.assertIn(os.path.join(self.main, 'build', 'here'), built)
        self.assertNotIn(os.path.dirname(gone), built)

    def test_a_folder_that_cannot_be_read_stays(self):
        top = self.scratch('shut', 5)
        real = os.scandir

        def scandir(path):
            if os.path.basename(path) == 'run':
                raise PermissionError(13, 'Access is denied', path)
            return real(path)
        with mock.patch('os.scandir', scandir):
            self.sweep()
        self.assertTrue(os.path.exists(top))

    def test_nothing_wrong_here_stops_a_build(self):
        for args, stops in ((['--if-due'], False), ([], True)):
            with mock.patch.object(sys, 'argv', ['housekeep.py'] + args), \
                    mock.patch.object(hk.disk_cap, 'worktrees', side_effect=OSError('broken')):
                if stops:
                    self.assertRaises(OSError, hk.main)
                else:
                    hk.main()

    def test_a_home_links_the_bios(self):
        src = os.path.join(self.home, 'src')
        bios = self.file(src, 'firmware', 'bios.bin')
        self.file(src, 'mednafen.cfg')
        was, bot_med.HOME = bot_med.HOME, os.path.join(self.home, 'h')
        env = os.environ.get('MEDNAFEN_HOME')
        os.environ['MEDNAFEN_HOME'] = src
        try:
            bot_med.make_home()
        finally:
            bot_med.HOME = was
            os.environ.pop('MEDNAFEN_HOME')
            if env:
                os.environ['MEDNAFEN_HOME'] = env
        home = os.path.join(self.home, 'h')
        self.assertTrue(os.path.samefile(bios, os.path.join(home, 'firmware', 'bios.bin')))
        self.assertFalse(os.path.samefile(os.path.join(src, 'mednafen.cfg'), os.path.join(home, 'mednafen.cfg')))

    def test_a_log_without_end_is_stopped(self):
        path = os.path.join(self.home, 'stderr.txt')
        with open(path, 'w') as err:
            proc = subprocess.Popen([sys.executable, '-c', 'import sys\nwhile 1: sys.stderr.write("e" * 1000)'], stderr=err)
            logcap.watch(proc, path, limit=1_000_000, every=0.05)
            try:
                proc.wait(timeout=20)
            finally:
                proc.kill()
        time.sleep(0.3)
        with open(path, 'rb') as f:
            self.assertIn(b'logcap: stopped', f.read()[-200:])


if __name__ == '__main__':
    unittest.main()
