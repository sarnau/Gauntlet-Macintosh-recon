#!/usr/bin/env python3
"""Scoreboard: compare a Turbo build of src/Gauntlet.pas with Gauntlet's CODE resources.

Usage: scoreboard.py <built app .rsrc | dir with CODE_n.bin> [--seg N ...] [--procs] [--ref DIR]

CODE 0: identical? (A5 sizes, first differing jump-table entry).
CODE 1: length of the identical prefix (the main body starts at $218E).
CODE 2-12: per procedure, matched by jump-table index (dead procedures by their order):
  same   = identical bytes at the original offset
  moved  = identical bytes, but at another offset (an earlier procedure has the wrong size)
  loose  = identical once A5 displacements (globals, JT calls) are masked: a global/JT issue
  DIFF   = different; '+$x' is the first differing byte from the procedure start
"bytes" = bytes of the original covered by same+moved procedures.
--procs lists every procedure (default: only those not 'same', for the segments asked with --seg,
or a one-line summary per segment when no --seg is given).
"""
import os, struct, sys
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from cmpseg import load, proc_starts, jt_offsets, loose_mask


def jt_map(code0):
    n = struct.unpack('>I', code0[8:12])[0] // 8
    return [(struct.unpack('>H', code0[20 + 8 * i:22 + 8 * i])[0], struct.unpack('>H', code0[16 + 8 * i:18 + 8 * i])[0])
            for i in range(n)]


def procs_of(code, code0, seg):
    """[(start, end, jt or None)] in body order (offsets after the header)."""
    c = code[4:]
    starts = proc_starts(code, jt_offsets(code0, seg))
    if seg == 1: starts = [s for s in starts if s >= 0x218e]
    at = {}
    for j, (s, off) in enumerate(jt_map(code0)):
        if s == seg: at[off] = j
    res = []
    for k, s in enumerate(starts):
        e = starts[k + 1] if k + 1 < len(starts) else len(c)
        link = s + 4 if c[s:s + 4] == b'\0\0\0\0' else s
        res.append((s, e, at.get(link)))
    return res


def main():
    a = sys.argv[1:]
    if not a or a[0] in ('-h', '--help'): print(__doc__); return
    built = load(a[0])
    ref_dir = os.path.join(HERE, '..', 'resources', 'd1_Gauntlet')
    segs, show = [], False
    i = 1
    while i < len(a):
        if a[i] == '--seg': segs.append(int(a[i + 1])); i += 1
        elif a[i] == '--procs': show = True
        elif a[i] == '--ref': ref_dir = a[i + 1]; i += 1
        i += 1
    ref = load(ref_dir)
    b0, r0 = built.get(0, b''), ref[0]
    if b0 == r0:
        print('CODE 0   identical (%d JT entries, %d bytes of globals)' % (len(jt_map(r0)), struct.unpack('>I', r0[4:8])[0]))
    else:
        hb, hr = struct.unpack('>IIII', b0[:16]), struct.unpack('>IIII', r0[:16])
        print('CODE 0   DIFFERENT: globals %d/%d, JT entries %d/%d (built/ref)' % (hb[1], hr[1], hb[2] // 8, hr[2] // 8))
        jb, jr = jt_map(b0), jt_map(r0)
        for j in range(min(len(jb), len(jr))):
            if jb[j][0] != jr[j][0]:
                print('         first JT entry in another segment: [%d] built CODE %d, ref CODE %d' % (j, jb[j][0], jr[j][0])); break
        else:
            if len(jb) == len(jr): print('         every JT entry is in the right segment')
        offs = [j for j in range(min(len(jb), len(jr))) if jb[j] != jr[j]]
        print('         %d JT entries point elsewhere%s (expected until the procedures before them match)' % (
            len(offs), (': first [%d]' % offs[0]) if offs else ''))
        bad = []
        for s in sorted(k for k in ref if k):
            if s in built and s in ref:
                ob = [j for st, e, j in procs_of(built[s], b0, s)]
                orf = [j for st, e, j in procs_of(ref[s], r0, s)]
                if ob != orf: bad.append(s)
        print('         procedure/JT order per segment: %s' % ('identical in all segments' if not bad else
              'DIFFERENT in CODE ' + ', '.join(map(str, bad))))
    if 1 in built:
        cb, cr = built[1], ref[1]
        n = next((k for k in range(min(len(cb), len(cr))) if cb[k] != cr[k]), min(len(cb), len(cr)))
        print('CODE 1   %s: identical prefix $%04X of $%04X (file offsets incl. header; main body slot at $2192)' % (
            'identical' if cb == cr else 'DIFFERENT', n, len(cr)))
    tot_b = tot_r = 0
    tot = [0, 0, 0, 0]
    want = segs or sorted(k for k in ref if k)
    print('%-6s %6s %6s %5s %5s %5s %5s %5s %8s' % ('seg', 'built', 'ref', 'procs', 'same', 'moved', 'loose', 'diff', 'bytes'))
    for s in want:
        if s not in built or s not in ref:
            print('CODE %-2d missing' % s); continue
        rb, rr = built[s][4:], ref[s][4:]
        rp = procs_of(ref[s], r0, s)
        bp = procs_of(built[s], b0, s) if b0 else []
        bjt = {j: (st, e) for st, e, j in bp if j is not None}
        bdead = [(st, e) for st, e, j in bp if j is None]
        rdead = 0
        mb, mr = loose_mask(rb), loose_mask(rr)
        cnt = [0, 0, 0, 0]; matched = 0; lines = []
        for st, e, j in rp:
            ref_bytes = rr[st:e]
            if j is not None: other = bjt.get(j)
            else:
                other = bdead[rdead] if rdead < len(bdead) else None; rdead += 1
            if rb[st:e] == ref_bytes:
                k, txt = 0, 'same'
            elif rb.find(ref_bytes) >= 0:
                k, txt = 1, 'moved to $%04X' % rb.find(ref_bytes)
            elif other and mb[other[0]:other[1]] == mr[st:e]:
                k, txt = 2, 'loose (built $%04X)' % other[0]
            elif other:
                bb = rb[other[0]:other[1]]
                d = next((x for x in range(min(len(bb), len(ref_bytes))) if bb[x] != ref_bytes[x]), min(len(bb), len(ref_bytes)))
                k, txt = 3, 'DIFF built $%04X %d bytes, first diff +$%X' % (other[0], len(bb), d)
            else:
                k, txt = 3, 'DIFF (not in build)'
            cnt[k] += 1
            if k < 2: matched += e - st
            if show or (segs and k): lines.append('   $%04X..$%04X %5d  JT[%s]  %s' % (st, e, e - st, j if j is not None else '-', txt))
        if s == 1 and rb == rr: matched = len(rr)
        print('CODE %-2d %6d %6d %5d %5d %5d %5d %5d %8s' % (s, len(rb), len(rr), len(rp), *cnt, '%d/%d' % (matched, len(rr))))
        for l in lines: print(l)
        tot = [x + y for x, y in zip(tot, cnt)]; tot_b += matched; tot_r += len(rr)
    print('total  %20d %5d %5d %5d %5d %8s' % (sum(tot), *tot, '%d/%d' % (tot_b, tot_r)))


if __name__ == '__main__':
    main()
