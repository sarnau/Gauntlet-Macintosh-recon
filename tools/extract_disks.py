#!/usr/bin/env python3
"""Extract the files of the decoded Gauntlet disks into macbinary/ and resources/.

  .venv/bin/python tools/extract_disks.py [--out DIR]     (default DIR = the project folder)

disk_images/disk1.dsk and disk2.dsk (from tools/a2r2dsk.py) are the source. For each file on a disk
except the Finder's `Desktop` file this writes:
  DIR/macbinary/diskN/<name>.bin       the file as MacBinary II (both forks, type/creator, Finder
                                       flags, dates; the icon position is left 0)
  DIR/resources/dN_<name>/_datafork    its data fork
  DIR/resources/dN_<name>/TYPE_ID.bin  every resource of its resource fork (tools/rsrc.py parser)
<name> is the Mac name with spaces as `_`.
"""
import os, struct, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from machfs import Volume
from rsrc import resources

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def crc16(b):
    """CRC-16/XMODEM, as MacBinary II uses for its header."""
    c = 0
    for x in b:
        c ^= x << 8
        for _ in range(8):
            c = ((c << 1) ^ 0x1021) if c & 0x8000 else c << 1
            c &= 0xFFFF
    return c


def pad128(b):
    return b + bytes(-len(b) % 128)


def macbinary2(name, f):
    h = bytearray(128)
    n = name.encode('mac_roman')
    h[1] = len(n); h[2:2 + len(n)] = n
    h[65:69] = f.type; h[69:73] = f.creator
    h[73] = f.flags >> 8
    struct.pack_into('>II', h, 83, len(f.data), len(f.rsrc))
    struct.pack_into('>II', h, 91, f.crdate, f.mddate)
    h[101] = f.flags & 0xFF
    h[122] = h[123] = 0x81                      # MacBinary II, readable by II
    struct.pack_into('>H', h, 124, crc16(h[:124]))
    return bytes(h) + pad128(f.data) + pad128(f.rsrc)


def main():
    out = ROOT
    if '--out' in sys.argv:
        out = sys.argv[sys.argv.index('--out') + 1]
    for n in (1, 2):
        v = Volume()
        v.read(open(os.path.join(ROOT, 'disk_images', f'disk{n}.dsk'), 'rb').read())
        for name, f in v.items():
            if name == 'Desktop' or not hasattr(f, 'rsrc'):
                continue
            safe = name.replace(' ', '_')
            mb = os.path.join(out, 'macbinary', f'disk{n}')
            os.makedirs(mb, exist_ok=True)
            open(os.path.join(mb, safe + '.bin'), 'wb').write(macbinary2(name, f))
            rd = os.path.join(out, 'resources', f'd{n}_{safe}')
            os.makedirs(rd, exist_ok=True)
            open(os.path.join(rd, '_datafork'), 'wb').write(f.data)
            rs = resources(f.rsrc)
            for rt, rid, rn, attr, data in rs:
                t = rt.replace('/', '_').replace(' ', '_')
                open(os.path.join(rd, f'{t}_{rid}.bin'), 'wb').write(data)
            print(f'disk{n}: {name!r} {f.type.decode("mac_roman")}/{f.creator.decode("mac_roman")} '
                  f'data {len(f.data)}, rsrc {len(f.rsrc)}, {len(rs)} resources')


if __name__ == '__main__':
    main()
