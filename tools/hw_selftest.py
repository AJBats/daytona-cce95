"""The self-playing test disc on the rig's Saturn: deploy (it boots), record OBS for <seconds> with a
screenshot every 10 s beside it, then power off. Run from PowerShell in the repo, with the lock held
(hw.py lock daytona, and the real lock file by hand). usage: hw_selftest.py <out dir> <seconds> [disc]"""
import os
import subprocess
import sys
import threading
import time

PY = os.path.join('.venv', 'Scripts', 'python.exe')
out, secs = sys.argv[1], int(sys.argv[2])
disc = sys.argv[3] if len(sys.argv) > 3 else 'build/disc_autotest'
os.makedirs(out, exist_ok=True)


def hw(*args):
    r = subprocess.run([PY, '-I', 'tools/hw.py', *args], capture_output=True, text=True)
    print(f'hw.py {" ".join(args)}: {r.returncode} {r.stdout.strip()} {r.stderr.strip()}', flush=True)
    return r


start = time.monotonic()
if hw('deploy', disc, '--as', 'daytona', '--out', os.path.join(out, 'boot.png')).returncode:
    sys.exit(1)
print(f'booted after {time.monotonic() - start:.0f} s', flush=True)
done = threading.Event()


def shots():
    k = 0
    while not done.wait(10):
        k += 1
        hw('shot', '--out', os.path.join(out, f's{k:03d}.png'))


th = threading.Thread(target=shots)
th.start()
try:
    hw('record', str(secs), '--out', os.path.join(out, 'run.mkv'), '--as', 'daytona')
finally:
    done.set()
    th.join()
    hw('power', 'off', '--as', 'daytona')
