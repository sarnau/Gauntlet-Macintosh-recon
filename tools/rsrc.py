#!/usr/bin/env python3
"""MacBinary + resource fork parser. Usage: rsrc.py file.bin [outdir]"""
import struct, sys, os

def macbinary(path):
    d = open(path, 'rb').read()
    name = d[2:2+d[1]].decode('mac_roman')
    ftype, creator = d[65:69], d[69:73]
    dlen, rlen = struct.unpack('>II', d[83:91])
    dstart = 128
    rstart = dstart + ((dlen + 127) // 128) * 128
    return name, ftype, creator, d[dstart:dstart+dlen], d[rstart:rstart+rlen]

def resources(r):
    if not r: return []
    doff, moff, dlen, mlen = struct.unpack('>IIII', r[:16])
    m = r[moff:moff+mlen]
    tl_off, nl_off = struct.unpack('>HH', m[24:28])
    ntypes = struct.unpack('>H', m[tl_off:tl_off+2])[0] + 1
    out = []
    for i in range(ntypes):
        e = m[tl_off+2+i*8: tl_off+10+i*8]
        rtype = e[:4]; cnt, ref = struct.unpack('>HH', e[4:8]); cnt += 1
        for j in range(cnt):
            re = m[tl_off+ref+j*12: tl_off+ref+j*12+12]
            rid, noff = struct.unpack('>hH', re[:4])
            attr = re[4]; off = int.from_bytes(re[5:8], 'big')
            name = None
            if noff != 0xFFFF:
                p = nl_off + noff; name = m[p+1:p+1+m[p]].decode('mac_roman')
            ln = struct.unpack('>I', r[doff+off:doff+off+4])[0]
            out.append((rtype.decode('mac_roman'), rid, name, attr, r[doff+off+4:doff+off+4+ln]))
    return out

if __name__ == '__main__':
    name, t, c, data, rf = macbinary(sys.argv[1])
    print(f'{name!r} type={t} creator={c} data={len(data)} rsrc={len(rf)}')
    rs = resources(rf)
    outdir = sys.argv[2] if len(sys.argv) > 2 else None
    if outdir:
        os.makedirs(outdir, exist_ok=True)
        open(os.path.join(outdir, '_datafork'), 'wb').write(data)
    from collections import Counter
    for rt, rid, rn, attr, rd in rs:
        print(f'  {rt} {rid:6d} {len(rd):7d} attr={attr:02x} {rn or ""}')
        if outdir:
            safe = rt.replace('/', '_').replace(' ', '_')
            open(os.path.join(outdir, f'{safe}_{rid}.bin'), 'wb').write(rd)
