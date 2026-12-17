#!/usr/bin/env python3
"""Read a Macintosh resource fork: resources(fork) -> {(type, id): (name, attrs, data)} in file order.
Usage: rsrcfork.py fork   lists the resources."""
import struct, sys


def resources(d):
    out = {}
    if len(d) < 16: return out
    doff, moff = struct.unpack('>II', d[:8])
    tl = moff + struct.unpack('>H', d[moff + 24:moff + 26])[0]
    nl = moff + struct.unpack('>H', d[moff + 26:moff + 28])[0]
    for i in range(struct.unpack('>H', d[tl:tl + 2])[0] + 1):
        t, c, r = struct.unpack('>4sHH', d[tl + 2 + 8 * i:tl + 10 + 8 * i])
        for j in range(c + 1):
            e = tl + r + 12 * j
            rid, noff, a = struct.unpack('>hHI', d[e:e + 8])
            attrs, a = a >> 24, a & 0xffffff
            ln = struct.unpack('>I', d[doff + a:doff + a + 4])[0]
            name = None
            if noff != 0xffff:
                n = d[nl + noff]; name = d[nl + noff + 1:nl + noff + 1 + n].decode('mac_roman')
            out[(t.decode('mac_roman'), rid)] = (name, attrs, d[doff + a + 4:doff + a + 4 + ln])
    return out


if __name__ == '__main__':
    for (t, i), (n, a, b) in resources(open(sys.argv[1], 'rb').read()).items():
        print(f'{t} {i:6d} {len(b):7d} attrs={a:02x} {n or ""}')
