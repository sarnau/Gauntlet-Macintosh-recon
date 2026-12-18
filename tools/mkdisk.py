#!/usr/bin/env python3
"""Make a Gauntlet floppy (800K HFS image) from the build and compare its files with the original disk.

  mkdisk.py build N app.bin out.dsk   disk N (1 = B&W, 2 = Color) with the built application (MacBinary
                                      II, as tools/appfile.py writes it), Gauntlet.snds compiled from
                                      data/Gauntlet.snds.r and Level Data from data/levels.txt;
                                      then every file is
                                      compared with the one on disk_images/diskN.dsk
  mkdisk.py build N app.bin out.dsk --levels-may-change
                                      the same, but a changed Level Data is expected (your own levels):
                                      it is reported and the build still succeeds
  mkdisk.py record N                  write data/diskN.json from disk_images/diskN.dsk

data/diskN.json holds what is not compiled: the volume name and dates, each file's Finder information
(type, creator, flags, icon position, dates) and the leftover memory in Gauntlet.snds (the fork header
and the master-pointer addresses in its map, as tools/appstamp.py records them for the application).

The image itself is a new HFS volume, not a copy of the original: the original disks also carry their
history (write count, catalog nodes, a Desktop file, the contents of free blocks, and on disk 2 boot
blocks), none of which is part of the game.  The comparison is per file: both forks, type, creator,
Finder flags, icon position and dates.
"""
import json, os, struct, sys
sys.path.insert(0, os.path.dirname(__file__))
import machfs
import appstamp, levels, rez

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
FIELDS = ('type', 'creator', 'flags', 'x', 'y', 'locked', 'crdate', 'mddate', 'bkdate')


def volume(path):
    raw = open(path, 'rb').read()
    v = machfs.Volume(); v.read(raw)
    mdb = raw[1024:1024 + 162]
    v.name = mdb[37:37 + mdb[36]].decode('mac_roman')   # machfs does not read the volume name
    v.crdate, v.mddate = struct.unpack('>II', mdb[2:10])
    v.bkdate = struct.unpack('>I', mdb[0x40:0x44])[0]
    return v


def finder(f):
    return {k: (getattr(f, k).decode('mac_roman') if isinstance(getattr(f, k), bytes) else getattr(f, k)) for k in FIELDS}


def record(n):
    v = volume(os.path.join(ROOT, 'disk_images', f'disk{n}.dsk'))
    files = {}
    for name, f in v.items():
        files[name] = finder(f)
        if name == 'Gauntlet.snds':
            files[name]['residue'] = appstamp.record(bytes(f.rsrc))
    d = {'volume': {'name': v.name, 'crdate': v.crdate, 'mddate': v.mddate, 'bkdate': v.bkdate}, 'files': files}
    out = os.path.join(ROOT, 'data', f'disk{n}.json')
    json.dump(d, open(out, 'w'), indent=1)
    print('written', out)


def macbinary_forks(path):
    b = open(path, 'rb').read()
    dlen, rlen = struct.unpack('>II', b[83:91])
    d0 = 128; r0 = d0 + dlen + (-dlen % 128)
    return b[d0:d0 + dlen], b[r0:r0 + rlen]


def build(n, app_bin, out, levels_text=None, allow_levels=False):
    desc = json.load(open(os.path.join(ROOT, 'data', f'disk{n}.json')))
    v = machfs.Volume()
    vd = desc['volume']
    v.name, v.crdate, v.mddate, v.bkdate = vd['name'], vd['crdate'], vd['mddate'], vd['bkdate']
    snds = rez.compile_r(os.path.join(ROOT, 'data', 'Gauntlet.snds.r'))
    for name, fi in desc['files'].items():
        f = machfs.File()
        if fi['type'] == 'APPL':
            f.data, f.rsrc = macbinary_forks(app_bin)
        elif name == 'Gauntlet.snds':
            f.data, f.rsrc = b'', appstamp.apply(snds, fi['residue'])
        elif name == 'Level Data':
            if levels_text is None: levels_text = open(os.path.join(ROOT, 'data', 'levels.txt')).read()
            f.data, f.rsrc = levels.encode(levels_text), b''
        else:
            sys.exit(f'no source for {name}')
        for k in FIELDS:
            setattr(f, k, fi[k].encode('mac_roman') if k in ('type', 'creator') else fi[k])
        v[name] = f
    open(out, 'wb').write(v.write(size=819200, desktopdb=True, bootable=False))

    # compare every file with the original disk
    mine, orig = volume(out), volume(os.path.join(ROOT, 'disk_images', f'disk{n}.dsk'))
    ok = sorted(mine.keys()) == sorted(orig.keys())
    own_levels = False
    for name in sorted(orig.keys()):
        a, b = mine.get(name), orig[name]
        diffs = [] if a is not None else ['missing']
        if a is not None:
            if bytes(a.data) != bytes(b.data): diffs.append('data fork')
            if bytes(a.rsrc) != bytes(b.rsrc): diffs.append('resource fork')
            diffs += [k for k in FIELDS if getattr(a, k) != getattr(b, k)]
        if allow_levels and name == 'Level Data' and diffs == ['data fork']:
            own_levels = True
            print(f'  {name:18s} data {len(b.data):6d}  rsrc {len(b.rsrc):6d}  changed (your levels)')
            continue
        ok &= not diffs
        print(f'  {name:18s} data {len(b.data):6d}  rsrc {len(b.rsrc):6d}  '
              + ('identical' if not diffs else 'DIFFERENT: ' + ', '.join(diffs)))
    ok &= mine.name == orig.name
    print(f'disk {n} "{mine.name}": {out} -> '
          + ('DIFFERENT from the original disk' if not ok else
             'identical to the original disk except Level Data' if own_levels else 'every file IDENTICAL to the original disk'))
    return ok


if __name__ == '__main__':
    if len(sys.argv) == 3 and sys.argv[1] == 'record':
        record(int(sys.argv[2]))
    elif len(sys.argv) in (5, 6) and sys.argv[1] == 'build' and sys.argv[5:] in ([], ['--levels-may-change']):
        sys.exit(0 if build(int(sys.argv[2]), sys.argv[3], sys.argv[4], allow_levels=len(sys.argv) == 6) else 1)
    else:
        sys.exit(__doc__)
