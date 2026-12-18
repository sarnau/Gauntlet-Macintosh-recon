#!/usr/bin/env python3
"""Tests for mkdisk.build with changed levels (the quick disk build). Run: .venv/bin/python tools/test_mkdisk_levels.py"""
import contextlib, io, os, sys, tempfile
sys.path.insert(0, os.path.dirname(__file__))
import mkdisk, levels

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
APP = os.path.join(ROOT, 'macbinary', 'disk1', 'Gauntlet.bin')
TEXT = open(os.path.join(ROOT, 'data', 'levels.txt')).read()
fails = []


def check(name, ok):
    print(('ok    ' if ok else 'FAIL  ') + name)
    if not ok: fails.append(name)


def run(text, allow):
    out = io.StringIO()
    with tempfile.TemporaryDirectory() as d, contextlib.redirect_stdout(out):
        ok = mkdisk.build(1, APP, os.path.join(d, 'disk.dsk'), levels_text=text, allow_levels=allow)
    return ok, out.getvalue()


def edited():
    """levels.txt with level 1 drawn as a map that has one more key."""
    t = levels.tomap(TEXT, [1])
    i = t.index('\n  #', t.index('\nlevel 1 ')) + 1           # first map row (the top wall)
    rows = t[i:].split('\n')
    rows[2] = rows[2][:6] + 'K' + rows[2][7:]                  # row 2, column 4: floor in level 1
    return t[:i] + '\n'.join(rows)


ok, out = run(TEXT, True)
check('unchanged levels with allow_levels: identical', ok and 'every file IDENTICAL' in out)
new = edited()
check('the edited level 1 really differs', levels.encode(new)[:512] != levels.encode(TEXT)[:512])
ok, out = run(new, True)
check('changed levels with allow_levels: succeeds, says except Level Data', ok and 'except Level Data' in out)
ok, out = run(new, False)
check('changed levels without allow_levels: fails', not ok)
sys.exit(1 if fails else 0)
