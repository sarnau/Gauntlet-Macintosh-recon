#!/usr/bin/env python3
"""Global/JT offset correspondence B&W -> Color from the procedure pairs of research/recreation/colormap/procmap.json.

For 'loose' pairs (identical instruction sequences) every A5 displacement pairs up exactly; for
'similar' pairs the instruction lists are aligned with difflib and only equal-mnemonic matches count.
Writes research/recreation/colormap/a5map.json: {"glob": {bw_off: {color_off: count}}, "jt": {bw_jt: {color_jt: n}},
"color_globals": {color_off: kinds}, "unmapped_color": [...]}.
"""
import difflib, json, os, re, sys
from collections import defaultdict, Counter
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
from cmpseg import load
import tpdis
BW = load(os.path.join(ROOT, 'resources', 'd1_Gauntlet'))
CO = load(os.path.join(ROOT, 'resources', 'd2_Gauntlet_(Color)'))

def ins(code, st, e):
    out = []
    for line in tpdis.dis(code, st, e):
        m = re.match(r'([0-9a-f]+): ((?:[0-9a-f]{4} ?)+)\s+(.*)', line)
        if m: out.append((int(m.group(1), 16), m.group(3)))
    return out

def a5(txt): return [int(d) for d in re.findall(r'%a5@\((-?\d+)\)', txt)]
def key(txt): return re.sub(r'%a5@\(-?\d+\)', 'A5', re.sub(r'0x[0-9a-f]+', 'X', txt))

pm = json.load(open(os.path.join(ROOT, 'research', 'recreation', 'colormap', 'procmap.json')))
G = defaultdict(Counter); J = defaultdict(Counter)
cg = defaultdict(set)
for r in pm['color']:
    ci = ins(CO[r['seg']], r['start'], r['start'] + r['size'])
    for a, t in ci:
        op = t.split()[0] if t else ''
        for d in a5(t):
            if d < 0: cg[d].add(op)
    if 'bw_seg' not in r: continue
    bi = ins(BW[r['bw_seg']], r['bw_start'], r['bw_start'] + r['bw_size'])
    if r['cls'] == 'loose':
        pairs = list(zip(bi, ci)) if len(bi) == len(ci) else []
        if not pairs:
            sm = difflib.SequenceMatcher(None, [key(t) for a, t in bi], [key(t) for a, t in ci], autojunk=False)
            pairs = [(bi[b.a + k], ci[b.b + k]) for b in sm.get_matching_blocks() for k in range(b.size)]
    else:
        sm = difflib.SequenceMatcher(None, [key(t) for a, t in bi], [key(t) for a, t in ci], autojunk=False)
        pairs = [(bi[b.a + k], ci[b.b + k]) for b in sm.get_matching_blocks() for k in range(b.size)]
    w = 10 if r['cls'] == 'loose' else 1
    for (ba, bt), (ca, ct) in pairs:
        db, dc = a5(bt), a5(ct)
        if len(db) != len(dc): continue
        for x, y in zip(db, dc):
            if x < 0 and y < 0: G[x][y] += w
            elif x > 0 and y > 0 and (x - 34) % 8 == 0 and (y - 34) % 8 == 0: J[(x - 34) // 8][(y - 34) // 8] += w
gm = {b: c.most_common(1)[0][0] for b, c in G.items()}
amb = {b: dict(c) for b, c in G.items() if len(c) > 1}
mapped = set(gm.values())
un = sorted(d for d in cg if d not in mapped)
json.dump(dict(glob={str(k): dict(v) for k, v in sorted(G.items())}, jt={str(k): dict(v) for k, v in sorted(J.items())},
               color_globals={str(k): sorted(v) for k, v in sorted(cg.items())}, unmapped_color=un),
          open(os.path.join(ROOT, 'research', 'recreation', 'colormap', 'a5map.json'), 'w'), indent=1)
# shift summary
print('B&W globals mapped:', len(gm), ' ambiguous:', len(amb))
for b in sorted(amb): print('  ambiguous', b, amb[b])
sh = Counter(); 
for b in sorted(gm): sh[gm[b] - b] += 1
print('shift histogram (color - bw):', sorted(sh.items()))
prev = None
for b in sorted(gm, reverse=True):
    d = gm[b] - b
    if d != prev: print('  from B&W %d (Color %d): shift %d' % (b, gm[b], d)); prev = d
print('Color globals referenced but not mapped:', un)
