#!/usr/bin/env python3
"""Generate the Color-build source tree src_color/ from the Color CODE resources and the finished
B&W source in src/ (one-shot; refuses to overwrite existing src_color files unless --force).

  .venv/bin/python tools/colormap.py      # first: research/recreation/colormap/procmap.json
  .venv/bin/python tools/colorglob.py     # first: research/recreation/colormap/a5map.json
  .venv/bin/python tools/colorskel.py [--force] [--stubs-only]

What it does (same analysis as tools/skelgen.py, on resources/d2_Gauntlet_(Color)):
  * every Color procedure per segment (body order), JT index, frame, parameter bytes, nesting;
  * per segment the forward declarations that reproduce the Color JT order;
  * names: the B&W name of the procedure's *identity* (the B&W procedure called at the same call
    sites, from research/recreation/colormap/a5map.json), else the Ghidra Color name, else Cnn_XXXX;
  * signatures: the B&W one when the parameter/result sizes agree, else guessed like skelgen;
  * bodies: the B&W source block copied verbatim when the Color procedure (and all procedures
    nested in it) is a 'loose' match of a B&W procedure; otherwise a stub that makes the calls
    of the original (so the JT comes out right);
  * globals: every B&W global moved to its Color A5 offset (evidence from the loose pairs),
    new Color-only globals as gNNNN, padding in between (24908 bytes below A5).
Writes src_color/Gauntlet.pas, src_color/segNN.inc (NN = 02..11, Color numbering) and the
all-stub versions to research/recreation/color/stubs/ (once used for single-segment builds; removed after the recreation).
"""
import json, os, re, struct, sys
from collections import defaultdict, Counter

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import tpdis
from cmpseg import proc_starts, jt_offsets

REF = os.path.join(ROOT, 'resources', 'd2_Gauntlet_(Color)')
BWREF = os.path.join(ROOT, 'resources', 'd1_Gauntlet')
SRC = os.path.join(ROOT, 'src')
OUT = os.path.join(ROOT, 'src_color')
SKEL = os.path.join(ROOT, 'research', 'recreation', 'color')
NSEG = 11
SEGS = range(1, NSEG + 1)
code = {s: open(os.path.join(REF, 'CODE_%d.bin' % s), 'rb').read() for s in range(0, NSEG + 1)}
c0 = code[0]
NJT = struct.unpack('>I', c0[8:12])[0] // 8
JT = [struct.unpack('>HHHH', c0[16 + 8 * i:24 + 8 * i]) for i in range(NJT)]
JT = [(seg, off) for off, _, seg, _ in JT]
JT_AT = {(s, o): i for i, (s, o) in enumerate(JT)}
NCODE1 = sum(1 for s, o in JT if s == 1)      # 36
MAIN_START, MAIN_END = 0x218e, 0x2280
QD_GLOBALS = -206
TOTAL = struct.unpack('>I', c0[4:8])[0]

# CODE 1 JT entries of the Color build (tools/tpunits.py): PackIntf, OSIntf, runtime
GLUE = {2: 'SFPutFile', 3: 'SFGetFile', 4: 'NumToString', 5: 'NewPtr', 6: 'DisposPtr',
        7: 'GetPtrSize', 8: 'GetHandleSize', 9: 'HLock', 10: 'BlockMove', 11: 'MemError',
        12: 'VInstall', 13: 'VRemove', 14: 'PBOpen', 15: 'PBWrite', 16: 'FSOpen', 17: 'FSClose', 18: 'FSRead',
        19: 'FSWrite', 20: 'GetVInfo', 21: 'GetVol', 22: 'SetVol', 23: 'Create', 24: 'FSDelete',
        25: 'SetFPos'}
GLUE_CALL = {
    'SFPutFile': 'SFPutFile(sPt, sS, sS, nil, sReply)',
    'SFGetFile': 'SFGetFile(sPt, sS, nil, -1, sTypes, nil, sReply)',
    'NumToString': 'NumToString(sL, sS)',
    'NewPtr': 'sP := NewPtr(sL)',
    'DisposPtr': 'DisposPtr(sP)',
    'GetPtrSize': 'sL := GetPtrSize(sP)',
    'GetHandleSize': 'sL := GetHandleSize(sH)',
    'HLock': 'HLock(sH)',
    'BlockMove': 'BlockMove(sP, sP, sL)',
    'MemError': 'sI := MemError',
    'VInstall': 'sI := VInstall(QElemPtr(sP))',
    'VRemove': 'sI := VRemove(QElemPtr(sP))',
    'PBOpen': 'sI := PBOpen(ParmBlkPtr(sP), false)',
    'PBWrite': 'sI := PBWrite(ParmBlkPtr(sP), false)',
    'FSOpen': 'sI := FSOpen(sS, sI, sI)',
    'FSClose': 'sI := FSClose(sI)',
    'FSRead': 'sI := FSRead(sI, sL, sP)',
    'FSWrite': 'sI := FSWrite(sI, sL, sP)',
    'GetVInfo': 'sI := GetVInfo(sI, @sS, sI, sL)',
    'GetVol': 'sI := GetVol(@sS, sI)',
    'SetVol': 'sI := SetVol(@sS, sI)',
    'Create': 'sI := Create(sS, sI, sOT, sOT)',
    'FSDelete': 'sI := FSDelete(sS, sI)',
    'SetFPos': 'sI := SetFPos(sI, sI, sL)',
}
RUNTIME = {27: ('long div', 'sL := sL div sL'), 28: ('long mod', 'sL := sL mod sL'),
           29: ('string concat (first)', "sS := concat(sS, sS)"),
           30: ('string assign', 'sS := sS'), 31: ('string concat (append)', None),
           32: ('set constructor', None), 33: ('set add element', None),
           34: ('set add range', 'sB := sI in [1..sI]'), 35: ('set in', 'sB := sI in [sI]')}


def disasm(s):
    out = []
    for line in tpdis.dis(code[s]):
        if line.startswith(';'): continue
        out.append((int(line[:4], 16), line[6:30].split(), line[31:].strip()))
    return out


def ret_bytes(c, link, end):
    i = link
    while i < end - 1:
        if c[i:i + 2] == b'\x4e\x5e':
            t = c[i + 2:i + 10]
            if t[:2] == b'\x4e\x75': return 0, i
            if t[:4] == b'\x2e\x9f\x4e\x75': return 4, i
            if t[:2] == b'\x20\x5f':
                w = struct.unpack('>H', t[2:4])[0]
                if (w & 0xf1ff) == 0x508f: return ((w >> 9) & 7) or 8, i
                if w == 0x4fef: return struct.unpack('>H', t[4:6])[0], i
        i += 2
    return None, None


