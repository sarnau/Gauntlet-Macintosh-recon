#!/usr/bin/env python3
"""Minimal MFS (400K Macintosh File System) reader for DiskCopy 4.2 or raw images.
Usage: mfs.py image [outdir]   lists files; with outdir, writes name.data / name.rsrc for each."""
import struct, sys, os

def open_image(path):
    d = open(path, 'rb').read()
    if d[0] < 64 and d[0x52:0x54] == b'\x01\x00':   # DiskCopy 4.2 header: 84 bytes
        d = d[84:84 + struct.unpack('>I', d[64:68])[0]]
    return d

def files(d):
    m = d[0x400:0x600]
    assert m[:2] == b'\xd2\xd7', 'not an MFS volume'
    nfiles, dirst, dirlen, nblks = struct.unpack('>HHHH', m[12:20])
    blksize = struct.unpack('>I', m[20:24])[0]
    albst = struct.unpack('>H', m[28:30])[0]
    vn = m[36:36 + 1 + m[36]]
    mapstart = 36 + 28
    bits = m[mapstart:] + d[0x600:0x800]
    def nxt(b):
        i = b - 2; o = i * 3 // 2
        v = (bits[o] << 8) | bits[o + 1]
        return (v >> 4) if i % 2 == 0 else (v & 0xFFF)
    def chain(start, ln):
        out = bytearray(); b = start
        while b > 1 and len(out) < ln:
            off = albst * 512 + (b - 2) * blksize
            out += d[off:off + blksize]; b = nxt(b)
        return bytes(out[:ln])
    dirb = d[dirst * 512:(dirst + dirlen) * 512]
    res = []
    for blk in range(dirlen):
        p = blk * 512
        while p < (blk + 1) * 512 - 51:
            if not dirb[p] & 0x80: break
            ftype, creator = dirb[p + 2:p + 6], dirb[p + 6:p + 10]
            stblk, lglen = struct.unpack('>HI', dirb[p + 22:p + 28])
            rstblk, rlglen = struct.unpack('>HI', dirb[p + 32:p + 38])
            crdat, mddat = struct.unpack('>II', dirb[p + 42:p + 50])
            n = dirb[p + 50]; name = dirb[p + 51:p + 51 + n].decode('mac_roman')
            res.append((name, ftype.decode('mac_roman'), creator.decode('mac_roman'), mddat,
                        chain(stblk, lglen), chain(rstblk, rlglen)))
            p += 51 + n; p += p & 1
    return vn[1:].decode('mac_roman'), res

if __name__ == '__main__':
    import datetime
    vol, fs = files(open_image(sys.argv[1]))
    print('volume', vol)
    for name, t, c, md, data, rsrc in fs:
        date = datetime.datetime(1904, 1, 1) + datetime.timedelta(seconds=md)
        print(f'  {t}/{c} {len(data):7d} {len(rsrc):7d} {date:%Y-%m-%d} {name}')
        if len(sys.argv) > 2:
            os.makedirs(sys.argv[2], exist_ok=True)
            safe = name.replace('/', ':')
            open(os.path.join(sys.argv[2], safe + '.data'), 'wb').write(data)
            open(os.path.join(sys.argv[2], safe + '.rsrc'), 'wb').write(rsrc)
