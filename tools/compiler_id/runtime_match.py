#!/usr/bin/env python3
"""Match Gauntlet's language runtime (CODE 1 $0000-$04FF, split at RTS/JMP boundaries) against the CODE
resource of each Runtime.lib. Reports, per candidate, how many runtime routines occur verbatim and how many bytes
of the runtime are covered by 8-byte windows.
Usage: runtime_match.py <CODE_1.bin> name=<file with rsrc fork or .bin MacBinary> ..."""
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..'))
from rsrc import resources, macbinary
code = open(sys.argv[1], 'rb').read()[4:0x500]
# split into routines at rts (4e75) / jmp (a0) (4ed0) / jmp (a1) (4ed1)
pieces, start = [], 0
for i in range(0, len(code) - 1, 2):
    if code[i:i + 2] in (b'\x4e\x75', b'\x4e\xd0', b'\x4e\xd1'):
        pieces.append((start, code[start:i + 2])); start = i + 2
for a in sys.argv[2:]:
    name, path = a.split('=', 1)
    r = macbinary(path)[4] if path.endswith('.bin') else open(path + '/..namedfork/rsrc', 'rb').read()
    lib = b''.join(rd for rt, rid, rn, at, rd in resources(r) if rt == 'CODE')
    whole = [p for p in pieces if len(p[1]) >= 8 and p[1] in lib]
    cov = bytearray(len(code))
    for i in range(0, len(code) - 8, 2):
        if code[i:i + 8] in lib: cov[i:i + 8] = b'\1' * 8
    print(f'{name:10s} lib CODE {len(lib):6d} B | routines found whole: {len(whole):2d} of {sum(1 for p in pieces if len(p[1])>=8)} | runtime bytes covered: {sum(cov)} of {len(code)}')
