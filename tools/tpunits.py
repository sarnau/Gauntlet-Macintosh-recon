"""Map the glue/runtime routines in a CODE 1 to Turbo 1.1 unit routines (UNIT/PTAB/RELC resources).
usage: python3 -I tools/tpunits.py <CODE_1.bin or app.rsrc>"""
import sys, struct
sys.path.insert(0, '/Users/sarnau/Downloads/apple-macintosh-a2r/Gauntlet/tools')
import rsrcfork
T = rsrcfork.resources(open('/Users/sarnau/Downloads/Think Pascal/Turbo Pascal Mac 1.1/files/program/Turbo 1.1.rsrc', 'rb').read())
p = sys.argv[1]
if p.endswith('.rsrc'):
    code = rsrcfork.resources(open(p, 'rb').read())[('CODE', 1)][2][4:]
else:
    code = open(p, 'rb').read()[4:]
names = {i: n for (t, i), (n, a, b) in T.items() if t == 'UNIT'}
hits = []
for (t, u), (n, a, ptab) in T.items():
    if t != 'PTAB': continue
    relc = T[('RELC', u)][2]
    ents = [struct.unpack('>HH', ptab[k:k + 4]) for k in range(0, len(ptab), 4)]
    offs = sorted(set(o for o, f in ents if f) | {len(relc)})
    for idx, (o, f) in enumerate(ents):
        if not f: continue
        end = offs[offs.index(o) + 1]
        chunk = relc[o:end]
        key = chunk[:min(len(chunk), 12)]
        pos = code.find(key)
        while pos >= 0:
            if pos % 2 == 0:
                hits.append((pos, names[u], idx, len(chunk), f))
            pos = code.find(key, pos + 2)
for h in sorted(hits):
    print('$%04x  %-10s proc %3d  len %4d flags %d' % h)