# ---------------------------------------------------------------- B&W source
def split_heading(text):
    """'procedure X(a: integer; var b: T): R;' -> (kind, name, [(isvar, name, type)], result)"""
    m = re.match(r'\s*(procedure|function)\s+(\w+)\s*(\((.*?)\))?\s*(:\s*(\w+))?\s*;', text, re.S)
    if not m: return None
    params = []
    if m.group(4):
        for grp in m.group(4).split(';'):
            grp = grp.strip()
            if not grp: continue
            isvar = grp.startswith('var ')
            if isvar: grp = grp[4:]
            names, typ = grp.rsplit(':', 1)
            for n in names.split(','):
                params.append((isvar, n.strip(), typ.strip()))
    return m.group(1), m.group(2), params, m.group(6)


def heading_span(lines, k):
    """line range [k, e) of the procedure heading starting at line k (up to the ';' at depth 0)."""
    depth, txt = 0, ''
    for e in range(k, min(k + 12, len(lines))):
        l = re.sub(r'\{[^}]*\}', '', lines[e])
        for ch_i, ch in enumerate(l):
            if ch == '(': depth += 1
            elif ch == ')': depth -= 1
        txt += lines[e] + '\n'
        if depth == 0 and re.search(r'\)\s*(:\s*\w+\s*)?;|^\s*(procedure|function)\s+\w+\s*(:\s*\w+\s*)?;', re.sub(r'\{[^}]*\}', '', txt.replace('\n', ' '))):
            return e + 1, txt
    return k + 1, lines[k]


def parse_bw_source():
    """B&W procedures from src/segNN.inc: {(seg, link): dict(name, sig, fwd, block lines, indent, children)}"""
    procs = {}
    files = {}
    for s in range(2, 13):
        L = open(os.path.join(SRC, 'seg%02d.inc' % s)).read().split('\n')
        files[s] = L
        fwd = {}
        for k, l in enumerate(L):
            if re.match(r'(procedure|function)\s', l) and 'forward;' in ''.join(L[k:k + 3]):
                e, txt = heading_span(L, k)
                h = split_heading(re.sub(r'\{[^}]*\}', '', txt).replace('forward;', ''))
                if h: fwd[h[1]] = (h, txt)
        marks = []
        for k, l in enumerate(L):
            m = re.match(r'(\s*)\{ \$([0-9A-F]{4}) JT\[([^\]]*)\]', l)
            if m: marks.append((k, len(m.group(1)), int(m.group(2), 16)))
        for i, (k, ind, link) in enumerate(marks):
            # heading line
            hk = next(j for j in range(k + 1, len(L)) if re.match(r'\s*(procedure|function)\s+\w+', L[j]))
            he, htxt = heading_span(L, hk)
            h = split_heading(re.sub(r'\{[^}]*\}', '', htxt))
            name = h[1]
            # block end: last line 'end;' at this indentation before the next mark at <= indentation
            nxt = next((kk for kk, ii, _ in marks[i + 1:] if ii <= ind), len(L))
            pad = ' ' * ind
            e = max(j for j in range(k, nxt) if L[j].rstrip() == pad + 'end;') + 1
            sig = fwd[name][0] if name in fwd else h
            procs[(s, link)] = dict(seg=s, link=link, name=name, sig=sig, fwd=name in fwd, mark=k, hstart=hk, hend=he,
                                    end=e, indent=ind, lines=L)
    # nesting: marks inside another block
    for key, p in procs.items():
        p['children'] = [q for q in procs.values() if q['seg'] == p['seg'] and p['mark'] < q['mark'] < p['end'] and q['indent'] > p['indent']]
    return procs


# ---------------------------------------------------------------- analysis
def analyse(fnames):
    procs = {}
    calls_all = []
    a5acc = defaultdict(Counter)
    for s in SEGS:
        c = code[s][4:]
        ents = jt_offsets(c0, s)
        starts = proc_starts(code[s], ents)
        if s == 1: starts = [st for st in starts if st >= MAIN_START]
        dis = disasm(s)
        L = []
        for k, st in enumerate(starts):
            end = starts[k + 1] if k + 1 < len(starts) else len(c)
            if s == 1: end = MAIN_END
            link = st + 4 if c[st:st + 4] == b'\0\0\0\0' else st
            frame = -struct.unpack('>h', c[link + 2:link + 4])[0]
            P, unlk = ret_bytes(c, link, end)
            movem = c[link + 4:link + 6] == b'\x48\xe7'
            L.append(dict(seg=s, start=st, link=link, end=end, frame=frame, P=P, movem=movem,
                          jt=JT_AT.get((s, link)), acc=defaultdict(set), writes=defaultdict(set),
                          calls=[], refs=[], gname=fnames.get(s * 0x10000 + link + 4)))
        procs[s] = L
        pi = 0
        prev = None
        for off, words, txt in dis:
            while pi + 1 < len(L) and off >= L[pi + 1]['start']: pi += 1
            if not L or off < L[pi]['start'] or off >= L[pi]['end']: prev = (off, words, txt); continue
            p = L[pi]
            op = txt.split()[0] if txt else ''
            sz = op[-1] if op and op[-1] in 'bwl' else ''
            for m in re.finditer(r'%fp@\((\d+)\)', txt):
                n = int(m.group(1))
                if n >= 8:
                    kind = 'a' if op.startswith(('moveal', 'lea', 'pea')) else sz
                    p['acc'][n].add(kind)
                    if txt.rstrip().endswith('%%fp@(%d)' % n) and op.startswith(('move', 'clr', 'st', 'sf', 'sne', 'seq')):
                        p['writes'][n].add(sz or 'b')
            for m in re.finditer(r'%a5@\((-?\d+)\)', txt):
                n = int(m.group(1))
                if n < 0:
                    kind = 'a' if op.startswith(('lea', 'pea')) else ('p' if op.startswith('moveal') else sz)
                    a5acc[n][kind] += 1
                elif op in ('jsr', 'pea') and (n - 34) % 8 == 0 and 0 <= (n - 34) // 8 < NJT:
                    j = (n - 34) // 8
                    (p['calls'] if op == 'jsr' else p['refs']).append(j)
                    if op == 'jsr' and prev and prev[2].startswith('movel %fp,%sp@-'):
                        calls_all.append((j, s, pi, 'nest'))
                    elif op == 'jsr' and prev and re.match(r'movel %fp@\(8\),%sp@-', prev[2]):
                        calls_all.append((j, s, pi, 'sib'))
            prev = (off, words, txt)
    byjt = {p['jt']: p for s in SEGS for p in procs[s] if p['jt'] is not None}
    parent = {}
    for j, s, pi, how in calls_all:
        if how == 'nest' and j in byjt: parent[j] = (s, pi)
    changed = True
    while changed:
        changed = False
        for j, s, pi, how in calls_all:
            if how == 'sib' and j in byjt and j not in parent:
                cj = procs[s][pi]['jt']
                if cj in parent: parent[j] = parent[cj]; changed = True
    for j, (s, pi) in parent.items():
        byjt[j]['parent'] = (s, pi)
    for s in SEGS:
        for p in procs[s]:
            P = p['P'] or 0
            base = 12 if 'parent' in p else 8
            slots, o = [], base
            res = None
            top = 8 + P
            wr = p['writes'].get(top)
            if wr: res = 'l' if 'l' in wr else ('w' if 'w' in wr else 'b')
            while o < top:
                kinds = p['acc'].get(o, set())
                if 'l' in kinds or ('a' in kinds and o + 4 <= top and not ('w' in kinds or 'b' in kinds)):
                    slots.append((o, 4, 'Ptr' if 'a' in kinds else 'longint')); o += 4
                elif 'b' in kinds and 'w' not in kinds:
                    slots.append((o, 2, 'SignedByte')); o += 2
                else:
                    slots.append((o, 2, 'integer')); o += 2
            p['gparams'] = [(False, 'p%d' % (i + 1), t) for i, (o, sz, t) in enumerate(reversed(slots))]
            p['gresult'] = {'l': 'longint', 'w': 'integer', 'b': 'SignedByte'}.get(res)
            p['resbytes'] = {'l': 4, 'w': 2, 'b': 2}.get(res, 0)
    return procs, byjt, a5acc


