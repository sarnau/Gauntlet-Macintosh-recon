#!/usr/bin/env python3
"""Tests for levels.py's drawn maps. Run: .venv/bin/python tools/test_levels_maps.py"""
import inspect, os, sys
sys.path.insert(0, os.path.dirname(__file__))
import levels

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
TEXT = open(os.path.join(ROOT, 'data', 'levels.txt')).read()
ORIG = open(os.path.join(ROOT, 'resources', 'd1_Level_Data', '_datafork'), 'rb').read()
fails = []


def check(name, ok):
    print(('ok    ' if ok else 'FAIL  ') + name)
    if not ok: fails.append(name)


def test_shipped_levels_identical():
    check('levels.txt encodes to the original Level Data', levels.encode(TEXT) == ORIG)


def test_every_level_round_trips_as_map():
    new = levels.encode(levels.tomap(TEXT, list(range(1, 128))))
    bad = [n for n in range(1, 128)
           if levels.final_state(new[(n - 1) * 512:n * 512])[0] != levels.final_state(ORIG[(n - 1) * 512:n * 512])[0]]
    check(f'all 127 levels compile back to the same map (differ: {bad})', not bad)


def test_reorder_is_deterministic_without_random():
    check('reorder does not use random', 'random' not in inspect.getsource(levels.reorder))


def many_kinds_record():
    codes = list(range(32, 47)) + list(range(25, 31)) + list(range(57, 63)) + list(range(99, 104)) + [49, 50, 52, 53]
    chars = [c for c in 'abcdeghijklmnoqrstuvwxyzBCGHIJLMNOQRSUVWY01235679' if c not in levels.FIXED]
    rows = ['#' * 32] + ['#' + '.' * 31 for _ in range(31)]
    rows[2] = '#.@' + '.' * 29
    cells = [(1 + i % 30, 4 + 2 * (i // 30)) for i in range(len(codes))]
    for (x, y), ch in zip(cells, chars):
        rows[y] = rows[y][:x] + ch + rows[y][x + 1:]
    legend = ''.join(f'  legend {ch} {code}\n' for ch, code in zip(chars, codes))
    text = 'level 1\nmap\n' + legend + ''.join('  ' + r + '\n' for r in rows)
    return levels.encode(text + TEXT[TEXT.index('\nlevel 2 ') + 1:])[:512]


def test_too_many_kinds_for_legend():
    try:
        levels.map_block(many_kinds_record()); msg = None
    except ValueError as e: msg = str(e)
    except StopIteration: msg = 'StopIteration'
    check(f'map_block refuses too many kinds of objects (got {msg!r})', msg == 'too many kinds of objects for the legend')


if __name__ == '__main__':
    for name, f in list(globals().items()):
        if name.startswith('test_'): f()
    sys.exit(1 if fails else 0)
