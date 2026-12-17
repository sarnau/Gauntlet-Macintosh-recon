#!/usr/bin/env python3
"""Run-time residue of a Turbo Pascal build: bytes in the application's resource fork that come from
uninitialised memory on the machine that built it, not from the sources:
  - the 240 bytes after the fork header (Turbo's file-info buffer: leftover memory, the Finder
    icon position and the file's creation date),
  - the map's "next map" handle and file reference number,
  - the master-pointer addresses the Resource Manager left in the reserved field of each
    reference that was loaded when the file was written,
  - names that AddResource read through a stray pointer (the Color build's CODE resources).

  appstamp.py record original.rsrc disk.dsk "App"    write the residue of a shipped application
                                                     (fork as above, plus the Finder's name, flags,
                                                     icon position and dates) to stdout
  appstamp.py apply built.rsrc App.stamp out.rsrc     put it into a Turbo build
apply only overwrites those fields; any other difference from the original remains, and the whole-file
comparison in tools/appfile.py reports it."""
import sys, os, json
sys.path.insert(0, os.path.dirname(__file__))
import rsrcfile


def record(d):
    p = rsrcfile.parse(d)
    names = p['names']
    st = {'appdata': p['appdata'].hex(), 'mapres': p['mapres'].hex(),
          'handles': {f"{r['type']} {r['id']}": r['rsv'].hex() for r in p['refs'] if any(r['rsv'])},
          'code_names': {}}
    for r in p['refs']:
        if r['type'] == 'CODE' and r['noff'] != 0xffff:
            n = names[r['noff']]
            st['code_names'][str(r['id'])] = names[r['noff']:r['noff'] + 1 + n].hex()
    return st


def finder(disk, name):
    """Finder residue of a shipped application: name, 'inited' flag, icon position, dates."""
    import machfs
    v = machfs.Volume(); v.read(open(disk, 'rb').read()); f = v[name]
    return {'name': name, 'flags': f.flags, 'x': f.x, 'y': f.y, 'crdate': f.crdate, 'mddate': f.mddate}


def apply(b, st):
    s = rsrcfile.spec_of(b)
    assert rsrcfile.build(s) == b, 'built fork does not round-trip'
    s['appdata'] = bytes.fromhex(st['appdata']); s['mapres'] = bytes.fromhex(st['mapres'])
    names = bytearray(s['names'])
    for r in s['refs']:
        k = f"{r['type']} {r['id']}"
        r['rsv'] = bytes.fromhex(st['handles'].get(k, '00000000'))
        if r['type'] == 'CODE' and str(r['id']) in st['code_names']:
            assert r['noff'] == 0xffff
            r['noff'] = len(names); names += bytes.fromhex(st['code_names'][str(r['id'])])
    s['names'] = bytes(names)
    return rsrcfile.build(s)


if __name__ == '__main__':
    if sys.argv[1] == 'record':      # record original.rsrc disk.dsk "App Name"
        st = record(open(sys.argv[2], 'rb').read())
        st['finder'] = finder(sys.argv[3], sys.argv[4])
        json.dump(st, sys.stdout, indent=1); print()
    else:
        out = apply(open(sys.argv[2], 'rb').read(), json.load(open(sys.argv[3])))
        open(sys.argv[4], 'wb').write(out)