# ---------------------------------------------------------------- types / globals
BASE_SIZE = {'SignedByte': 1, 'boolean': 1, 'SmallInt': 1, 'char': 2, 'integer': 2, 'longint': 4, 'Ptr': 4,
             'Handle': 4, 'WindowPtr': 4, 'GrafPtr': 4, 'Point': 4, 'Rect': 8, 'Str255': 256, 'BitMap': 14,
             'ParamBlockRec': 80, 'VBLTask': 14, 'SpriteSet': 364, 'PlayerRec': 38, 'MonsterRec': 14,
             'ShotRec': 12, 'DirProbe': 4, 'OSType': 4, 'PixMapHandle': 4, 'CGrafPtr': 4, 'GDHandle': 4,
             'CTabHandle': 4, 'GrafPort': 108, 'CGrafPort': 108, 'PicHandle': 4, 'DialogPtr': 4, 'MenuHandle': 4, 'EventRecord': 16}


def tsize(t, packed=False):
    t = t.strip()
    m = re.match(r'(packed\s+)?array\s*\[(.*?)\]\s*of\s+(.*)$', t)
    if m:
        el = tsize(m.group(3), bool(m.group(1)))
        n = 1
        for rng in m.group(2).split(','):
            a, b = rng.split('..'); n *= int(b) - int(a) + 1
        tot = el * n
        return tot + (tot & 1)
    m = re.match(r'(-?\d+)\.\.(-?\d+)$', t)
    if m:
        a, b = int(m.group(1)), int(m.group(2))
        if -128 <= a and b <= 127: return 1
        return 1 if packed and 0 <= a and b <= 255 else 2
    return BASE_SIZE[t]


def bw_globals():
    """[(name, type, offset, size, comment)] from src/Gauntlet.pas (offsets computed like Turbo)."""
    txt = open(os.path.join(SRC, 'Gauntlet.pas')).read()
    sec = txt[txt.index('\nvar\n') + 5:txt.index('{$I seg02.inc}')]
    cur = QD_GLOBALS
    out = []
    for l in sec.split('\n'):
        m = re.match(r'\s*(\w+)\s*:\s*([^;]+);\s*(\{.*\})?', l)
        if not m: continue
        name, typ = m.group(1), m.group(2).strip()
        size = tsize(typ)
        cur -= size
        if size > 1 and cur & 1: cur -= 1
        out.append((name, typ, cur, size, (m.group(3) or '')))
    return out, txt


