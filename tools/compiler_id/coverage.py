#!/usr/bin/env python3
"""Byte coverage of Gauntlet CODE 1 by each candidate (16-byte windows), plus the windows only one candidate has.
Usage: coverage.py <CODE_1.bin> <name>=<path>[:rsrc] ..."""
import sys
code = open(sys.argv[1], 'rb').read()[4:]
W = 16
cands = {}
for a in sys.argv[2:]:
    name, path = a.split('=', 1)
    if path.endswith(':rsrc'): path = path[:-5] + '/..namedfork/rsrc'
    cands[name] = open(path, 'rb').read()
cov = {n: bytearray(len(code)) for n in cands}
for i in range(0, len(code) - W + 1, 2):
    w = code[i:i + W]
    if len(set(w)) <= 4: continue
    for n, d in cands.items():
        if w in d: cov[n][i:i + W] = b'\1' * W
for n in cands: print(f'{n:14s} covers {sum(cov[n]):5d} of {len(code)} bytes')
# region map in 256-byte rows
print('\noffset  ' + ' '.join(f'{n[:6]:>6s}' for n in cands))
for b in range(0, len(code), 256):
    print(f'{b:#06x}  ' + ' '.join(f'{sum(cov[n][b:b+256]):6d}' for n in cands))
