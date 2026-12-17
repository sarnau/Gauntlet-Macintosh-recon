#!/usr/bin/env python3
"""Make the complete application file from a Turbo Pascal build and compare it with the original.

  appfile.py <out_dir> <App.stamp> <original.dsk>

Takes the application Turbo wrote to <out_dir>/disk.dsk, puts in the run-time residue recorded in
App.stamp (tools/appstamp.py: leftover memory in the resource fork, plus what the Finder set
later: the file name, the 'inited' flag, the icon position and the dates), writes it as
MacBinary II to <out_dir>/app/<name>.bin and compares it with the same application on the original
disk image (both forks and the Finder information)."""
import json, os, struct, sys
sys.path.insert(0, os.path.dirname(__file__))
import machfs
import appstamp

INITED = 0x0100          # set by the Finder the first time it sees the file


def crc16(b):
    c = 0
    for x in b:
        c ^= x << 8
        for _ in range(8):
            c = ((c << 1) ^ 0x1021) if c & 0x8000 else c << 1
            c &= 0xffff
    return c


def macbinary(name, t, c, flags, x, y, crdate, mddate, data, rsrc):
    h = bytearray(128)
    nm = name.encode('mac_roman')
    h[1] = len(nm); h[2:2 + len(nm)] = nm
    h[65:69] = t; h[69:73] = c
    h[73] = flags >> 8
    struct.pack_into('>hhh', h, 75, y, x, 0)
    struct.pack_into('>IIII', h, 83, len(data), len(rsrc), crdate, mddate)
    h[101] = flags & 0xff
    h[122] = h[123] = 129
    struct.pack_into('>H', h, 124, crc16(h[:124]))
    pad = lambda b: b + bytes(-len(b) % 128)
    return bytes(h) + pad(bytes(data)) + pad(bytes(rsrc))


def app_of(disk, name):
    v = machfs.Volume(); v.read(open(disk, 'rb').read()); return v[name]


def main(out, stamp, ref):
    st = json.load(open(stamp)); fi = st['finder']
    built = app_of(os.path.join(out, 'disk.dsk'), 'Gauntlet')
    problems = []
    if built.flags != fi['flags'] & ~INITED:
        problems.append(f'Finder flags {built.flags:#06x}, original {fi["flags"]:#06x} (only the inited bit may differ)')
    rsrc = appstamp.apply(bytes(built.rsrc), st)
    mine = macbinary(fi['name'], built.type, built.creator, fi['flags'], fi['x'], fi['y'],
                     fi['crdate'], fi['mddate'], built.data, rsrc)
    o = app_of(ref, fi['name'])
    orig = macbinary(fi['name'], o.type, o.creator, o.flags, o.x, o.y, o.crdate, o.mddate, o.data, o.rsrc)
    os.makedirs(os.path.join(out, 'app'), exist_ok=True)
    fn = os.path.join(out, 'app', fi['name'] + '.bin')
    open(fn, 'wb').write(mine)
    same = mine == orig
    print(f'application "{fi["name"]}": data fork {len(built.data)}, resource fork {len(rsrc)} bytes'
          f' -> {"IDENTICAL to the original" if same else "DIFFERENT"}'
          f' (resource fork {"identical" if rsrc == bytes(o.rsrc) else "differs"};'
          f' {sum(a != b for a, b in zip(bytes(built.rsrc), bytes(o.rsrc)))} bytes before the residue)')
    for p in problems: print('  ', p)
    return same and not problems


if __name__ == '__main__':
    sys.exit(0 if main(*sys.argv[1:4]) else 1)