# ---------------------------------------------------------------- main
def main():
    force = '--force' in sys.argv
    pm = json.load(open(os.path.join(ROOT, 'research', 'recreation', 'colormap', 'procmap.json')))
    a5m = json.load(open(os.path.join(ROOT, 'research', 'recreation', 'colormap', 'a5map.json')))
    bwskel = json.load(open(os.path.join(ROOT, 'research', 'recreation', 'bw', 'procs.json')))
    bwsrc = parse_bw_source()
    bwP = {}
    for s, L in bwskel.items():
        for p in L: bwP[(int(s), p['link'])] = p
    bwjt = {p['jt']: (int(s), p['link']) for s, L in bwskel.items() for p in L if p['jt'] is not None}
    # Ghidra Color names
    gh = {}
    for l in open(os.path.join(ROOT, 'research', 'recreation', 'colormap', 'color_funcs.tsv')):
        p = l.split('\t')
        if not p[1].startswith(('FUN_', 'seg')): gh[int(p[0], 16)] = p[1]
    procs, byjt, a5acc = analyse({})
    allp = [p for s in SEGS for p in procs[s]]
    pmap = {(r['seg'], r['start']): r for r in pm['color']}
    # identity: Color JT -> B&W JT, greedy by call-site evidence weight
    ev = []
    for b, cs in a5m['jt'].items():
        for c, w in cs.items():
            if int(b) >= 38 and int(c) >= NCODE1: ev.append((w, int(c), int(b)))
    ev.sort(reverse=True)
    ident, taken = {}, set()
    for w, c, b in ev:
        if c in ident or b in taken: continue
        if w < 2:
            r = next((r for r in pm['color'] if r['jt'] == c), None)
            if not r or not (r['cls'] == 'new' or r.get('bw_jt') == b): continue
            if r['cls'] == 'new' and any(q['cls'] == 'similar' and q['ratio'] >= 0.8 and q.get('bw_jt') == b for q in pm['color']): continue
        ident[c] = b; taken.add(b)
    for p in allp:
        r = pmap.get((p['seg'], p['start']))
        p['map'] = r
        p['code_src'] = None
        if r and r['cls'] == 'loose':
            bl = r['bw_start'] + 4 if BW_ZERO(r['bw_seg'], r['bw_start']) else r['bw_start']
            p['code_src'] = (r['bw_seg'], bl)
        p['ident'] = None
        if p['jt'] is not None and p['jt'] in ident: p['ident'] = bwjt.get(ident[p['jt']])
        elif r and 'bw_seg' in r and (p['jt'] is None or p['jt'] >= NCODE1):
            bj = r.get('bw_jt')
            cand = (r['bw_seg'], r['bw_start'] + 4 if BW_ZERO(r['bw_seg'], r['bw_start']) else r['bw_start'])
            if bj is None or bj not in taken:
                p['ident'] = cand
                if bj is not None: taken.add(bj)
    for p in allp:
        r = p['map']
        p['cpart'] = None
        if r and 'bw_seg' in r:
            p['cpart'] = (r['bw_seg'], r['bw_start'] + 4 if BW_ZERO(r['bw_seg'], r['bw_start']) else r['bw_start'])
    # names
    used = set()
    for s in SEGS:
        for p in procs[s]:
            if s == 1: p['name'] = 'main'; continue
            n = None
            if p['ident'] and p['ident'] in bwsrc: n = bwsrc[p['ident']]['name']
            if not n or n.upper() in used:
                n2 = gh.get(s * 0x10000 + p['link'] + 4)
                if n2 and n2.upper() not in used: n = n2
            if not n or n.upper() in used:
                if p['code_src'] and p['code_src'] in bwsrc and bwsrc[p['code_src']]['name'].upper() not in used and not n:
                    n = bwsrc[p['code_src']]['name']
                else:
                    n = 'C%02d_%04X' % (s, p['link'])
            n = re.sub(r'[^A-Za-z0-9_]', '_', n)
            base_n, i = n, 2
            while n.upper() in used: n = '%s_%d' % (base_n, i); i += 1
            used.add(n.upper()); p['name'] = n
    # signatures
    for p in allp:
        p['sig_src'] = None
        for key in (p['code_src'], p['cpart'], p['ident']):
            if not key or key not in bwsrc or key not in bwP: continue
            q = bwP[key]
            kind, nm, params, res = bwsrc[key]['sig']
            rb = {'longint': 4, 'Ptr': 4, 'Handle': 4}.get(res, 2) if res else 0
            if (q['P'] or 0) == (p['P'] or 0) and (('parent' in q) == ('parent' in p)) and (bool(res) == bool(p['gresult']) or key == p['code_src']):
                p['params'], p['result'] = params, res; p['sig_src'] = key; break
        if not p['sig_src']:
            p['params'], p['result'] = p['gparams'], p['gresult']
    write_sources(procs, byjt, a5acc, bwsrc, force)


_bwcode = {s: open(os.path.join(BWREF, 'CODE_%d.bin' % s), 'rb').read()[4:] for s in range(1, 13)}


def BW_ZERO(seg, start):
    return _bwcode[seg][start:start + 4] == b'\0\0\0\0'


def pdecl(p, with_params=True):
    kw = 'function' if p['result'] else 'procedure'
    ps = ''
    if with_params and p['params']:
        grp = []
        for isvar, n, t in p['params']:
            pre = 'var ' if isvar else ''
            if grp and grp[-1][0] == pre and grp[-1][2] == t: grp[-1][1].append(n)
            else: grp.append([pre, [n], t])
        ps = '(' + '; '.join('%s%s: %s' % (pre, ', '.join(ns), t) for pre, ns, t in grp) + ')'
    return '%s %s%s%s;' % (kw, p['name'], ps, (': ' + p['result']) if p['result'] and with_params else '')


def wrapc(pad, text, width=100):
    words, lines, cur = text.split(' '), [], ''
    for w in words:
        if cur and len(pad) + len(cur) + len(w) + 5 > width: lines.append(cur); cur = w
        else: cur = (cur + ' ' + w) if cur else w
    lines.append(cur)
    return [pad + '{ ' + lines[0]] [:0] + [pad + ('{ ' if i == 0 else '  ') + l + (' }' if i == len(lines) - 1 else '') for i, l in enumerate(lines)]


def wraph(pad, text, width=100):
    """break a heading after '; ' between parameter groups"""
    if len(pad) + len(text) <= width: return [pad + text]
    parts, lines, cur = text.split('; '), [], ''
    for i, ptxt in enumerate(parts):
        piece = ptxt + ('; ' if i < len(parts) - 1 else '')
        if cur and len(pad) + len(cur) + len(piece) > width: lines.append(cur.rstrip()); cur = '    ' + piece
        else: cur += piece
    lines.append(cur.rstrip())
    return [pad + l for l in lines]


def tvar(t):
    return 'v' + re.sub(r'\W', '', t)


def call_stmt(p, need):
    args = []
    for isvar, n, t in p['params']:
        need.add(t); args.append(tvar(t))
    c = p['name'] + ('(' + ', '.join(args) + ')' if args else '')
    if p['result']:
        need.add(p['result']); return tvar(p['result']) + ' := ' + c
    return c


STUBVARS = [('sI', 'integer'), ('sL', 'longint'), ('sP', 'Ptr'), ('sH', 'Handle'), ('sS', 'Str255'),
            ('sB', 'boolean'), ('sPt', 'Point'), ('sReply', 'SFReply'), ('sTypes', 'SFTypeList'), ('sOT', 'OSType')]


SUBST = [(r'\bgOffBits\.bounds\b', 'gOffPort.portRect'), (r'\bgOffBits\b', 'gOffPort.portBits')]
ALLGLUE = set(GLUE.values()) | {'ResrvMem', 'SetSoundVol', 'GetSoundVol'}
BW_ONLY_GLOBALS = set()      # filled by globals_section(): B&W globals not declared in the Color build
INLINES = set()              # B&W top-level INLINE procedures (not carried over)


def strip_comments(t):
    return re.sub(r'\(\*.*?\*\)', ' ', re.sub(r'\{[^}]*\}', ' ', t, flags=re.S), flags=re.S)


