#!/usr/bin/env python3
"""Pair B&W functions with Color functions by call sites: functions named in both builds call the
same routines in the same order, so aligning their callee lists pairs up the callees that only one
build has a name for. Input: research/recreation/colormap/{bw,color}_calls.tsv (ExportCalls.java). Prints votes."""
import difflib, collections
def load(p):
    out = {}
    for l in open(p):
        a, n, c = (l.rstrip('\n').split('\t') + [''])[:3]
        out[n] = [tuple(x.split(':', 1)) for x in c.split()]
    return out
B = load('research/recreation/colormap/bw_calls.tsv'); C = load('research/recreation/colormap/color_calls.tsv')
generic = lambda n: n.startswith(('seg', 'FUN_', 'JT_'))
votes = collections.defaultdict(collections.Counter)
for name in set(B) & set(C):
    if generic(name): continue
    b, c = B[name], C[name]
    key = lambda seq: [n if not generic(n) else '?' for _, n in seq]
    sm = difflib.SequenceMatcher(None, key(b), key(c), autojunk=False)
    for op, i1, i2, j1, j2 in sm.get_opcodes():
        if op in ('equal', 'replace') and i2 - i1 == j2 - j1:
            for (ba, bn), (ca, cn) in zip(b[i1:i2], c[j1:j2]):
                if not generic(bn) and generic(cn): votes[bn][(ca, cn)] += 1
for bn, cnt in sorted(votes.items()):
    (ca, cn), v = cnt.most_common(1)[0]
    print(f'{bn:24s} -> {ca:>6s} {cn:14s} votes {v}/{sum(cnt.values())}')
