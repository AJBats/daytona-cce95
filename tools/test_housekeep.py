"""Tests tools/housekeep.py, tools/disk_cap.py's limits, tools/logcap.py and tools/bot_med.py's homes on a throwaway
repository with a worktree, in a temporary folder. usage: test_housekeep.py"""
import json
import os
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
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory(ignore_cleanup_errors=True)
        self.home = os.path.join(os.path.realpath(self.tmp.name), 'daytona')
        self.main, self.tree = (os.path.join(self.home, n) for n in ('Main', 'Main-x'))
        os.makedirs(self.main)
        git = lambda *a: subprocess.run(['git', '-C', self.main, '-c', 'user.name=t', '-c', 'user.email=t', *a], check=True,
                                        capture_output=True)
        git('init', '-q')
        git('commit', '-q', '--allow-empty', '-m', 'x')
        git('worktree', 'add', '-q', self.tree)
        self.was = disk_cap.REPO
        disk_cap.REPO = self.main
        self.trees = disk_cap.worktrees()

    def tearDown(self):
        disk_cap.REPO = self.was
        self.tmp.cleanup()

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
        for p in (os.path.join(f, 'DAYTONA'), f, d):
            self.age(p, days)
        real, hk.time.time = hk.time.time, lambda: real() - days * DAY
        try:
            hk.record(d, f)
        finally:
            hk.time.time = real
        return d, f, rip

    def sweep(self, dry=False, commands=''):
        return hk.sweep(self.trees, dry, commands=commands)

    def test_scratch_goes_by_age(self):
        old, new = self.scratch('old', 4), self.scratch('new', 1, self.tree)
        self.sweep(dry=True)
        self.assertTrue(os.path.exists(old))
        gone, _ = self.sweep()
        self.assertEqual([g[0] for g in gone], [old])
        self.assertFalse(os.path.exists(old))
        self.assertTrue(os.path.exists(new))
        with open(os.path.join(self.main, 'build', 'housekeep.log'), encoding='utf-8') as f:
            self.assertIn(old, f.read())

    def test_scratch_over_its_size_goes_oldest_first(self):
        a, b, c = self.scratch('a', 2, size=400), self.scratch('b', 1, size=400), self.scratch('c', 0, size=900)
        was, hk.SCRATCH_GB = hk.SCRATCH_GB, 1300 / hk.GB
        try:
            self.sweep()
        finally:
            hk.SCRATCH_GB = was
        self.assertEqual([os.path.exists(p) for p in (a, b, c)], [False, True, True])

    def test_what_stays(self):
        kept, checkout, used, opened = (self.scratch(n, 9) for n in ('kept', 'checkout', 'used', 'opened'))
        self.file(kept, 'KEEP', days=9)
        self.file(checkout, 'sub', '.git', days=9)
        with open(os.path.join(opened, 'run', 'dump.bin'), 'rb'):
            _, stay = self.sweep(commands=hk.spelt('python x.py ' + used + '\\run\\cce.cue'))
        self.assertEqual({s[0] for s in stay}, {kept, checkout, used, opened})
        for p in (kept, checkout, used, opened):
            self.assertTrue(os.path.exists(os.path.join(p, 'run', 'dump.bin')), p)

    def test_nothing_goes_when_programs_cannot_be_listed(self):
        old, was = self.scratch('old', 9), hk.running
        hk.running = lambda: None
        try:
            hk.sweep(self.trees, False)
        finally:
            hk.running = was
        self.assertTrue(os.path.exists(old))

    def test_links_are_not_followed(self):
        old, outside = self.scratch('old', 9), self.file(self.home, 'outside', 'rip.bin')
        subprocess.run(['cmd', '/c', 'mklink', '/J', os.path.join(old, 'j'), os.path.dirname(outside)], check=True,
                       capture_output=True)
        os.link(outside, os.path.join(old, 'run', 'rip.bin'))
        for p in (os.path.join(old, 'run'), old, outside):
            self.age(p, 9)
        self.sweep()
        self.assertFalse(os.path.exists(old))
        self.assertEqual(os.path.getsize(outside), 1000)

    def test_discs(self):
        old, files, rip = self.disc('old', 3)
        new, _, _ = self.disc('new', 1, self.tree)
        changed, _, _ = self.disc('changed', 3)
        self.file(changed, 'track01.bin', size=5, days=3)
        states, _, _ = self.disc('states', 3)
        self.file(states, 'race.mcs', days=3)
        plain = os.path.dirname(self.file(self.main, 'build', 'disc', 'track01.bin', days=30))
        by_hand = os.path.dirname(self.file(self.main, 'build', 'disc_copy', 'track01.bin', days=30))
        self.sweep()
        self.assertEqual([os.path.exists(p) for p in (old, files, new, changed, states, plain, by_hand)],
                         [False, False, True, True, True, True, True])
        self.assertEqual(os.path.getsize(rip), 1000)

    def test_files_changed_after_their_disc_stay(self):
        old, files, _ = self.disc('old', 3)
        self.file(files, 'NEW.BIN', days=1)
        self.sweep()
        self.assertEqual([os.path.exists(old), os.path.exists(files)], [False, True])

    def test_the_default_disc_is_not_recorded(self):
        self.file(self.main, 'build', 'disc', 'track01.bin')
        hk.record(os.path.join(self.main, 'build', 'disc'), os.path.join(self.main, 'build', 'cce_files'))
        self.assertFalse(os.path.exists(os.path.join(self.main, 'build', 'made_discs')))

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
