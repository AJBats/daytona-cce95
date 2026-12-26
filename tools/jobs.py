"""Runs a build step's work on a few processes at once, for steps that tools/cached.py may be keeping.

cached.py sees the files its own process opens. So each worker notes the files of the repository it
opens, and run() opens them once here, where cached.py sees them too.

BUILD_JOBS says how many processes (4): the PC has more processors, but its memory is shared with the other
worktrees' builds and emulators.
"""
import importlib
import multiprocessing
import os
import sys

JOBS = int(os.environ.get('BUILD_JOBS') or 4)
_opened = set()


def _note(event, args):
    if event == 'open' and isinstance(args[0], str) and not args[0].endswith(('.py', '.pyc')):
        _opened.add(os.path.abspath(args[0]))


def _start():
    sys.addaudithook(_note)


def _call(work):
    fn, job = work
    _opened.clear()
    out = fn(job)
    return out, sorted(_opened), [n for n, m in list(sys.modules.items()) if getattr(m, '__file__', None)]


def run(fn, work):
    """[fn(job) for each job], in order. fn is a module's function, not __main__'s."""
    root = os.path.dirname(os.path.dirname(os.path.abspath(__file__))) + os.sep
    # numpy's own threads would take every processor in each worker
    os.environ.setdefault('OPENBLAS_NUM_THREADS', '1')
    results, files, modules = [], set(), set()
    with multiprocessing.Pool(min(len(work), JOBS), _start) as pool:
        for out, opened, loaded in pool.imap(_call, [(fn, job) for job in work]):
            results.append(out)
            files.update(opened)
            modules.update(loaded)
    for path in sorted(files):
        if path.startswith(root) and os.path.isfile(path):
            open(path, 'rb').close()
    for name in sorted(modules - set(sys.modules)):
        spec = importlib.util.find_spec(name) if '.' not in name and not name.startswith('_') else None
        if spec and (spec.origin or '').startswith(os.path.join(root, 'tools')):
            importlib.import_module(name)       # a tool that only the work imports: cached.py keeps its hash
    return results
