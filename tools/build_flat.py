#!/usr/bin/env python3
"""Build a flat 68000 image of a classic Mac app's CODE resources for Ghidra.
Layout: CODE n (incl. 4-byte header) at n*0x10000; A5 = 0x200000; globals below A5;
jump table at A5+off with each entry rewritten to its loaded form 'seg.w; JMP target.l'.
Usage: build_flat.py resource_dir out.bin  -> also writes out.bin.syms (JT index -> target)."""
import struct, sys, os, glob
src, out = sys.argv[1], sys.argv[2]
A5 = 0x200000
c0 = open(os.path.join(src, 'CODE_0.bin'), 'rb').read()
above, below, jtlen, jtoff = struct.unpack('>IIII', c0[:16])
img = bytearray(A5 + above + 0x100)
segs = {}
for p in glob.glob(os.path.join(src, 'CODE_*.bin')):
    n = int(p.rsplit('_', 1)[1][:-4])
    if n == 0: continue
    d = open(p, 'rb').read(); segs[n] = d
    img[n*0x10000:n*0x10000+len(d)] = d
syms = []
for i in range(jtlen // 8):
    e = c0[16+i*8:24+i*8]
    off, seg = struct.unpack('>H', e[:2])[0], struct.unpack('>H', e[4:6])[0]
    tgt = seg*0x10000 + 4 + off
    a = A5 + jtoff + i*8
    img[a:a+8] = struct.pack('>H', seg) + b'\x4e\xf9' + struct.pack('>I', tgt)  # loaded form: seg.w, JMP abs.l (code calls entry+2)
    syms.append((i, jtoff + i*8 + 2, seg, tgt))
open(out, 'wb').write(img)
with open(out + '.syms', 'w') as f:
    f.write(f'A5=0x{A5:x} below={below:#x} above={above:#x} jtoff={jtoff:#x}\n')
    for i, ao, seg, tgt in syms: f.write(f'{i} A5+{ao:#x} seg{seg} {tgt:#x}\n')
print(f'{out}: {len(img):#x} bytes, {len(segs)} segs, {len(syms)} JT entries, globals {A5-below:#x}..{A5:#x}')
