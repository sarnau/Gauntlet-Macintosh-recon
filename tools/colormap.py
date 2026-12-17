#!/usr/bin/env python3
"""Map every procedure of the Color build (resources/d2_Gauntlet_(Color)) to its B&W counterpart.

Usage: .venv/bin/python tools/colormap.py [--json research/recreation/colormap/procmap.json] [--md docs/COLOR_MAP.md]

Per Color procedure (split like tools/scoreboard.py: Turbo frame starts, JT entries from CODE 0):
  class 'loose'   = byte-identical to a B&W procedure once A5 displacements (globals, JT calls) are
                    masked (B&W MacsBug name stripped first if the Color one has none) -> reuse the B&W
                    source verbatim (if 'exact', the bytes are identical even unmasked)
  class 'similar' = best B&W counterpart by instruction-mnemonic similarity (>= 0.5) or Ghidra name
  class 'new'     = no counterpart
B&W names come from the finished src/segNN.inc (the '{ $XXXX JT[n] ...' comment before each heading).
"""
import difflib, json, os, re, struct, sys
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
from cmpseg import load, loose_mask
from scoreboard import procs_of, jt_map
import tpdis

BW = os.path.join(ROOT, 'resources', 'd1_Gauntlet')
MARK = '<!-- manual section: kept when tools/colormap.py regenerates the tables above -->'
CO = os.path.join(ROOT, 'resources', 'd2_Gauntlet_(Color)')


def macsbug(c, st, e):
    """(end without the name, name) if the procedure ends with an 8-byte MacsBug name before e."""
    # name follows the return: find the last return in the procedure
    for k in range(st, e - 9, 2):
        pass
    return None


def split(code, code0, seg):
    c = code[seg][4:]
    out = []
    for st, e, j in procs_of(code[seg], code0, seg):
        if seg == 1:
            e = min(e, 0x2296 if len(c) > 0x2296 else e)
        out.append(dict(seg=seg, start=st, end=e, jt=j, link=st + 4 if c[st:st + 4] == b'\0\0\0\0' else st))
    return out


def mnem(dis_lines, st, e):
    r = []
    for a, txt in dis_lines:
        if st <= a < e:
            op = txt.split()[0] if txt else ''
            r.append(op)
    return r


def disl(code_s):
    res = []
    for line in tpdis.dis(code_s):
        m = re.match(r'([0-9a-f]+): ((?:[0-9a-f]{4} ?)+)\s+(.*)', line)
        if m: res.append((int(m.group(1), 16), m.group(3)))
    return res


def strip_name(b):
    """remove an 8-byte MacsBug name that directly follows RTS / JMP (A0) (B&W {$D+} procedures)."""
    for ret in (b'\x4e\x75', b'\x4e\xd0'):
        i = 0
        while True:
            i = b.find(ret, i)
            if i < 0 or i & 1:
                if i < 0: break
                i += 1; continue
            n = b[i + 2:i + 10]
            if len(n) == 8 and n[0] & 0x80 and all(0x20 <= x < 0x7f for x in n[1:]):
                return b[:i + 2] + b[i + 10:], (chr(n[0] & 0x7f) + n[1:].decode()).rstrip()
            i += 2
    return b, None


def bw_names():
    names = {}
    for s in range(2, 13):
        lines = open(os.path.join(ROOT, 'src', 'seg%02d.inc' % s)).read().split('\n')
        for k, l in enumerate(lines):
            m = re.match(r'\s*\{ \$([0-9A-F]{4}) JT\[([^\]]*)\]', l)
            if not m: continue
            for l2 in lines[k + 1:k + 12]:
                m2 = re.match(r'\s*(procedure|function)\s+(\w+)', l2)
                if m2: names[(s, int(m.group(1), 16))] = m2.group(2); break
    return names


