#!/usr/bin/env python3
"""Show the physical layout of a resource fork: header, data order (with gaps), map order, names.
Usage: rsrclayout.py fork"""
import struct, sys

def layout(d):
    doff, moff, dlen, mlen = struct.unpack('>IIII', d[:16])
    m = d[moff:moff + mlen]
    fattr, tlo, nlo = struct.unpack('>HHH', m[22:28])
    tl = tlo; nl = nlo
    types = []; refs = []
    nt = struct.unpack('>H', m[tl:tl + 2])[0] + 1
    for i in range(nt):
        t, c, r = struct.unpack('>4sHH', m[tl + 2 + 8 * i:tl + 10 + 8 * i])
        types.append((t.decode('mac_roman'), c + 1, r))
        for j in range(c + 1):
            e = tl + r + 12 * j
            rid, noff, a = struct.unpack('>hHI', m[e:e + 8])
            name = None
            if noff != 0xffff:
                n = m[nl + noff]; name = m[nl + noff + 1:nl + noff + 1 + n].decode('mac_roman')
            ln = struct.unpack('>I', d[doff + (a & 0xffffff):doff + (a & 0xffffff) + 4])[0]
            refs.append(dict(type=t.decode('mac_roman'), id=rid, attrs=a >> 24, off=a & 0xffffff,
                             len=ln, name=name, noff=noff))
    return dict(doff=doff, moff=moff, dlen=dlen, mlen=mlen, fattr=fattr, tlo=tlo, nlo=nlo,
                types=types, refs=refs, head=d[16:256], mhead=m[:22])

if __name__ == '__main__':
    d = open(sys.argv[1], 'rb').read()
    L = layout(d)
    print(f"fork {len(d)}  data@{L['doff']} len {L['dlen']}  map@{L['moff']} len {L['mlen']}  "
          f"fileattr {L['fattr']:04x} typelist@{L['tlo']} names@{L['nlo']}")
    print('header 16..256 nonzero:', any(L['head']), ' map header copy:', L['mhead'][:16].hex())
    print('type order:', ' '.join(f"{t}×{c}" for t, c, r in L['types']))
    pos = 0
    for r in sorted(L['refs'], key=lambda r: r['off']):
        gap = r['off'] - pos
        print(f"{r['off']:7d} {'+%d' % gap if gap else '':>6} {r['type']} {r['id']:6d} len {r['len']:6d} attrs {r['attrs']:02x} {r['name'] or ''}")
        pos = r['off'] + 4 + r['len']
    print('data end', pos, 'dlen', L['dlen'])
    print('map ref order:', ' '.join(f"{r['type']}{r['id']}" for r in L['refs']))
    print('name order:', [(r['noff'], r['name']) for r in sorted(L['refs'], key=lambda r: r['noff']) if r['name']])
