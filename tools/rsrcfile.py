#!/usr/bin/env python3
"""Exact resource-fork reader/writer that keeps the physical layout.

parse(fork) -> dict with:
  appdata   bytes 16..255 of the fork (application/system area after the header)
  mapres    map bytes 16..21 (handle to next map, file refnum) as written on disk
  fileattr  resource-file attributes
  types     [type, ...] in map order
  refs      [{type,id,attrs,name,noff,data,off,rsv}] in map order (rsv = the 4 reserved handle bytes)
  names     the raw name list bytes
  gaps      free bytes between data blocks, keyed by the offset they follow (normally none)
build(spec) -> fork bytes; data is laid out in spec['data_order'] ((type,id) list), names at their noff.
"""
import struct


def parse(d):
    doff, moff, dlen, mlen = struct.unpack('>IIII', d[:16])
    m = d[moff:moff + mlen]
    fattr, tl, nl = struct.unpack('>HHH', m[22:28])
    nt = struct.unpack('>H', m[tl:tl + 2])[0] + 1
    types, refs = [], []
    for i in range(nt):
        t, c, r = struct.unpack('>4sHH', m[tl + 2 + 8 * i:tl + 10 + 8 * i])
        t = t.decode('mac_roman'); types.append(t)
        for j in range(c + 1):
            e = tl + r + 12 * j
            rid, noff, a = struct.unpack('>hHI', m[e:e + 8])
            off = a & 0xffffff
            ln = struct.unpack('>I', d[doff + off:doff + off + 4])[0]
            name = None
            if noff != 0xffff:
                n = m[nl + noff]; name = m[nl + noff + 1:nl + noff + 1 + n].decode('mac_roman')
            refs.append(dict(type=t, id=rid, attrs=a >> 24, name=name, noff=noff, off=off,
                             rsv=m[e + 8:e + 12], data=d[doff + off + 4:doff + off + 4 + ln], reflist=r))
    return dict(appdata=d[16:256], mapres=m[16:22], fileattr=fattr, types=types, refs=refs,
                names=m[nl:], doff=doff, dlen=dlen, tl=tl)


def build(spec):
    refs = spec['refs']
    byk = {(r['type'], r['id']): r for r in refs}
    data = bytearray(); off = {}
    for k in spec['data_order']:
        off[k] = len(data)
        b = byk[k]['data']; data += struct.pack('>I', len(b)) + b
    # type list then reference lists (one contiguous block per type, in type order)
    types = spec['types']
    counts = {t: [r for r in refs if r['type'] == t] for t in types}
    tl = bytearray(struct.pack('>H', len(types) - 1))
    rl = bytearray(); base = 2 + 8 * len(types)
    for t in types:
        tl += struct.pack('>4sHH', t.encode('mac_roman'), len(counts[t]) - 1, base + len(rl))
        for r in counts[t]:
            rl += struct.pack('>hHI', r['id'], r['noff'], (r['attrs'] << 24) | off[(r['type'], r['id'])])
            rl += r.get('rsv', b'\0\0\0\0')
    names = spec['names']
    mapb = bytearray(16) + spec['mapres'] + struct.pack('>HHH', spec['fileattr'], 28, 28 + len(tl) + len(rl))
    mapb += tl + rl + names
    doff = 256; moff = doff + len(data)
    hdr = struct.pack('>IIII', doff, moff, len(data), len(mapb))
    mapb[:16] = hdr
    return hdr + spec['appdata'] + bytes(data) + bytes(mapb)


def spec_of(d):
    """The spec that reproduces fork d exactly (data order taken from the file)."""
    p = parse(d)
    p['data_order'] = [(r['type'], r['id']) for r in sorted(p['refs'], key=lambda r: r['off'])]
    return p


if __name__ == '__main__':
    import sys
    d = open(sys.argv[1], 'rb').read()
    print('round trip identical:', build(spec_of(d)) == d)
