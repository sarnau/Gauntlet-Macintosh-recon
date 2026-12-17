#!/usr/bin/env python3
"""Disassemble the CODE resources of a built app (or one CODE_n.bin) with m68k-elf-objdump.
Offsets are segment offsets AFTER the 4-byte CODE header (the Turbo/Segment Loader view).
Usage: tpdis.py <app.rsrc | CODE_n.bin> [seg] [start-hex end-hex]"""
import os, struct, subprocess, sys, tempfile, re
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import rsrcfork

OBJ = '/opt/homebrew/bin/m68k-elf-objdump'


def segments(path):
    d = open(path, 'rb').read()
    if path.endswith('.rsrc'):
        return {i: b for (t, i), (n, a, b) in rsrcfork.resources(d).items() if t == 'CODE'}
    m = re.search(r'CODE_(\d+)', path)
    return {int(m.group(1)) if m else 1: d}


def jt_entries(code0):
    above, below, jtlen, jtoff = struct.unpack('>IIII', code0[:16])
    return [struct.unpack('>HHHH', code0[16 + 8 * i:24 + 8 * i]) for i in range(jtlen // 8)]


def dis(code, start=0, end=None, names=None):
    with tempfile.NamedTemporaryFile(suffix='.bin', delete=False) as f:
        f.write(code[4:]); p = f.name
    args = [OBJ, '-b', 'binary', '-m', 'm68k:68000', '-D', '--start-address=%d' % start]
    if end is not None: args.append('--stop-address=%d' % end)
    args.append(p)
    out = subprocess.run(args, capture_output=True, text=True).stdout
    os.remove(p)
    res = []
    for line in out.splitlines():
        m = re.match(r'\s+([0-9a-f]+):\s+((?:[0-9a-f]{4} ?)+)\s*(.*)', line)
        if m:
            a = int(m.group(1), 16)
            if names and a in names: res.append('; ' + names[a])
            res.append('%04x: %-24s %s' % (a, m.group(2).strip(), m.group(3)))
    return res


if __name__ == '__main__':
    segs = segments(sys.argv[1])
    want = [int(sys.argv[2])] if len(sys.argv) > 2 else sorted(k for k in segs if k)
    rng = (int(sys.argv[3], 16), int(sys.argv[4], 16)) if len(sys.argv) > 4 else (0, None)
    names = {}
    if 0 in segs:
        for i, (off, _, sg, _) in enumerate(jt_entries(segs[0])):
            names.setdefault(sg, {})[off] = 'JT[%d] A5+%d' % (i, 32 + 8 * i + 2)
    for s in want:
        c = segs[s]
        print('==== CODE %d  len %d  header firstJT=$%04x entries=%d' % (s, len(c), *struct.unpack('>HH', c[:4])))
        print('\n'.join(dis(c, *rng, names=names.get(s))))
