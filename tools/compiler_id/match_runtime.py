#!/usr/bin/env python3
"""Find which Pascal compiler's runtime matches Gauntlet's CODE 1.
Slides a 16-byte window (every 2 bytes) over Gauntlet's CODE 1 and counts how many windows occur
verbatim in each candidate file (data fork, resource fork) or disk image.
Usage: match_runtime.py <gauntlet CODE_1.bin> <compiler folder>"""
import os, sys
code = open(sys.argv[1], 'rb').read()[4:]
W = 16
wins = {}
for i in range(0, len(code) - W, 2):
    w = code[i:i + W]
    if len(set(w)) > 4: wins.setdefault(w, []).append(i)
res = []
for root, _, files in os.walk(sys.argv[2]):
    for f in files:
        if f == '.DS_Store': continue
        p = os.path.join(root, f)
        for fork, path in (('data', p), ('rsrc', p + '/..namedfork/rsrc')):
            try: d = open(path, 'rb').read()
            except OSError: continue
            if len(d) < W: continue
            hit = [o for w, offs in wins.items() if w in d for o in offs]
            if hit: res.append((len(hit), os.path.relpath(p, sys.argv[2]), fork, len(d), min(hit), max(hit)))
total = sum(len(v) for v in wins.values())
print(f'{total} windows from CODE 1 ({len(code)} bytes)')
for r in sorted(res, reverse=True)[:25]:
    print(f'{r[0]:5d} hits  {r[1]} [{r[2]}] size {r[3]}  CODE1 range {r[4]:#06x}-{r[5]:#06x}')
