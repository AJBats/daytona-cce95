"""Opens this branch's disc in Mednafen as a European (eu) or a US (na) Saturn, for a person to play.

usage: play.py eu|na [--check]

Mednafen gets a home of its own, build/play/REGION, with the settings and the BIOS of ~/.mednafen copied in at each
start: it keeps the region it was given, and that must not end up in the usual settings. Records and options
saved in the game stay in that home. --check starts it unseen and silent, prints what the console says, and quits: a test, so only with ONPRIME=here
(tools/emulators.py).
"""
import ctypes
import os
import shutil
import subprocess
import sys
import time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import emulators  # noqa: E402
import record_replay  # noqa: E402

EXE = os.path.join(ROOT, 'tools', 'mednafen', 'mednafen_gcc494.exe')
CUE = os.path.join(ROOT, 'build', 'disc', 'cce.cue')


def main():
    region, check = sys.argv[1], '--check' in sys.argv
    if check:
        emulators.only_with_leave('play.py --check')
    usual = os.path.expanduser('~/.mednafen')
    home = os.path.join(ROOT, 'build', 'play', region)
    ipc = os.path.join(home, f'ipc{os.getpid()}')
    os.makedirs(os.path.join(home, 'firmware'), exist_ok=True)
    os.makedirs(ipc)
    shutil.copy(os.path.join(usual, 'mednafen.cfg'), home)
    for f in os.listdir(os.path.join(usual, 'firmware')):
        shutil.copy(os.path.join(usual, 'firmware', f), os.path.join(home, 'firmware'))
    log = os.path.join(home, 'mednafen.log')
    env = dict(os.environ, MEDNAFEN_HOME=home, MEDNAFEN_ALLOWMULTI='1', MEDNAFEN_NOSTDREDIR='1')
    with open(log, 'w') as err:
        proc = subprocess.Popen([EXE, '--sound', '0' if check else '1', '-ss.region_autodetect', '0',
                                 '-ss.region_default', region, '--automation', ipc, CUE],
                                env=env, stdin=subprocess.DEVNULL, stdout=err, stderr=err,
                                creationflags=subprocess.CREATE_NO_WINDOW)
    record_replay.seq = int.from_bytes(os.urandom(3), 'big')
    for _ in range(100):
        if os.path.exists(os.path.join(ipc, 'mednafen_ack.txt')) or proc.poll() is not None:
            break
        time.sleep(0.2)
    if proc.poll() is not None:
        raise SystemExit(f'Mednafen did not start. See {log}')
    if check:
        record_replay.send(ipc, 'frame_advance 600', 'done', 120)
        print(region, record_replay.send(ipc, 'status', 'status', 20))
        record_replay.send(ipc, f'screenshot {home}/check.png'.replace(os.sep, '/'), 'screenshot', 20)
        with open(os.path.join(ipc, 'mednafen_action.txt'), 'w', newline='\n') as f:
            f.write('# end\nquit\n')
        print('exit', proc.wait(30))
        return
    record_replay.send(ipc, 'show_window', 'ok show_window')
    with open(os.path.join(ipc, 'mednafen_action.txt'), 'w', newline='\n') as f:
        f.write('# play\nrun\n')


if __name__ == '__main__':
    try:
        main()
    except (Exception, SystemExit) as e:
        if '--check' in sys.argv or not e.args:
            raise
        ctypes.windll.user32.MessageBoxW(None, str(e), 'Daytona', 0x10)
