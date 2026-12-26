"""Copies a recording of DUSA's attract from the main checkout into this one.

usage: recordings.py build/attract/NAME.npz

They are made by playing DUSA in the emulator, for minutes, and git doesn't have them. Fails when the main
checkout hasn't got it either (or is this one).
"""
import os
import shutil
import sys

from cached import ROOT, main_checkout


def main():
    path = os.path.abspath(sys.argv[1])
    kept = os.path.join(main_checkout(), os.path.relpath(path, ROOT))
    if kept == path or not os.path.isfile(kept):
        return 1
    os.makedirs(os.path.dirname(path), exist_ok=True)
    tmp = path + '.tmp'
    shutil.copyfile(kept, tmp)
    os.replace(tmp, path)
    print(f'{sys.argv[1]}: copied from the main checkout')
    return 0


if __name__ == '__main__':
    sys.exit(main())
