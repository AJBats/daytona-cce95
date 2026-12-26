"""Runs a list of tools one after another in one process, and says how long each took.

usage: steps.py TOOL.py [ARGS...] [+ TOOL.py [ARGS...]]...

make disc is 27 steps. Starting Python and loading numpy for each cost more than the steps' own work: seconds
each on a PC with other work on it. Each tool runs as it would by itself (its own arguments, environment, folder
and copy of the repository's modules); only Python and its packages stay loaded. The first to fail stops the rest.
"""
import os
import runpy
import sys
import time

TOOLS = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(TOOLS)
VENV = os.path.join(ROOT, '.venv') + os.sep


def forget_modules():
    """Unloads the repository's own modules: the next tool starts with none, and what it loads is what it uses."""
    for name, module in list(sys.modules.items()):
        path = getattr(module, '__file__', None)
        if name != '__main__' and path:
            path = os.path.abspath(path)
            if path.startswith(ROOT + os.sep) and not path.startswith(VENV):
                del sys.modules[name]


def run(tool, args):
    argv, path, env, cwd = sys.argv, sys.path[:], dict(os.environ), os.getcwd()
    sys.argv, sys.path[0] = [tool] + args, os.path.dirname(os.path.abspath(tool))
    try:
        runpy.run_path(tool, run_name='__main__')
    except SystemExit as e:
        if e.code not in (None, 0):
            raise
    finally:
        sys.stdout.flush()
        sys.argv, sys.path[:] = argv, path
        os.environ.clear()
        os.environ.update(env)
        os.chdir(cwd)
        forget_modules()


def main():
    steps, step = [], []
    for arg in sys.argv[1:] + ['+']:
        if arg != '+':
            step.append(arg)
        elif step:
            steps.append(step)
            step = []
    times, start = [], time.time()
    for tool, *args in steps:
        print(' '.join([tool] + args), flush=True)
        t = time.time()
        run(tool, args)
        name = args[0] if os.path.basename(tool) == 'cached.py' else tool
        times.append((time.time() - t, os.path.basename(name)))
    print(f'{len(steps)} steps in {time.time() - start:.0f} s, the longest: ' + ', '.join(
        f'{name} {t:.1f}' for t, name in sorted(times, reverse=True)[:5]))


if __name__ == '__main__':
    main()