def candidate(k, L, family, bwsrc, names_all, bwnames, byjt):
    fam = family(k)
    res = None
    for how in ('code_src', 'cpart', 'ident'):
        if how == 'code_src' and not all(L[x]['code_src'] for x in fam): continue
        if how == 'ident' and len(fam) > 1: continue
        r = candidate1(k, L, family, bwsrc, names_all, bwnames, byjt, how)
        if r[0]: return r
        res = res or r
    return res or (None, 'no B&W counterpart', None, None)


def candidate1(k, L, family, bwsrc, names_all, bwnames, byjt, how):
    """(mode, why, key, lines) for the top-level Color procedure k: mode 'reused' (loose family, verbatim),
    'adapted' (B&W counterpart with calls of procedures missing in the Color build removed and
    globals renamed; only when the set of procedures and glue it calls equals the Color one), or None."""
    fam = family(k)
    p = L[k]
    loose = how == 'code_src'
    key = p[how]
    if key is None or key not in bwsrc or bwsrc[key]['indent'] != 0: return (None, 'no B&W counterpart', None, None)
    b = bwsrc[key]
    bfam = [b] + sorted(b['children'], key=lambda q: q['mark'])
    cs = [L[x][how] for x in fam]
    if [(q['seg'], q['link']) for q in bfam] != cs: return (None, 'nested procedures differ', key, None)
    for x, q in zip(fam, bfam):
        if L[x]['sig_src'] != (q['seg'], q['link']) and not (L[x]['params'] == q['sig'][2] and L[x]['result'] == q['sig'][3]): return (None, 'signature of %s differs' % L[x]['name'], key, None)
    lines = list(b['lines'][b['mark']:b['end']])
    own = {q['name'] for q in bfam}
    famnames = {L[x]['name'] for x in fam}
    want = set()
    for x in fam:
        for j in L[x]['calls'] + L[x]['refs']:
            if j >= NCODE1 and j in byjt: want.add(byjt[j]['name'])
            elif j in GLUE: want.add(GLUE[j])
    want -= famnames
    removed, inserted = [], []
    body0 = b['hend'] - b['mark']
    for i, l in enumerate(lines):
        for a, r in SUBST: l = re.sub(a, r, l)
        m = re.match(r'(\s*)(\w+)\s*(\(.*\))?\s*;\s*(\{.*\})?\s*$', l)
        if i >= body0 and m and (m.group(2) in bwnames or m.group(2) in ALLGLUE) and m.group(2) not in own and m.group(2) not in want:
            removed.append(m.group(2))
            prev = next((x for x in reversed(lines[:i]) if x is not None and x.strip()), '')
            prev = strip_comments(prev).rstrip()
            lines[i] = m.group(1) + ';' if re.search(r'\b(then|else|do)$', prev) else None
            continue
        lines[i] = l
    txt = strip_comments('\n'.join(l for l in lines if l is not None))
    words = set(re.findall(r'\b[A-Za-z_]\w*\b', txt))
    for w in words:
        if w in bwnames and w not in own and w not in names_all: return (None, 'calls %s (not in the Color build)' % w, key, None)
        if w in BW_ONLY_GLOBALS: return (None, 'uses B&W global %s' % w, key, None)
        if w in INLINES: return (None, 'uses B&W inline %s' % w, key, None)
    have = {w for w in words if (w in names_all or w in ALLGLUE) and w not in own and w not in famnames}
    # calls the Color code makes and the B&W source does not: insert parameterless ones before the
    # call that follows them in the Color code (top-level procedure only)
    byname = {q['name']: q for q in byjt.values()}
    seq = []
    for j in p['calls']:
        if j >= NCODE1 and j in byjt: seq.append(byjt[j]['name'])
        elif j in GLUE: seq.append(GLUE[j])
    for nm in sorted(want - have):
        q = byname.get(nm)
        if not q or q['params'] or q['result'] or nm not in seq: break
        i = seq.index(nm)
        nxt = next((x for x in seq[i + 1:] if x != nm), None)
        pos = None
        if nxt:
            pos = next((li for li in range(body0, len(lines)) if lines[li] is not None and
                        re.search(r'\b%s\b' % nxt, strip_comments(lines[li]))), None)
        if pos is None:
            pos = max(li for li in range(len(lines)) if lines[li] is not None and lines[li].rstrip() == 'end;')
            ind = '  '
        else:
            ind = re.match(r'(\s*)', lines[pos]).group(1)
            prev = next((x for x in reversed(lines[:pos]) if x is not None and x.strip()), '')
            prev = strip_comments(prev).rstrip()
            if re.match(r'\s*(\d+(\.\.\d+)?|otherwise)\s*:', lines[pos]) or not re.search(r'(;|\bbegin|\brepeat)$', prev):
                break
        lines.insert(pos, ind + nm + ';   { ADDED in the Color build }')
        if pos < body0: body0 += 1
        inserted.append(nm); have.add(nm)
    if have != want: return (None, 'calls differ: B&W only %s, Color only %s' % (sorted(have - want), sorted(want - have)), key, None)
    bwsig = {v['name']: v['sig'] for v in bwsrc.values()}
    for nm in have:
        q = byname.get(nm)
        if q and nm in bwsig and nm not in inserted and (q['params'], q['result']) != (bwsig[nm][2], bwsig[nm][3]) and (
                len(q['params']) != len(bwsig[nm][2]) or bool(q['result']) != bool(bwsig[nm][3]) or any(a[0] for a in bwsig[nm][2])):
            return (None, 'calls %s, whose Color signature differs' % nm, key, None)
    if loose and not removed and not inserted and all(L[x]['code_src'] for x in fam):
        return ('reused', '', key, lines)
    why = '; '.join(x for x in (('removed calls of ' + ', '.join(sorted(set(removed)))) if removed else '',
                                 ('added calls of ' + ', '.join(inserted)) if inserted else '') if x) or 'similar code'
    if inserted and any(x is not None and 'ADDED' in x for x in lines):
        pass
    return ('adapted', why, key, lines)


