"""Tests tools/emulators.py with sleeping processes for emulators, on a list of its own. usage: test_emulators.py"""
import os
import subprocess
import sys
import tempfile
import threading
import time
import unittest
from unittest import mock

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import emulators as em  # noqa: E402

SLEEP = [sys.executable, '-c', 'import time; time.sleep(60)']


class Case(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        for name, value in (('FILE', os.path.join(self.tmp.name, 'e.json')), ('LOOK_S', 0.05), ('TREE', 'here'), ('_kept', [])):
            p = mock.patch.object(em, name, value)
            p.start()
            self.addCleanup(p.stop)
        here = mock.patch.dict(os.environ, ONPRIME='here')
        here.start()
        self.addCleanup(here.stop)
        em._mine.running = []
        self.procs, self.threads = [], []
        self.addCleanup(self.end)

    def end(self):
        while self.procs or any(t.is_alive() for t in self.threads):    # one that ends lets the next that waits start
            while self.procs:
                self.stop(self.procs.pop())
            time.sleep(0.02)

    def stop(self, proc):
        proc.kill()
        proc.wait()

    def start(self, name='x', tree='here'):
        """One started in a thread of its own, as separate tests are: the thread, and the list its process comes in."""
        got = []

        def run():
            got.append(em.start(SLEEP, name))
            self.procs.append(got[0])
        with mock.patch.object(em, 'TREE', tree):
            t = threading.Thread(target=run, daemon=True)
            self.threads.append(t)
            t.start()
            t.join(1.5)
        return t, got

    def held(self):
        with em.book() as b:
            return len(b['held']), len(b['waiting'])

    def until(self, what):
        end = time.time() + 20
        while not what() and time.time() < end:
            time.sleep(0.05)
        self.assertTrue(what())

    def test_none_starts_here_without_leave(self):
        for value in ('', 'no'):
            with mock.patch.dict(os.environ, ONPRIME=value), mock.patch.object(em.subprocess, 'Popen') as popen:
                for begin in (lambda: em.start(SLEEP, 'x'), lambda: em.together(2, 'x').__enter__()):
                    with self.assertRaises(SystemExit) as e:
                        begin()
                    self.assertEqual(e.exception.code, em.NO_RESULT)
                popen.assert_not_called()
                em.start(SLEEP, 'a window', played=True)
                popen.assert_called_once()
        self.assertEqual(self.held(), (0, 0))

    def test_a_worktree_has_three(self):
        first = [self.start(f'n{i}') for i in range(3)]
        self.assertEqual([len(g) for _, g in first], [1, 1, 1])
        _, fourth = self.start('fourth')
        self.assertEqual((fourth, self.held()), ([], (3, 1)))
        self.stop(first[1][1][0])
        self.until(lambda: fourth)
        self.assertEqual(self.held(), (3, 0))

    def test_all_have_eight_and_wait_in_turn(self):
        with mock.patch.object(em, 'TOTAL', 2):
            _, a = self.start('a', 'one')
            self.start('b', 'two')
            _, c = self.start('c', 'three')
            _, d = self.start('d', 'four')
            self.assertEqual((c, d), ([], []))
            self.stop(a[0])
            self.until(lambda: c)
            self.assertEqual((d, self.held()), ([], (2, 1)))

    def test_one_worktrees_limit_holds_nobody_else(self):
        for i in range(3):
            self.start(str(i))
        _, waits = self.start('waits')
        _, other = self.start('other', 'elsewhere')
        self.assertEqual((len(waits), len(other)), (0, 1))

    def test_two_together_wait_without_holding_one(self):
        procs = [self.start(str(i))[1][0] for i in range(2)]
        pair = []

        def race():
            with em.together(2, 'race'):
                pair.extend(em.start(SLEEP, f'race {i}') for i in range(2))
                self.procs.extend(pair)
        t = threading.Thread(target=race, daemon=True)
        t.start()
        time.sleep(0.5)
        self.assertEqual((pair, self.held()), ([], (2, 1)), 'one has room: it is not taken')
        self.stop(procs[0])
        self.until(lambda: len(pair) == 2)
        t.join(10)
        self.assertEqual(self.held(), (3, 0))

    def test_room_not_used_goes_back(self):
        with em.together(2, 'race'):
            self.procs.append(em.start(SLEEP, 'one'))
            self.assertEqual(self.held(), (2, 0))
        self.assertEqual(self.held(), (1, 0))

    def test_a_thread_with_one_running_does_not_wait(self):
        with mock.patch.object(em, 'PER_TREE', 1):
            self.procs += [em.start(SLEEP, 'one'), em.start(SLEEP, 'two')]
        self.assertEqual(self.held(), (2, 0))

    def test_waiting_ends(self):
        with mock.patch.object(em, 'PER_TREE', 0), mock.patch.object(em, 'PATIENCE', 0.3):
            self.procs.append(em.start(SLEEP, 'x'))
        self.assertEqual(self.held(), (1, 0))

    def test_who_has_died_holds_nothing(self):
        code = ('import emulators as em, os; em.FILE = os.sys.argv[1]; em.take(2, "gone"); '
                'b = em.book(); e = b.__enter__(); e["waiting"].append(em.entry("k", "gone")); b.__exit__(None, None, None)')
        subprocess.run([sys.executable, '-c', code, em.FILE], check=True, cwd=os.path.dirname(os.path.abspath(__file__)))
        with open(em.FILE) as f:
            self.assertEqual(f.read().count('"gone"'), 3)
        self.assertEqual(self.held(), (0, 0))

    def test_a_start_that_fails_gives_its_room_back(self):
        with self.assertRaises(OSError):
            em.start([os.path.join(self.tmp.name, 'none.exe')], 'x')
        self.assertEqual(self.held(), (0, 0))

    def test_a_broken_list_stops_nobody(self):
        with open(em.FILE, 'w') as f:
            f.write('{')
        self.procs.append(em.start(SLEEP, 'x'))
        with mock.patch.object(em, 'book', side_effect=OSError('no')):
            em._mine.running = []
            self.procs.append(em.start(SLEEP, 'y'))


if __name__ == '__main__':
    unittest.main()
