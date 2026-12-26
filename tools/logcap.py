"""Stops an emulator whose log grows without end. On 2026-12-25 a crashed Mednafen wrote the same error until its log
was 8.6 GB, a sixth of what all of Daytona may use (tools/disk_cap.py).

    logcap.watch(proc, path)    right after Popen(..., stderr=open(path, 'w'))

Past LIMIT bytes the process is killed and the log says so in its last line, so a tool that polls the process sees
that it exited, as after any crash.
"""
import threading
import time

LIMIT = 50_000_000


def size(path):
    with open(path, 'rb') as f:         # by a handle: a directory entry's size lags behind an open file's
        return f.seek(0, 2)


def watch(proc, path, limit=LIMIT, every=1.0):
    def run():
        while proc.poll() is None:
            try:
                if size(path) > limit:
                    proc.kill()
                    proc.wait()
                    with open(path, 'a') as f:
                        f.write(f'\nlogcap: stopped, this log went past {limit / 1e6:.0f} MB\n')
                    return
            except OSError:
                pass
            time.sleep(every)
    t = threading.Thread(target=run, daemon=True)
    t.start()
    return t