def write_sources(procs, byjt, a5acc, bwsrc, force):
    files_full, files_stub = {}, {}
    report = []
    gl = globals_section(a5acc)
    for s in range(2, 13):
        for m in re.finditer(r'^(?:procedure|function)\s+(\w+)[^;]*;\s*\n?\s*inline\b', open(os.path.join(SRC, 'seg%02d.inc' % s)).read(), re.M):
            INLINES.add(m.group(1))
    first_rt = {}
    for s in range(2, NSEG + 1):
        for p in procs[s]:
            for j in p['calls']:
                if j < NCODE1 and j not in first_rt: first_rt[j] = (s, p['link'])
    layout = {}
    for s in range(2, NSEG + 1):
        L = procs[s]
        children = defaultdict(list)
        for k, p in enumerate(L):
            if 'parent' in p: children[p['parent'][1]].append(k)
        tops = [k for k, p in enumerate(L) if 'parent' not in p]
        H = []
        def pre(k):
            H.append(k)
            for ch in children[k]: pre(ch)
        for k in tops: pre(k)
        layout[s] = (children, tops, H)
    hpos, bpos = {}, {}
    for s in range(2, NSEG + 1):
        children, tops, H = layout[s]
        for i, k in enumerate(H): hpos[(s, k)] = (s, 1, i)
        def last(k):
            return last(children[k][-1]) if children[k] else k
        for k in H: bpos[(s, k)] = (s, 1, H.index(last(k)) + 0.5)
    need_fwd = defaultdict(set)
    key = {(p['seg'], k): p for s in range(2, NSEG + 1) for k, p in enumerate(procs[s])}
    loc = {p['jt']: (p['seg'], k) for s in range(2, NSEG + 1) for k, p in enumerate(procs[s]) if p['jt'] is not None}
    for (s, k), p in key.items():
        for j in p['calls'] + p['refs']:
            if j in loc and hpos[loc[j]] > bpos[(s, k)]:
                need_fwd[loc[j][0]].add(loc[j][1])
                if loc[j][0] != s: report.append('CODE %d %s calls CODE %d %s before its segment: needs an early forward' % (s, p['name'], loc[j][0], key[loc[j]]['name']))
    names_all = {p['name'] for s in SEGS for p in procs[s]}
    bwnames = {v['name'] for v in bwsrc.values()}
    stats = Counter()
    for s in range(2, NSEG + 1):
        L = procs[s]
        children, tops, H = layout[s]
        E = sorted((k for k, p in enumerate(L) if p['jt'] is not None), key=lambda k: L[k]['jt'])
        Hr = [k for k in H if L[k]['jt'] is not None]
        F = None
        for n in range(len(E) + 1):
            f = E[:n]
            if need_fwd[s] <= set(f) and all('parent' not in L[k] for k in f) and E[n:] == [k for k in Hr if k not in f]:
                F = f; break
        if F is None:
            F = [k for k in E if 'parent' not in L[k]]
            report.append('CODE %d: JT order not reproducible with forwards' % s)
        fwd = set(F)

        # which top-level families can be copied from the B&W source
        def family(k):
            r = [k]
            for ch in children[k]: r += family(ch)
            return r
        copy_ok = {}
        for k in tops:
            copy_ok[k] = candidate(k, L, family, bwsrc, names_all, bwnames, byjt)
        for stub_only in (False, True):
            out = ['{ seg%02d.inc: Gauntlet (Color) CODE %d (%d bytes). Generated by tools/colorskel.py. }' % (s, s, len(code[s]) - 4),
                   '{ Offsets: segment offset after the 4-byte CODE header (of the LINK; a zero slot precedes it unless',
                   '  the procedure saves registers). JT[n] = Color jump-table index. Bodies are in original order.',
                   '  REUSED = B&W source copied verbatim (loose match); STUB = still to do (see docs/COLOR_MAP.md). }',
                   '{$S Seg%02d}' % s, '{$D-}']
            if F:
                out.append('')
                out.append('{ forward declarations: they fix the jump-table order of this segment (do not reorder) }')
                for k in F: out.extend(wraph('', pdecl(L[k])[:-1] + '; forward;   { JT[%d] }' % L[k]['jt']))

            def info(p):
                r = p['map']
                bw = ''
                if r and 'bw_seg' in r:
                    bw = '; B&W CODE %d $%04X JT[%s] %s %s' % (r['bw_seg'], r['bw_start'], r['bw_jt'] if r['bw_jt'] is not None else '-',
                                                          r['bw_name'], r['cls'] + ('' if r['cls'] == 'loose' else ' %.2f' % r['ratio']))
                elif r: bw = '; new'
                return '$%04X JT[%s] %d bytes, frame %d%s%s' % (
                    p['link'], p['jt'] if p['jt'] is not None else '--] [DEAD: never called, no JT entry',
                    p['end'] - p['start'], p['frame'], ', saves regs' if p['movem'] else '', bw)

            def emit_copy(k):
                p = L[k]
                mode, why, key, lines = copy_ok[k]
                b = bwsrc[key]
                res = []
                fam = family(k)
                bfam = [b] + sorted(b['children'], key=lambda q: q['mark'])
                bymark = {q['mark'] - b['mark']: L[x] for q, x in zip(bfam, fam)}
                i = 0
                while i < len(lines):
                    l = lines[i]
                    if i in bymark:
                        cp = bymark[i]
                        ind = re.match(r'(\s*)', l).group(1)
                        res.extend(wrapc(ind, info(cp)))
                        if mode == 'reused': res.append(ind + '{ REUSED: B&W source, verbatim }')
                        else: res.extend(wrapc(ind, 'ADAPTED: B&W source (%s): check it against the original' % why))
                        i += 1; continue
                    if i == b['hstart'] - b['mark']:
                        # heading of the top-level procedure: Color name, params unless forward
                        res.extend(wraph('', pdecl(p, with_params=k not in fwd)))
                        i = b['hend'] - b['mark']; continue
                    if l is not None: res.append(l)
                    i += 1
                out.append('')
                out.extend(res)

            def emit(k, ind):
                p = L[k]
                pad = '  ' * ind
                if ind == 0 and not stub_only and copy_ok[k][0]:
                    stats[copy_ok[k][0]] += len(family(k)); emit_copy(k); return
                if ind == 0 and not stub_only:
                    stats['stub'] += len(family(k))
                    if p['cpart']:
                        report.append('CODE %d %s: stub (%s)' % (s, p['name'], copy_ok[k][1]))
                out.append('')
                out.extend(wrapc(pad, info(p)))
                out.extend(wraph(pad, pdecl(p, with_params=False) if k in fwd else pdecl(p)))
                body, need = [], set()
                seen = set()
                for j in p['calls']:
                    if j in seen: continue
                    seen.add(j)
                    if j >= NCODE1 and j in byjt: body.append(call_stmt(byjt[j], need))
                    elif j in GLUE: body.append(GLUE_CALL[GLUE[j]])
                    elif j in RUNTIME and first_rt.get(j) == (s, p['link']) and RUNTIME[j][1]:
                        body.append(RUNTIME[j][1] + ';   { references runtime JT[%d] %s }' % (j, RUNTIME[j][0]))
                for j in sorted(set(p['refs']), key=p['refs'].index):
                    if j in byjt: body.append('UnloadSeg(@%s)' % byjt[j]['name'])
                txt = ' '.join(body)
                vs = [(n, t) for n, t in STUBVARS if re.search(r'\b%s\b' % n, txt)]
                vs += [(tvar(t), t) for t in sorted(need)]
                if vs:
                    out.append(pad + 'var')
                    for v in vs: out.append(pad + '  %s: %s;' % v)
                for ch in children[k]: emit(ch, ind + 1)
                out.append(pad + 'begin')
                if body: out.append(pad + '  { STUB: the calls of the original, in order }')
                for b in body: out.append(pad + '  ' + (b if b.rstrip().endswith('}') else b + ';'))
                out.append(pad + 'end;')
            for k in tops: emit(k, 0)
            (files_stub if stub_only else files_full)['seg%02d.inc' % s] = '\n'.join(out) + '\n'
    files_full['Gauntlet.pas'] = main_program(procs, byjt, gl)
    files_stub['Gauntlet.pas'] = files_full['Gauntlet.pas']
    stubs = os.path.join(SKEL, 'stubs')
    os.makedirs(stubs, exist_ok=True)
    for fn, txt in files_stub.items():
        open(os.path.join(stubs, fn), 'w').write(txt)
    os.makedirs(OUT, exist_ok=True)
    for fn, txt in files_full.items():
        path = os.path.join(OUT, fn)
        if os.path.exists(path) and not force:
            print('exists, not overwritten:', path); continue
        open(path, 'w').write(txt)
        print('wrote', path)
    dump = {s: [{k: v for k, v in p.items() if k in ('seg', 'start', 'link', 'end', 'frame', 'P', 'movem', 'jt', 'name', 'calls', 'refs', 'ident', 'code_src', 'sig_src')} for p in procs[s]] for s in SEGS}
    json.dump(dump, open(os.path.join(SKEL, 'procs.json'), 'w'), indent=1, default=str)
    print('procedures reused verbatim from B&W source: %d, adapted: %d, stubs: %d' % (stats['reused'], stats['adapted'], stats['stub']))
    for r in report: print('NOTE:', r)


