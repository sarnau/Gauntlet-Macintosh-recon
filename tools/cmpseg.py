#!/usr/bin/env python3
"""Compare the CODE resources of a Turbo-built app with Gauntlet's (resources/d1_Gauntlet/CODE_n.bin).

Usage:
  cmpseg.py <app.rsrc | dir with CODE_n.bin> [options]
    --ref DIR        reference CODE_n.bin directory (default resources/d1_Gauntlet)
    --seg N[=M]      compare only built segment N (with reference segment M, default M = N); repeatable
    --loose          treat the 16-bit operand of A5-relative instructions (JT calls, globals) as equal
    --procs          per-procedure report (default: only for segments that differ)
    -q               summary lines only

Per segment: identical / length / first differing offset. Per procedure (reference split at the
Turbo procedure starts: a LINK A6 preceded by its 4-byte register-save slot or MOVEM, ending at
RTS / JMP (A0) plus an optional MacsBug name): 'same' (same bytes at the same offset), 'moved'
(same bytes elsewhere in the built segment), or 'DIFF' with the first differing offset when compared
against the built procedure at the same index.
Offsets are segment offsets after the 4-byte CODE header.
"""
import os, re, struct, sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import rsrcfork

def load(path):
    if os.path.isdir(path):
        segs = {}
        for f in os.listdir(path):
            m = re.match(r'CODE_(\d+)\.bin$', f)
            if m: segs[int(m.group(1))] = open(os.path.join(path, f), 'rb').read()
        return segs
    d = open(path, 'rb').read()
    return {i: b for (t, i), (n, a, b) in rsrcfork.resources(d).items() if t == 'CODE'}


def jt_offsets(code0, seg):
    """Entry offsets (after the segment header) of the jump-table entries that point into segment seg."""
    n = struct.unpack('>I', code0[8:12])[0] // 8
    return {struct.unpack('>H', code0[16 + 8 * i:18 + 8 * i])[0] for i in range(n)
            if struct.unpack('>H', code0[20 + 8 * i:22 + 8 * i])[0] == seg}


def proc_starts(code, entries=()):
    """Offsets (after the header) of procedure starts: the 4-byte slot before LINK A6 (zeros) or the
    LINK itself when it is followed by MOVEM (the slot was used). entries = jump-table entry offsets
    of this segment (they find MOVEM procedures that follow string constants)."""
    c = code[4:]
    starts = set()
    for e in entries:
        if e < len(c) and c[e:e + 2] == b'\x4e\x56':
            starts.add(e - 4 if e >= 4 and c[e - 4:e] == b'\0\0\0\0' else e)
    for m in re.finditer(rb'\x4e\x56', c):
        o = m.start()
        if o & 1: continue
        if o >= 4 and c[o - 4:o] == b'\0\0\0\0':
            starts.add(o - 4)
        elif c[o + 4:o + 6] == b'\x48\xe7' or o == 0:
            # LINK + MOVEM: accept only when the previous bytes end a procedure (RTS / JMP (A0) / name)
            p = c[max(0, o - 10):o]
            if o == 0 or p.endswith(b'\x4e\x75') or p.endswith(b'\x4e\xd0') or (len(p) >= 8 and p[-8] & 0x80 and p[-7:].isascii()):
                starts.add(o)
    return sorted(starts)


def loose_mask(c):
    """c with every extension word that holds an A5 displacement (d16(A5): JT calls, globals)
    replaced by $AAAA. Instruction boundaries come from objdump (tpdis)."""
    import tpdis
    b = bytearray(c)
    for line in tpdis.dis(b'\0\0\0\0' + c):
        m = re.match(r'([0-9a-f]+): ((?:[0-9a-f]{4} ?)+)\s+(.*)', line)
        if not m or '%a5@(' not in m.group(3): continue
        a = int(m.group(1), 16); words = m.group(2).split()
        for d in re.findall(r'%a5@\((-?\d+)\)', m.group(3)):
            w = '%04x' % (int(d) & 0xffff)
            for k in range(1, len(words)):
                if words[k] == w: b[a + 2 * k:a + 2 * k + 2] = b'\xaa\xaa'
    return bytes(b)


