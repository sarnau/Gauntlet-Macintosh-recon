#!/usr/bin/env python3
"""To-do list of the Color build: every Color procedure that is not yet byte-identical in a build,
with its source state in src_color/ (REUSED / ADAPTED / STUB) and its B&W counterpart.
Usage: colortodo.py <built app.rsrc> [--md]   (--md: Markdown table per segment)"""
import json, os, re, sys
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
from cmpseg import load
from scoreboard import procs_of
a = sys.argv[1:]
built = load(a[0]); ref = load(os.path.join(ROOT, 'resources', 'd2_Gauntlet_(Color)'))
pm = {(r['seg'], r['start']): r for r in json.load(open(os.path.join(ROOT, 'research', 'recreation', 'colormap', 'procmap.json')))['color']}
names = {}
for s in range(2, 12):
    L = open(os.path.join(ROOT, 'src_color', 'seg%02d.inc' % s)).read().split('\n')
    for k, l in enumerate(L):
        m = re.match(r'\s*\{ \$([0-9A-F]{4}) JT\[', l)
        if not m: continue
        st = 'STUB'
        nm = None
        for l2 in L[k + 1:k + 8]:
            if 'REUSED' in l2: st = 'REUSED'
            if 'ADAPTED' in l2: st = 'ADAPTED'
            m2 = re.match(r'\s*(procedure|function)\s+(\w+)', l2)
            if m2: nm = m2.group(2); break
        names[(s, int(m.group(1), 16))] = (nm, st)
tot = {}
out = []
for s in sorted(k for k in ref if k > 1):
    rp = procs_of(ref[s], ref[0], s)
    rows = []
    for st, e, j in rp:
        rb = ref[s][4 + st:4 + e]
        if built.get(s, b'')[4:].find(rb) >= 0: continue
        link = st + 4 if ref[s][4 + st:8 + st] == b'\0\0\0\0' else st
        nm, state = names.get((s, link), ('?', '?'))
        r = pm.get((s, st), {})
        bw = ('CODE %d %s %s' % (r['bw_seg'], r['bw_name'], r['cls'] if r['cls'] == 'loose' else '%s %.2f' % (r['cls'], r['ratio']))) if 'bw_seg' in r else 'new'
        rows.append((st, j, nm, e - st, state, bw))
    tot[s] = (len(rows), sum(x[3] for x in rows))
    if '--md' in a:
        out.append('### Color CODE %d: %d procedures, %d bytes to do' % (s, *tot[s]))
        out.append('')
        if rows:
            out.append('| offset | JT | name | size | source now | B&W counterpart |')
            out.append('|---|---|---|---|---|---|')
            for st, j, nm, sz, state, bw in rows:
                out.append('| $%04X | %s | %s | %d | %s | %s |' % (st, j if j is not None else 'dead', nm, sz, state, bw))
        out.append('')
    else:
        out.append('CODE %d: %d procedures, %d bytes' % (s, *tot[s]))
        for st, j, nm, sz, state, bw in rows:
            out.append('   $%04X JT[%s] %-22s %5d  %-7s %s' % (st, j if j is not None else '-', nm, sz, state, bw))
print('\n'.join(out))
print('%s total: %d procedures, %d bytes' % ('' if '--md' not in a else '\n**', sum(x[0] for x in tot.values()), sum(x[1] for x in tot.values())))
