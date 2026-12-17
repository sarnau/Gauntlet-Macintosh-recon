#!/usr/bin/env python3
"""List the instruction differences of the Color procedures that are DIFF in a build.
Usage: colordiff.py <built app.rsrc> [--seg N] [--max K]   (only procedures with built size = ref size by default;
--all: every DIFF procedure, aligned with difflib)"""
import difflib, os, re, sys
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
from cmpseg import load
from scoreboard import procs_of
import tpdis
a = sys.argv[1:]
built = load(a[0]); ref = load(os.path.join(ROOT, 'resources', 'd2_Gauntlet_(Color)'))
segs = [int(a[i + 1]) for i in range(len(a)) if a[i] == '--seg'] or sorted(k for k in ref if k > 1)
mx = int(a[a.index('--max') + 1]) if '--max' in a else 12
def ins(code, st, e):
    r = []
    for line in tpdis.dis(code, st, e):
        m = re.match(r'([0-9a-f]+): ((?:[0-9a-f]{4} ?)+)\s+(.*)', line)
        if m: r.append((int(m.group(1), 16), m.group(2).strip(), m.group(3)))
    return r
for s in segs:
    rp = procs_of(ref[s], ref[0], s); bp = procs_of(built[s], built[0], s)
    bj = {j: (st, e) for st, e, j in bp if j is not None}
    bd = [(st, e) for st, e, j in bp if j is None]; di = 0
    for st, e, j in rp:
        if j is None:
            o = bd[di] if di < len(bd) else None; di += 1
        else: o = bj.get(j)
        rb = ref[s][4 + st:4 + e]
        if not o or built[s][4:].find(rb) >= 0: continue
        if o[1] - o[0] != e - st and '--all' not in a: continue
        ri, bi = ins(ref[s], st, e), ins(built[s], o[0], o[1])
        sm = difflib.SequenceMatcher(None, [x[1] for x in ri], [x[1] for x in bi], autojunk=False)
        ops = [op for op in sm.get_opcodes() if op[0] != 'equal']
        print('== CODE %d $%04X JT[%s] %d bytes (built $%04X, %d bytes): %d differing runs' % (s, st, j, e - st, o[0], o[1] - o[0], len(ops)))
        for tag, i1, i2, j1, j2 in ops[:mx]:
            for k in range(max(i2 - i1, j2 - j1))[:6]:
                r = ri[i1 + k] if i1 + k < i2 else None; b = bi[j1 + k] if j1 + k < j2 else None
                print('   %-48s | %s' % ('%04x %s' % (r[0], r[2]) if r else '', '%04x %s' % (b[0], b[2]) if b else ''))
