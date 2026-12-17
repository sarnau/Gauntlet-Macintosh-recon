#!/usr/bin/env python3
"""Compare two resource forks field by field: layout, contents, and the run-time residue
(handle words in the map, map header handle/refnum, the 240-byte area after the fork header).
Usage: rsrccmp.py built.rsrc original.rsrc"""
import sys, os
sys.path.insert(0, os.path.dirname(__file__))
import rsrcfile

def compare(b, o):
    pb, po = rsrcfile.parse(b), rsrcfile.parse(o)
    key = lambda p: [(r['type'], r['id']) for r in p['refs']]
    res = {
        'size': (len(b), len(o)),
        'type order': pb['types'] == po['types'],
        'map order': key(pb) == key(po),
        'data offsets': [r['off'] for r in pb['refs']] == [r['off'] for r in po['refs']],
        'contents/attrs/names': all(x['data'] == y['data'] and x['attrs'] == y['attrs'] and x['name'] == y['name']
                                    for x, y in zip(pb['refs'], po['refs'])),
        'name list': pb['names'] == po['names'],
        'file attrs': pb['fileattr'] == po['fileattr'],
    }
    resid = sum(x['rsv'] != y['rsv'] for x, y in zip(pb['refs'], po['refs']))
    diff = [i for i in range(min(len(b), len(o))) if b[i] != o[i]]
    return res, resid, pb['mapres'] != po['mapres'], pb['appdata'] != po['appdata'], diff

if __name__ == '__main__':
    b, o = open(sys.argv[1], 'rb').read(), open(sys.argv[2], 'rb').read()
    res, resid, mr, ad, diff = compare(b, o)
    for k, v in res.items(): print(f'{k:22s} {v}')
    print(f'handle words differing  {resid}   map handle/refnum differs {mr}   appdata differs {ad}')
    print(f'identical: {b == o}   differing bytes: {len(diff)}')