def compare(built, ref, loose=False, procs=False, quiet=False, label='', bent=(), rent=()):
    nb, nr = built[4:], ref[4:]
    hdr = 'header built %s ref %s' % (built[:4].hex(), ref[:4].hex())
    cb, cr = (loose_mask(nb), loose_mask(nr)) if loose else (nb, nr)
    if cb == cr:
        print('%s identical (%d bytes)%s %s' % (label, len(nr), ' [loose]' if loose else '', hdr if built[:4] != ref[:4] else ''))
        if not procs: return True
    else:
        i = next((k for k in range(min(len(cb), len(cr))) if cb[k] != cr[k]), min(len(cb), len(cr)))
        print('%s DIFFERENT: built %d bytes, ref %d bytes, first difference at $%04x; %s' % (label, len(nb), len(nr), i, hdr))
    if quiet: return cb == cr
    rs, bs = proc_starts(ref, rent), proc_starts(built, bent)
    rs_b = rs + [len(nr)]; bs_b = bs + [len(nb)]
    same = moved = diff = 0
    for k, s in enumerate(rs):
        rp = cr[s:rs_b[k + 1]]
        st = 'same' if cb[s:s + len(rp)] == rp else None
        if st is None:
            j = cb.find(rp)
            if j >= 0: st = 'moved to $%04x' % j
        if st is None:
            # compare with the built procedure of the same index
            if k < len(bs):
                bp = cb[bs[k]:bs_b[k + 1]]
                d = next((x for x in range(min(len(bp), len(rp))) if bp[x] != rp[x]), min(len(bp), len(rp)))
                st = 'DIFF (built proc #%d at $%04x, %d vs %d bytes, first diff at +$%x)' % (k, bs[k], len(bp), len(rp), d)
            else:
                st = 'DIFF (no built proc #%d)' % k
            diff += 1
        elif st == 'same': same += 1
        else: moved += 1
        if procs or not st.startswith('same'):
            print('   proc #%-3d ref $%04x..$%04x %-6d %s' % (k, s, rs_b[k + 1], len(rp), st))
    print('   procedures: %d same, %d moved, %d different (ref %d, built %d)' % (same, moved, diff, len(rs), len(bs)))
    return cb == cr


def main():
    a = sys.argv[1:]
    if not a or a[0] in ('-h', '--help'):
        print(__doc__); return
    built = load(a[0])
    ref_dir = os.path.join(HERE, '..', 'resources', 'd1_Gauntlet')
    pairs, loose, procs, quiet = [], False, False, False
    i = 1
    while i < len(a):
        if a[i] == '--ref': ref_dir = a[i + 1]; i += 1
        elif a[i] == '--seg':
            n, _, m = a[i + 1].partition('='); pairs.append((int(n), int(m or n))); i += 1
        elif a[i] == '--loose': loose = True
        elif a[i] == '--procs': procs = True
        elif a[i] == '-q': quiet = True
        i += 1
    ref = load(ref_dir)
    if not pairs: pairs = [(n, n) for n in sorted(built) if n in ref]
    ok = True
    if 0 in built and 0 in ref and any(n == 0 for n, m in pairs) or (not [p for p in a if p == '--seg'] and 0 in built):
        b0, r0 = built[0], ref[0]
        hb, hr = struct.unpack('>IIII', b0[:16]), struct.unpack('>IIII', r0[:16])
        print('CODE 0: above A5 %d/%d, below A5 (globals) %d/%d, JT entries %d/%d (built/ref)%s' % (
            hb[0], hr[0], hb[1], hr[1], hb[2] // 8, hr[2] // 8, '  identical' if b0 == r0 else ''))
        for i in range(min(hb[2], hr[2]) // 8):
            eb, er = b0[16 + 8 * i:24 + 8 * i], r0[16 + 8 * i:24 + 8 * i]
            if eb != er:
                print('   first differing JT entry: [%d] built seg %d off $%04x, ref seg %d off $%04x' % (
                    i, struct.unpack('>H', eb[4:6])[0], struct.unpack('>H', eb[:2])[0],
                    struct.unpack('>H', er[4:6])[0], struct.unpack('>H', er[:2])[0]))
                break
    pairs = [(n, m) for n, m in pairs if n != 0]
    for n, m in pairs:
        if n not in built or m not in ref:
            print('CODE %d: missing (%s)' % (n, 'built' if n not in built else 'ref')); ok = False; continue
        ok &= compare(built[n], ref[m], loose, procs, quiet, 'CODE %d vs ref %d:' % (n, m),
                      jt_offsets(built[0], n) if 0 in built else (), jt_offsets(ref[0], m) if 0 in ref else ())
    extra = sorted(set(built) - set(ref)) + sorted(set(ref) - set(built))
    if extra and not [p for p in a if p == '--seg']: print('segments only in one of the two:', extra)
    sys.exit(0 if ok else 1)


if __name__ == '__main__':
    main()