# ---------------------------------------------------------------- globals
COMMON_TYPES = '''type
  SpriteSet = array[0..12, 0..6] of longint;  { [direction mask, animation frame] -> address; 364 bytes }
  { 38 bytes; field offsets from ANALYSIS.md and m10a (CODE 10 JT[166] matched) }
  PlayerRec = record
    pClass: SignedByte;                 { +0 }
    pF1, pF2: SignedByte;               { +1, +2 }
    pState: SignedByte;                 { +3 }
    pPowers: array[1..6] of SignedByte; { +4..+9 power-up owned flags }
    pShield, pMagic, pShotSpeed, pShotPower, pMelee, pCapacity, pKeys, pPotions: integer; { +10..+24 }
    case integer of
      0: (y, x: integer; pHealth: longint; pScore: longint);
      1: (pPos: Point);
  end;
  { 14 bytes; ANALYSIS.md section 6 }
  MonsterRec = record
    mType: SignedByte;                  { +0 }
    mState: SignedByte;                 { +1 }
    mStrength: integer;                 { +2 }
    case integer of
      0: (mY, mX: integer;              { +4, +6 position }
          mDir: SignedByte;             { +8 }
          mTimer: SignedByte;           { +9 }
          mStamp: longint);             { +10 frame counter at spawn }
      1: (mPos: Point);                 { +4 v = mY, h = mX }
  end;
  ShotRec = record                      { 12 bytes; fields from CODE 8 / CODE 11 }
    case integer of
      0: (sF: array[0..11] of SignedByte);
      1: (sKind: SignedByte;            { +0, 0 = free }
          sTarget: Point;               { +2 start/target position (LaunchProjectile) }
          sPos: Point;                  { +6 }
          sDir: SignedByte;             { +10 }
          sStep: SignedByte);           { +11 }
  end;
  { one cell probed in front of a 2x2 actor (CODE 2 fills the table with StuffHex) }
  DirProbe = record dy, dx: integer; end;
  SmallInt = -128..127;
  { from the B&W segment files (used by reused procedures) }
  LongPtr = ^longint;
  ByteBuf = packed array[0..32767] of 0..255;
  ByteBufPtr = ^ByteBuf;
'''


