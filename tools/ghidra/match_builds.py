#!/usr/bin/env python3
"""Match functions between the B&W and Color Ghidra programs by mnemonic sequence.
Input: research/recreation/colormap/bw_funcs.tsv, color_funcs.tsv (addr, name, mnemonics) exported from Ghidra.
Output: research/recreation/colormap/color_names.tsv (color_addr, bw_name, score) for named B&W functions."""
import difflib, sys
def load(p):
    out = []
    for line in open(p):
        a, n, m = (line.rstrip('\n').split('\t') + [''])[:3]
        out.append((int(a, 16), n, m.split()))
    return out
B = load('research/recreation/colormap/bw_funcs.tsv'); C = load('research/recreation/colormap/color_funcs.tsv')
# B&W segment -> Color segment (Color has no SCROLL segment; CODE 7..12 became 6..11)
SEG = {1: [1, 2], 2: [2, 3], 3: [3, 4], 4: [4, 5], 5: [5], 6: [5], 7: [6, 7], 8: [7, 8], 9: [8, 9], 10: [9, 10], 11: [10, 11], 12: [11]}
named = [b for b in B if not b[1].startswith(('seg', 'FUN_'))]
used = set(); res = []
# exact matches first, then best fuzzy
for exact in (True, False):
    for ba, bn, bm in named:
        if any(r[1] == bn for r in res): continue
        best = None
        for ca, cn, cm in C:
            if ca in used or (ca >> 16) not in SEG.get(ba >> 16, []): continue
            if exact:
                if cm == bm and len(bm) > 3: best = (1.0, ca); break
            else:
                if abs(len(cm) - len(bm)) > max(8, len(bm) // 3): continue
                r = difflib.SequenceMatcher(None, bm, cm, autojunk=False).ratio()
                if not best or r > best[0]: best = (r, ca)
        if best and best[0] >= (1.0 if exact else 0.6):
            used.add(best[1]); res.append((best[1], bn, best[0], ba))
with open('research/recreation/colormap/color_names.tsv', 'w') as f:
    for ca, bn, r, ba in sorted(res):
        f.write(f'{ca:x}\t{bn}\t{r:.2f}\t{ba:x}\n')
print(f'{len(B)} B&W funcs ({len(named)} named), {len(C)} Color funcs; matched {len(res)}')
for ca, bn, r, ba in sorted(res): print(f'  {ba:06x} {bn:28s} -> {ca:06x}  {r:.2f}')
print('unmatched named:', [b[1] for b in named if b[1] not in {r[1] for r in res}])