def main():
    a = sys.argv[1:]
    jpath = os.path.join(ROOT, 'research', 'recreation', 'colormap', 'procmap.json')
    mpath = os.path.join(ROOT, 'docs', 'COLOR_MAP.md')
    if '--json' in a: jpath = a[a.index('--json') + 1]
    if '--md' in a: mpath = a[a.index('--md') + 1]
    bw, co = load(BW), load(CO)
    names = bw_names()
    gh = {}
    for l in open(os.path.join(ROOT, 'research', 'recreation', 'colormap', 'color_names.tsv')):
        p = l.split('\t')
        if len(p) >= 4: gh[int(p[0], 16)] = (p[1], int(p[3], 16))
    cfun = {}
    for l in open(os.path.join(ROOT, 'research', 'recreation', 'colormap', 'color_funcs.tsv')):
        p = l.split('\t'); cfun[int(p[0], 16)] = p[1]
    B, C = [], []
    for build, out, maxs in ((bw, B, 12), (co, C, 11)):
        for s in range(1, maxs + 1):
            ps = split(build, build[0], s)
            if s == 1: ps = [p for p in ps if p['start'] >= 0x218e][:1]
            seg = build[s][4:]
            m = loose_mask(seg)
            dl = disl(build[s])
            for p in ps:
                raw = seg[p['start']:p['end']]
                lo = m[p['start']:p['end']]
                p['raw'], p['lo'] = raw, lo
                p['raw_s'], p['mb'] = strip_name(raw)
                p['lo_s'], _ = strip_name(lo)
                p['mn'] = mnem(dl, p['start'], p['end'])
                p['frame'] = -struct.unpack('>h', seg[p['link'] + 2:p['link'] + 4])[0] if seg[p['link']:p['link'] + 2] == b'\x4e\x56' else None
                out.append(p)
    for p in B:
        p['name'] = 'main' if p['seg'] == 1 else names.get((p['seg'], p['link']), 'S%02d_%04X' % (p['seg'], p['link']))
    # segment correspondence (for tie-breaking)
    segmap = {1: [1], 2: [2], 3: [3], 4: [4], 5: [5, 6], 6: [7], 7: [8], 8: [9], 9: [10], 10: [11], 11: [12]}
    used = set()
    res = []
    for p in C:
        cands = [q for q in B if q['lo_s'] == p['lo'] or q['lo'] == p['lo']]
        if len(cands) > 1:
            pref = [q for q in cands if q['seg'] in segmap[p['seg']] and id(q) not in used]
            cands = pref or cands
            # same offset first
            same = [q for q in cands if q['start'] == p['start']]
            cands = same or cands
        r = dict(seg=p['seg'], jt=p['jt'], start=p['start'], link=p['link'], size=p['end'] - p['start'],
                 frame=p['frame'], ghidra=cfun.get(p['seg'] * 0x10000 + p['link'] + 4))
        if cands:
            q = cands[0]; used.add(id(q))
            r.update(cls='loose', exact=(q['raw_s'] == p['raw'] or q['raw'] == p['raw']), bw_seg=q['seg'], bw_jt=q['jt'],
                     bw_start=q['start'], bw_size=q['end'] - q['start'], bw_name=q['name'], bw_macsbug=q['mb'],
                     ratio=1.0)
        res.append([r, p])
    # similar: greedy one-to-one by mnemonic similarity within the corresponding B&W segments,
    # then (for what is left) the best B&W procedure anywhere, then the Ghidra name match
    def ratio(p, q):
        if abs(len(q['mn']) - len(p['mn'])) > max(len(q['mn']), len(p['mn'])) * 0.7: return 0
        return difflib.SequenceMatcher(None, p['mn'], q['mn'], autojunk=False).ratio()
    todo = [(r, p) for r, p in res if 'cls' not in r]
    pairs = []
    for k, (r, p) in enumerate(todo):
        for q in B:
            if id(q) in used or q['seg'] not in segmap[p['seg']]: continue
            x = ratio(p, q)
            if x >= 0.5: pairs.append((x, k, id(q), q))
    pairs.sort(key=lambda t: -t[0])
    done = set()
    def setsim(r, q, x):
        r.update(cls='similar', bw_seg=q['seg'], bw_jt=q['jt'], bw_start=q['start'], bw_size=q['end'] - q['start'],
                 bw_name=q['name'], bw_macsbug=q['mb'], ratio=round(x, 2))
    for x, k, qi, q in pairs:
        if k in done or qi in used: continue
        done.add(k); used.add(qi); setsim(todo[k][0], q, x)
    for k, (r, p) in enumerate(todo):
        if k in done: continue
        best, br = None, 0
        for q in B:
            x = ratio(p, q)
            if x > br: best, br = q, x
        ghq = gh.get(p['seg'] * 0x10000 + p['link'] + 4)
        if ghq:
            gq = [q for q in B if q['seg'] * 0x10000 + q['link'] + 4 == ghq[1]]
            if gq and ratio(p, gq[0]) > 0.3: best, br = gq[0], ratio(p, gq[0])
        if best is not None and br >= 0.6:
            setsim(r, best, br); r['shared'] = id(best) in used
        else:
            r.update(cls='new', ratio=round(br, 2), near=best['name'] if best else None)
    # B&W procedures without a Color counterpart
    hit = {(r['bw_seg'], r['bw_start']) for r, p in res if 'bw_seg' in r}
    gone = [dict(seg=q['seg'], jt=q['jt'], start=q['start'], size=q['end'] - q['start'], name=q['name'], macsbug=q['mb'])
            for q in B if (q['seg'], q['start']) not in hit]
    os.makedirs(os.path.dirname(jpath), exist_ok=True)
    json.dump(dict(color=[r for r, p in res], bw_unmatched=gone), open(jpath, 'w'), indent=1)
    # markdown
    L = ['# Color build: procedure map', '',
         'Generated by `tools/colormap.py` (do not edit by hand). Every procedure of `resources/d2_Gauntlet_(Color)` '
         'CODE 1–11, matched against the B&W build.', '',
         '- **loose**: identical to the B&W procedure once A5 displacements (globals, JT calls) are masked, '
         'so the B&W source can be reused verbatim (✓ in *exact* = identical even unmasked). '
         'A B&W MacsBug name is ignored when the Color procedure has none.',
         '- **similar**: best B&W counterpart by instruction-mnemonic similarity (ratio shown) or by the Ghidra name match.',
         '- **new**: nothing similar in B&W.', '',
         'Offsets are segment offsets after the 4-byte CODE header (procedure start, i.e. the zero slot or LINK+MOVEM).', '']
    from collections import Counter
    tot = Counter(r['cls'] for r, p in res)
    L.append('Totals: %d procedures: %d loose, %d similar, %d new.' % (len(res), tot['loose'], tot['similar'], tot['new']))
    L.append('')
    for s in range(1, 12):
        rows = [r for r, p in res if r['seg'] == s]
        cnt = Counter(r['cls'] for r in rows)
        sz = Counter(); [sz.update({r['cls']: r['size']}) for r in rows]
        L.append('## Color CODE %d (%d bytes, %d procedures: %d loose / %d similar / %d new; bytes %d / %d / %d)' % (
            s, len(co[s]) - 4, len(rows), cnt['loose'], cnt['similar'], cnt['new'], sz['loose'], sz['similar'], sz['new']))
        L.append('')
        L.append('| Color off | JT | size | class | B&W | B&W name | ratio | Ghidra (Color) |')
        L.append('|---|---|---|---|---|---|---|---|')
        for r in rows:
            bwc = ('CODE %d $%04X JT[%s] %d' % (r['bw_seg'], r['bw_start'], r['bw_jt'] if r['bw_jt'] is not None else '-', r['bw_size'])) if 'bw_seg' in r else ''
            cl = r['cls'] + (' ✓' if r.get('exact') else '')
            L.append('| $%04X | %s | %d | %s | %s | %s | %s | %s |' % (
                r['start'], r['jt'] if r['jt'] is not None else 'dead', r['size'], cl, bwc,
                r.get('bw_name', '') + ((' (%s)' % r['bw_macsbug']) if r.get('bw_macsbug') and r['bw_macsbug'].upper() != r.get('bw_name', '').upper()[:8] else ''),
                r['ratio'] if r['cls'] != 'loose' else '', r.get('ghidra') or ''))
        L.append('')
    L.append('## B&W procedures with no Color counterpart')
    L.append('')
    for g in gone:
        L.append('- CODE %d $%04X JT[%s] %d bytes %s%s' % (g['seg'], g['start'], g['jt'] if g['jt'] is not None else 'dead', g['size'], g['name'],
                                                     (' (%s)' % g['macsbug']) if g['macsbug'] else ''))
    keep = ''
    if os.path.exists(mpath):
        old = open(mpath).read()
        if MARK in old: keep = old[old.index(MARK):]
    open(mpath, 'w').write('\n'.join(L) + '\n' + ('\n' + keep if keep else ''))
    print('wrote', jpath, mpath, dict(tot))


if __name__ == '__main__':
    main()