def globals_section(a5acc):
    bwg, _ = bw_globals()
    a5m = json.load(open(os.path.join(ROOT, 'research', 'recreation', 'colormap', 'a5map.json')))
    ev = {int(b): {int(c): w for c, w in cs.items()} for b, cs in a5m['glob'].items()}
    placed = []      # (color_off, size, name, type, comment)
    report = []
    used_txt = '\n'.join(open(os.path.join(SRC, 'seg%02d.inc' % k)).read() for k in range(2, 13))
    used_txt += open(os.path.join(SRC, 'Gauntlet.pas')).read().split('{$S Main}')[1]
    for name, typ, off, size, com in bwg:
        if name.startswith('x'): continue
        if name == 'gOffBits':
            report.append('B&W global gOffBits is portBits of the Color GrafPort gOffPort (A5-24304)'); continue
        if not re.search(r'\b%s\b' % name, used_txt):
            report.append('B&W global %s (A5%d) is not used by the B&W source: dropped' % (name, off)); continue
        # evidence: B&W offsets inside the variable (or its virtual origin just below it)
        shifts = Counter()
        for b, cs in ev.items():
            if off - 64 <= b < off + size:
                if b < off and not typ.startswith('array'): continue
                for c, w in cs.items(): shifts[c - b] += w
        if not shifts:
            report.append('B&W global %s (A5%d) not referenced by any matched Color procedure: dropped' % (name, off))
            continue
        sh, w = shifts.most_common(1)[0]
        tot = sum(shifts.values())
        if w < 2 and len(shifts) > 1 and placed and (placed[-1][0] - placed[-1][4].count('') * 0 - 0) is not None:
            prev_sh = int(re.search(r'A5(-?\d+) \(B&W A5(-?\d+)', placed[-1][4]).group(1)) - int(re.search(r'B&W A5(-?\d+)', placed[-1][4]).group(1))
            if prev_sh in shifts:
                placed.append([off + prev_sh, size, name, typ, '{ A5%d (B&W A5%d) }' % (off + prev_sh, off)])
                continue
        if w < 2 and len(shifts) > 1:
            report.append('B&W global %s (A5%d): weak evidence %s, dropped' % (name, off, dict(shifts)))
            continue
        if w * 2 < tot:
            report.append('B&W global %s (A5%d): conflicting shifts %s, using %d' % (name, off, dict(shifts), sh))
        placed.append([off + sh, size, name, typ, '{ A5%d (B&W A5%d) }' % (off + sh, off)])
    for o, nm in ((-24196, 'gPort5E84'), (-24304, 'gOffPort'), (-24412, 'gPort5F5C'), (-24520, 'gPort5FC8'), (-24628, 'gPort6034')):
        placed.append([o, 108, nm, 'GrafPort' if nm == 'gOffPort' else 'CGrafPort',
                       '{ A5%d: Color only, opened with OpenCPort%s }' % (o, ' (declared GrafPort: reused code uses portBits)' if nm == 'gOffPort' else '')])
    placed.sort(key=lambda t: -t[0])
    # overlaps: drop the one with less evidence (the later one)
    ok = []
    for it in placed:
        if ok and it[0] + it[1] > ok[-1][0]:
            report.append('overlap: %s at A5%d (%d bytes) with %s at A5%d: %s dropped' % (it[2], it[0], it[1], ok[-1][2], ok[-1][0], it[2]))
            continue
        ok.append(it)
    covered = set()
    for o, sz, n, t, c in ok: covered.update(range(o - 64 if t.startswith('array') else o, o + sz))
    refs = sorted((o for o in a5acc if o <= -207 and o not in covered), reverse=True)
    items = {o: it for it in ok for o in [it[0]]}
    lines = ['var']
    cur = QD_GLOBALS
    def pad(lo, hi):
        if hi - lo <= 0: return
        if hi - lo == 1: lines.append('  x%04X: SignedByte;' % -lo); return
        if lo & 1:
            pad(lo + 1, hi); lines.append('  x%04X: SignedByte;' % -lo); return
        if hi & 1:
            lines.append('  x%04X: SignedByte;' % -(hi - 1)); hi -= 1
        if hi - lo == 1: lines.append('  x%04X: SignedByte;' % -lo); return
        lines.append('  x%04X: array[0..%d] of SignedByte;' % (-lo, hi - lo - 1))
    order = sorted(set(refs) | set(items), reverse=True)
    for o in order:
        if o in items:
            _, size, nm, ty, note = items[o]
            if o + size > cur:
                report.append('cannot place %s at A5%d' % (nm, o)); continue
            pad(o + size, cur)
            lines.append('  %s: %s;  %s' % (nm, ty, note))
            cur = o
            continue
        if o >= cur: continue
        hi = cur
        k = a5acc[o]
        main = k.most_common()[0][0]
        note = '{ A5%d: %s; Color only }' % (o, ', '.join('%s%d' % (x, n) for x, n in k.most_common()))
        nm = 'g%04X' % (-o)
        if main in ('l', 'p') and hi - o >= 4 and o % 2 == 0:
            pad(o + 4, hi); lines.append('  %s: %s;  %s' % (nm, 'Ptr' if main == 'p' else 'longint', note))
        elif main == 'w' and hi - o >= 2 and o % 2 == 0:
            pad(o + 2, hi); lines.append('  %s: integer;  %s' % (nm, note))
        elif main == 'b' or o & 1:
            pad(o + 1, hi); lines.append('  %s: SignedByte;  %s' % (nm, note))
        else:
            if hi & 1 and hi - o > 1: lines.append('  x%04X: SignedByte;' % -(hi - 1)); hi -= 1
            if hi - o == 1: lines.append('  %s: SignedByte;  %s' % (nm, note))
            else: lines.append('  %s: array[0..%d] of SignedByte;  %s' % (nm, hi - o - 1, note))
        cur = o
    pad(-TOTAL, cur)
    for r in report: print('GLOBALS:', r)
    declared = set(re.findall(r'^  (\w+):', '\n'.join(lines), re.M))
    BW_ONLY_GLOBALS.update(n for n, t, o, sz, c in bwg if n not in declared)
    return COMMON_TYPES + '\n' + '\n'.join(lines)


def main_program(procs, byjt, gl):
    def n(j): return byjt[j]['name']
    return '''program Gauntlet;
{ Recreation of Gauntlet (Mindscape/Tengen 1989), Color (Mac II, 16 colours) build, for Borland
  Turbo Pascal 1.1 (Mac). Generated by tools/colorskel.py from the B&W source in src/;
  see docs/COLOR_MAP.md, docs/AGENT_GUIDE.md and docs/TURBO_RULES.md. }
{$U-}
{$R-}
{$S+}
uses MemTypes, QuickDraw, OSIntf, ToolIntf, PackIntf;

{ Globals: every variable sits at its Color A5 offset (declared from A5-206 downwards).
  B&W names are kept (comment: Color and B&W offsets); gNNNN = Color-only, referenced at A5-$NNNN
  (access kinds b/w/l, a = address taken, p = pointer load); xNNNN = never referenced (padding). }
%s

{$I seg02.inc}
{$I seg03.inc}
{$I seg04.inc}
{$I seg05.inc}
{$I seg06.inc}
{$I seg07.inc}
{$I seg08.inc}
{$I seg09.inc}
{$I seg10.inc}
{$I seg11.inc}

{$S Main}
{ main program: CODE 1 $218E (slot) / $2192 LINK A6,#-32 .. $227F }
begin
  %s;
  %s;
  %s;
  gState := 1;
  repeat
    if gState in [2, 1] then begin
      %s;
      %s;
      UnloadSeg(@%s);
      UnloadSeg(@%s);
    end;
    if gState in [0, 5, 6] then begin
      %s;
      %s;
      %s;
      UnloadSeg(@%s);
      UnloadSeg(@%s);
      UnloadSeg(@%s);
      UnloadSeg(@%s);
      UnloadSeg(@%s);
      UnloadSeg(@%s);
      UnloadSeg(@%s);
      UnloadSeg(@%s);
      %s;
    end;
  until gState = 7;
  %s;
end.
''' % (gl, n(95), n(36), n(94), n(95), n(93), n(93), n(36),
       n(186), n(45), n(185), n(185), n(164), n(169), n(145), n(129), n(67), n(59), n(61), n(46), n(37))


if __name__ == '__main__':
    main()
