#!/usr/bin/env python3
"""Generate the recreation skeleton in src/ from Gauntlet's CODE resources (one-shot; refuses to
overwrite existing files unless --force).

  .venv/bin/python tools/skelgen.py [--force] [--names research/recreation/skel_names.tsv] [--json research/recreation/bw/procs.json]

What it derives (see docs/TURBO_RULES.md for the rules used):
  * every procedure per segment (body order), its JT index (none = dead), frame size, parameter
    slots (from the epilogue and fp-relative accesses), function result size, nesting (static link
    pushes at call sites), MacsBug name;
  * per segment the minimal list of forward declarations that reproduces the JT order;
  * the global VAR section: one variable per A5 offset accessed by the code, padding in between,
    so that every global keeps its original A5 offset (total 24152 bytes below A5);
  * stub bodies that only make the calls the original makes (user procedures, toolbox glue and
    runtime routines), so that the jump table comes out identical.
"""
import json, os, re, struct, sys
from collections import defaultdict, Counter

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import tpdis
from cmpseg import proc_starts, jt_offsets

REF = os.path.join(ROOT, 'resources', 'd1_Gauntlet')
SEGS = range(1, 13)
code = {s: open(os.path.join(REF, 'CODE_%d.bin' % s), 'rb').read() for s in range(0, 13)}
c0 = code[0]
NJT = struct.unpack('>I', c0[8:12])[0] // 8
JT = [struct.unpack('>HHHH', c0[16 + 8 * i:24 + 8 * i]) for i in range(NJT)]
JT = [(seg, off) for off, _, seg, _ in JT]
JT_AT = {(s, o): i for i, (s, o) in enumerate(JT)}
QD_GLOBALS = -206

# toolbox glue and runtime referenced through CODE 1 JT entries (found with tools/tpunits.py)
GLUE = {2: 'SFPutFile', 3: 'SFGetFile', 4: 'NumToString', 5: 'ResrvMem', 6: 'NewPtr', 7: 'DisposPtr',
        8: 'GetPtrSize', 9: 'GetHandleSize', 10: 'HLock', 11: 'BlockMove', 12: 'MemError',
        13: 'VInstall', 14: 'VRemove', 15: 'PBWrite', 16: 'FSOpen', 17: 'FSClose', 18: 'FSRead',
        19: 'FSWrite', 20: 'GetVInfo', 21: 'GetVol', 22: 'SetVol', 23: 'Create', 24: 'FSDelete',
        25: 'SetFPos', 26: 'SetSoundVol', 27: 'GetSoundVol'}
GLUE_CALL = {
    'SFPutFile': 'SFPutFile(sPt, sS, sS, nil, sReply)',
    'SFGetFile': 'SFGetFile(sPt, sS, nil, -1, sTypes, nil, sReply)',
    'NumToString': 'NumToString(sL, sS)',
    'ResrvMem': 'ResrvMem(sL)',
    'NewPtr': 'sP := NewPtr(sL)',
    'DisposPtr': 'DisposPtr(sP)',
    'GetPtrSize': 'sL := GetPtrSize(sP)',
    'GetHandleSize': 'sL := GetHandleSize(sH)',
    'HLock': 'HLock(sH)',
    'BlockMove': 'BlockMove(sP, sP, sL)',
    'MemError': 'sI := MemError',
    'VInstall': 'sI := VInstall(QElemPtr(sP))',
    'VRemove': 'sI := VRemove(QElemPtr(sP))',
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
    'SetSoundVol': 'SetSoundVol(sI)',
    'GetSoundVol': 'GetSoundVol(sI)',
}
# runtime (PasSystem) entries: how a statement references them
RUNTIME = {29: ('long div', 'sL := sL div sL'), 30: ('long mod', 'sL := sL mod sL'),
           31: ('string concat (first)', "sS := concat(sS, sS)"),
           32: ('string assign', 'sS := sS'), 33: ('string concat (append)', None),
           34: ('set constructor', None), 35: ('set add element', None),
           36: ('set add range', 'sB := sI in [1..sI]'), 37: ('set in', 'sB := sI in [sI]')}
NAME_OF_RT = {29: 'RT_LongDiv', 30: 'RT_LongMod', 31: 'RT_StrConcat1', 32: 'RT_StrAssign', 33: 'RT_StrConcat',
              34: 'RT_SetInit', 35: 'RT_SetAdd', 36: 'RT_SetRange', 37: 'RT_SetIn'}


def load_names(path):
    fn, gl = {}, {}
    if os.path.exists(path):
        for l in open(path):
            p = l.rstrip('\n').split('\t')
            if p[0] == 'F': fn[int(p[1], 16)] = p[2]
            elif p[0] == 'G' and not p[2].startswith(('DAT_', 'LAB_', 'GLOBALS_START')):
                gl[int(p[1], 16) - 0x200000] = p[2]
    gl.update({-21500: 'gScrollX', -21502: 'gScrollY', -21509: 'gState'})
    return fn, gl


def disasm(s):
    """[(offset, words, text)] for segment s (offsets after the header)."""
    out = []
    for line in tpdis.dis(code[s]):
        if line.startswith(';'): continue
        out.append((int(line[:4], 16), line[6:30].split(), line[31:].strip()))
    return out


def ret_bytes(c, link, end):
    """Parameter bytes popped by the procedure, from its first epilogue."""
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


def main():
    force = '--force' in sys.argv
    fnames, gnames = load_names(os.path.join(ROOT, 'research', 'recreation', 'skel_names.tsv'))
    procs = {}
    calls_all = []
    a5acc = defaultdict(Counter)    # offset -> Counter of access kinds
    for s in SEGS:
        c = code[s][4:]
        ents = jt_offsets(c0, s)
        starts = proc_starts(code[s], ents)
        if s == 1: starts = [st for st in starts if st >= 0x218e]
        dis = disasm(s)
        L = []
        for k, st in enumerate(starts):
            end = starts[k + 1] if k + 1 < len(starts) else len(c)
            if s == 1: end = 0x2296
            link = st + 4 if c[st:st + 4] == b'\0\0\0\0' else st
            frame = -struct.unpack('>h', c[link + 2:link + 4])[0]
            P, unlk = ret_bytes(c, link, end)
            movem = c[link + 4:link + 6] == b'\x48\xe7'
            mb = None
            if unlk is not None:
                r = unlk + 2 + {0: 2, 4: 4}.get(P, 6 if P and P <= 8 else 8)
                if r + 8 <= end and c[r] & 0x80 and all(0x20 <= x < 0x7f for x in c[r + 1:r + 8]):
                    mb = (chr(c[r] & 0x7f) + c[r + 1:r + 8].decode()).rstrip()
            L.append(dict(seg=s, start=st, link=link, end=end, frame=frame, P=P, movem=movem,
                          jt=JT_AT.get((s, link)), macsbug=mb, acc=defaultdict(set), writes=defaultdict(set),
                          calls=[], refs=[], nested_by=set(), sibling_by=set(),
                          gname=fnames.get(s * 0x10000 + link + 4)))
        procs[s] = L
        # instructions -> procedure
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
                    # destination = last operand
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
    # nesting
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
    # params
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
            p['params'] = list(reversed(slots))   # first parameter = highest offset
            p['result'] = {'l': 'longint', 'w': 'integer', 'b': 'SignedByte'}.get(res)
    byjt[149]['params'] = [(12, 4, 'Ptr'), (8, 2, 'integer')]; byjt[149]['result'] = 'integer'
    byjt[166]['params'] = [(10, 2, 'integer'), (8, 2, 'integer')]; byjt[166]['result'] = 'SignedByte'
    # names
    used = set()
    for s in SEGS:
        for k, p in enumerate(procs[s]):
            if s == 1: p['name'] = 'main'; continue
            n = p['gname'] or ''
            if p['macsbug']:
                mb = p['macsbug']
                if not n.upper().startswith(mb.upper()) or len(mb) < 8:
                    n = mb.capitalize() if len(mb) < 8 else mb[0] + mb[1:].lower()
            if not n or n.startswith(('FUN_', 'seg')):
                n = 'S%02d_%04X' % (s, p['link'])
            n = re.sub(r'[^A-Za-z0-9_]', '_', n)
            base_n, i = n, 2
            while n.upper() in used: n = '%s_%d' % (base_n, i); i += 1
            used.add(n.upper()); p['name'] = n
    os.makedirs(os.path.join(ROOT, 'research', 'recreation', 'bw'), exist_ok=True)
    dump = {s: [{k: (v if not isinstance(v, (set, defaultdict)) else None) for k, v in p.items() if k not in ('acc', 'writes', 'nested_by', 'sibling_by')} for p in procs[s]] for s in SEGS}
    json.dump(dump, open(os.path.join(ROOT, 'research', 'recreation', 'bw', 'procs.json'), 'w'), indent=1, default=str)
    write_sources(procs, byjt, a5acc, gnames, force)


def pdecl(p, with_params=True):
    kw = 'function' if p['result'] else 'procedure'
    ps = ''
    if with_params and p['params']:
        ps = '(' + '; '.join('p%d: %s' % (i + 1, t) for i, (o, sz, t) in enumerate(p['params'])) + ')'
    return '%s %s%s%s;' % (kw, p['name'], ps, (': ' + p['result']) if p['result'] and with_params else '')


def call_stmt(p):
    args = ', '.join('nil' if t == 'Ptr' else '0' for o, sz, t in p['params'])
    c = p['name'] + ('(' + args + ')' if args else '')
    return ('sL := ' + c) if p['result'] else c


SPECIAL = {
    149: '''
function GetLevelByte(p: Ptr; n: integer): integer;
var i, r: integer; x: longint;
begin
  r := 0;
  for i := 1 to 8 do
    if BitTst(p, n * 8 - i) then r := (1 shl (i - 1)) + r;
  GetLevelByte := r;
end;
''',
    166: '''
function ChooseDirToNearestPlayer(col, row: integer): SignedByte;
var p, d: SignedByte; t1, t2: longint;
begin
  if g_P1InvisTimer <> 0 then
    if g_P2InvisTimer <> 0 then begin ChooseDirToNearestPlayer := 0; exit; end
    else p := 2
  else if g_P2InvisTimer <> 0 then p := 1
  else if abs(gColTable[gPlayers[1].x - gScrollX + 3] - gColTable[col - gScrollX + 3]) + abs(gPlayers[1].y - row)
        < abs(gColTable[gPlayers[2].x - gScrollX + 3] - gColTable[col - gScrollX + 3]) + abs(gPlayers[2].y - row) then
    p := 1
  else p := 2;
  d := 0;
  with gPlayers[p] do begin
    if gColTable[x - gScrollX + 3] > gColTable[col - gScrollX + 3] then d := ord(d) or 8;
    if gColTable[x - gScrollX + 3] < gColTable[col - gScrollX + 3] then d := ord(d) or 2;
    if y > row then d := ord(d) or 4;
    if y < row then d := ord(d) or 1;
  end;
  ChooseDirToNearestPlayer := d;
end;
''',
}

STUBVARS = [('sI', 'integer'), ('sL', 'longint'), ('sP', 'Ptr'), ('sH', 'Handle'), ('sS', 'Str255'),
            ('sB', 'boolean'), ('sPt', 'Point'), ('sReply', 'SFReply'), ('sTypes', 'SFTypeList'), ('sOT', 'OSType')]


def write_sources(procs, byjt, a5acc, gnames, force):
    src = os.path.join(ROOT, 'src')
    os.makedirs(src, exist_ok=True)
    files = {}
    report = []
    # first proc (body order) that references each runtime / glue entry gets the stub statement
    first_rt = {}
    for s in range(2, 13):
        for p in procs[s]:
            for j in p['calls']:
                if j < 38 and j not in first_rt: first_rt[j] = (s, p['link'])
    # source layout: per segment, preorder of headings
    layout = {}
    for s in range(2, 13):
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
    # positions: heading position and body position (after last descendant) in global order
    hpos, bpos = {}, {}
    for s in range(2, 13):
        children, tops, H = layout[s]
        for i, k in enumerate(H): hpos[(s, k)] = (s, 1, i)
        def last(k):
            return last(children[k][-1]) if children[k] else k
        for k in H: bpos[(s, k)] = (s, 1, H.index(last(k)) + 0.5)
    need_fwd = defaultdict(set)
    key = {(p['seg'], k): p for s in range(2, 13) for k, p in enumerate(procs[s])}
    loc = {p['jt']: (p['seg'], k) for s in range(2, 13) for k, p in enumerate(procs[s]) if p['jt'] is not None}
    for (s, k), p in key.items():
        for j in p['calls'] + p['refs']:
            if j in loc and hpos[loc[j]] > bpos[(s, k)]:
                need_fwd[loc[j][0]].add(loc[j][1])
                if loc[j][0] != s: report.append('CODE %d %s calls CODE %d %s before its segment: needs an early forward' % (s, p['name'], loc[j][0], key[loc[j]]['name']))
    for s in range(2, 13):
        L = procs[s]
        children, tops, H = layout[s]
        E = sorted((k for k, p in enumerate(L) if p['jt'] is not None), key=lambda k: L[k]['jt'])
        Hr = [k for k in H if L[k]['jt'] is not None]
        F = None
        for n in range(len(E) + 1):
            f = E[:n]
            if need_fwd[s] <= set(f) and all('parent' not in L[k] for k in f) and E[n:] == [k for k in Hr if k not in f]:
                F = f; break
        issues = []
        if F is None:
            issues.append('JT order could not be reproduced with top-of-segment forward declarations')
            F = [k for k in E if 'parent' not in L[k]]
            report.append('CODE %d: JT order not reproducible with forwards' % s)
        out = ['{ seg%02d.inc: Gauntlet CODE %d (%d bytes). Generated by tools/skelgen.py; owned by the CODE %d agent. }' % (s, s, len(code[s]) - 4, s),
               '{ Offsets: segment offset after the 4-byte CODE header (of the LINK; a zero slot precedes it unless',
               '  the procedure saves registers). JT[n] = jump-table index. Bodies are in original order. }',
               '{$S Seg%02d}' % s,
               '{$D%s}' % ('+' if 3 <= s <= 6 else '-')]
        for i in issues: out.append('{ SKELETON ISSUE: %s }' % i)
        if F:
            out.append('')
            out.append('{ forward declarations: they fix the jump-table order of this segment (do not reorder) }')
            for k in F: out.append((SPECIAL[L[k]['jt']].strip().split('\n')[0] if L[k]['jt'] in SPECIAL else pdecl(L[k])) + ' forward;   { JT[%d] }' % L[k]['jt'])
        fwd = set(F)

        def emit(k, ind):
            p = L[k]
            pad = '  ' * ind
            out.append('')
            info = '$%04X JT[%s] %d bytes, frame %d%s%s%s' % (
                p['link'], p['jt'] if p['jt'] is not None else '--] [DEAD: never called, no JT entry',
                p['end'] - p['start'], p['frame'], ', saves regs' if p['movem'] else '',
                (', MacsBug ' + p['macsbug']) if p['macsbug'] else '',
                (', Ghidra ' + p['gname']) if p['gname'] and not p['gname'].startswith(('FUN_', 'seg')) and p['gname'] != p['name'] else '')
            out.append(pad + '{ %s }' % info)
            if p['jt'] not in SPECIAL:
                out.append(pad + (pdecl(p, with_params=False) if k in fwd else pdecl(p)))
            if p['jt'] in SPECIAL:
                out.append(pad + '{ MATCHED: byte-identical to the original (do not change) }')
                sl = SPECIAL[p['jt']].strip('\n').split('\n')
                if k in fwd: sl[0] = sl[0].split('(')[0].replace('function', 'function') + ';'
                out.extend(pad + l for l in sl)
                return
            body = []
            seen = set()
            for j in p['calls']:
                if j in seen: continue
                seen.add(j)
                if j >= 38 and j in byjt: body.append(call_stmt(byjt[j]))
                elif j in GLUE: body.append(GLUE_CALL[GLUE[j]])
                elif j in RUNTIME and first_rt.get(j) == (s, p['link']) and RUNTIME[j][1]:
                    body.append(RUNTIME[j][1] + ';   { references runtime JT[%d] %s }' % (j, RUNTIME[j][0]))
            for j in sorted(set(p['refs']), key=p['refs'].index):
                if j in byjt: body.append('UnloadSeg(@%s)' % byjt[j]['name'])
            txt = ' '.join(body)
            vs = [(n, t) for n, t in STUBVARS if re.search(r'\b%s\b' % n, txt)]
            if vs:
                out.append(pad + 'var ' + '; '.join('%s: %s' % v for v in vs) + ';')
            for ch in children[k]: emit(ch, ind + 1)
            out.append(pad + 'begin')
            if body: out.append(pad + '  { STUB: the calls of the original, in order }')
            for b in body: out.append(pad + '  ' + (b if b.rstrip().endswith('}') else b + ';'))
            out.append(pad + 'end;')
        for k in tops: emit(k, 0)
        files['seg%02d.inc' % s] = '\n'.join(out) + '\n'
    files['Gauntlet.pas'] = main_program(procs, byjt, a5acc, gnames)
    stubs = os.path.join(ROOT, 'research', 'recreation', 'bw', 'stubs')
    os.makedirs(stubs, exist_ok=True)
    for fn, txt in files.items():
        open(os.path.join(stubs, fn), 'w').write(txt)
    for fn, txt in files.items():
        path = os.path.join(src, fn)
        if os.path.exists(path) and not force:
            print('exists, not overwritten:', path); continue
        open(path, 'w').write(txt)
        print('wrote', path)
    for r in report: print('ISSUE:', r)


# Globals whose real extent is known (save-game block list in ANALYSIS.md, m10a, Ghidra):
# (start offset, size, name, type, [virtual-origin offsets referenced by lea that belong to it])
KNOWN = [
    (-446, 240, 'gLevelOrder', 'array[1..120] of integer', [-448]),
    (-1474, 1024, 'gMap', 'array[0..31, 0..31] of SignedByte', []),
    (-10690, 9216, 'gCollision', 'array[0..95, 0..95] of SignedByte', []),
    (-20232, 3136, 'gMonsters', 'array[1..224] of MonsterRec', [-20246]),
    (-20424, 192, 'gShots', 'array[1..16] of ShotRec', [-20436]),
    (-21302, 20, 'gColTable', 'array[0..9] of integer', []),
    (-23302, 76, 'gPlayers', 'array[1..2] of PlayerRec', [-23340]),
]
TYPES = """type
  { 38 bytes; field offsets from ANALYSIS.md and m10a (CODE 10 JT[166] matched) }
  PlayerRec = record
    pClass: SignedByte;                 { +0 }
    pF1, pF2: SignedByte;               { +1, +2 }
    pState: SignedByte;                 { +3 }
    pPowers: array[1..6] of SignedByte; { +4..+9 power-up owned flags }
    pShield, pMagic, pShotSpeed, pShotPower, pMelee, pCapacity, pKeys, pPotions: integer; { +10..+24 }
    y, x: integer;                      { +26, +28 }
    pHealth: longint;                   { +30 }
    pScore: longint;                    { +34 }
  end;
  { 14 bytes; ANALYSIS.md section 6 }
  MonsterRec = record
    mType: SignedByte;                  { +0 }
    mState: SignedByte;                 { +1 }
    mStrength: integer;                 { +2 }
    mY, mX: integer;                    { +4, +6 position (order guessed) }
    mDir: SignedByte;                   { +8 }
    mTimer: SignedByte;                 { +9 }
    mF10: SignedByte;                   { +10 }
    mFrame: SignedByte;                 { +11 }
    mF12: integer;                      { +12 }
  end;
  ShotRec = record                      { 12 bytes, fields not yet known }
    sF: array[0..11] of SignedByte;
  end;
  SmallInt = -128..127;
"""


def globals_section(a5acc, gnames):
    total = struct.unpack('>I', c0[4:8])[0]
    items = {}   # lo -> (name, decl, size, note)
    covered = set()
    for lo, size, nm, ty, origins in KNOWN:
        items[lo] = (nm, ty, size, 'known extent')
        covered.update(range(lo, lo + size)); covered.update(origins)
    def name(o): return gnames.get(o, 'g%04X' % (-o))
    refs = sorted((o for o in a5acc if o <= -207 and o not in covered), reverse=True)
    lines = ['var']
    cur = QD_GLOBALS
    def pad(lo, hi):
        if hi - lo <= 0: return
        if hi - lo == 1: lines.append('  x%04X: SignedByte;' % -lo); return
        if lo & 1:
            pad(lo + 1, hi); lines.append('  x%04X: SignedByte;' % -lo); return
        if hi & 1:   # arrays are word-aligned and seem to take an even size: keep them even
            lines.append('  x%04X: SignedByte;' % -(hi - 1)); hi -= 1
        if hi - lo == 1: lines.append('  x%04X: SignedByte;' % -lo); return
        lines.append('  x%04X: array[0..%d] of SignedByte;' % (-lo, hi - lo - 1))
    order = sorted(set(refs) | set(items), reverse=True)
    for i, o in enumerate(order):
        if o > cur - 1 + 1 and o not in items: continue
        if o in items:
            nm, ty, size, note = items[o]
            pad(o + size, cur)
            lines.append('  %s: %s;  { A5%d, %s }' % (nm, ty, o, note))
            cur = o
            continue
        if o >= cur: continue
        hi = cur
        k = a5acc[o]
        main = k.most_common()[0][0]
        note = '{ A5%d: %s }' % (o, ', '.join('%s%d' % (x, n) for x, n in k.most_common()))
        if main in ('l', 'p') and hi - o >= 4 and o % 2 == 0:
            pad(o + 4, hi); lines.append('  %s: %s;  %s' % (name(o), 'Ptr' if main == 'p' else 'longint', note))
        elif main == 'w' and hi - o >= 2 and o % 2 == 0:
            pad(o + 2, hi); lines.append('  %s: integer;  %s' % (name(o), note))
        elif main == 'b' or o & 1:
            pad(o + 1, hi); lines.append('  %s: SignedByte;  %s' % (name(o), note))
        else:
            if hi & 1 and hi - o > 1: lines.append('  x%04X: SignedByte;' % -(hi - 1)); hi -= 1
            if hi - o == 1: lines.append('  %s: SignedByte;  %s' % (name(o), note))
            else: lines.append('  %s: array[0..%d] of SignedByte;  %s' % (name(o), hi - o - 1, note))
        cur = o
    pad(-total, cur)
    return TYPES + '\n' + '\n'.join(lines)


def main_program(procs, byjt, a5acc, gnames):
    def n(j): return byjt[j]['name']
    g = gnames.get(-21509, 'g5405')
    return '''program Gauntlet;
{ Recreation of Gauntlet (Mindscape/Tengen 1989, B&W build) for Borland Turbo Pascal 1.1 (Mac).
  Generated skeleton (tools/skelgen.py); see docs/AGENT_GUIDE.md and docs/TURBO_RULES.md. }
{$U-}
{$R-}
{$S+}
uses MemTypes, QuickDraw, OSIntf, ToolIntf, PackIntf;

{ Globals: every variable sits at its original A5 offset (declared from A5-206 downwards).
  gNNNN = referenced at A5-$NNNN (comment: access kinds b/w/l, a = address taken, p = pointer load);
  xNNNN = never referenced directly (padding / array tails). Do not change sizes: report instead. }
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
{$I seg12.inc}

{$S Main}
{ main program: CODE 1 $218E (slot) / $2192 LINK A6,#-32 .. $2295 }
begin
  %s;
  %s;
  %s;
  FlushEvents(everyEvent, 0);
  %s := 1;
  repeat
    if %s in [2, 1] then begin
      %s;
      %s;
      UnloadSeg(@%s);
      UnloadSeg(@%s);
    end;
    if %s in [0, 5, 6] then begin
      %s;
      UnloadSeg(@%s);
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
      UnloadSeg(@%s);
      %s;
    end;
  until %s = 7;
  %s;
end.
''' % (globals_section(a5acc, gnames), n(95), n(38), n(94), g, g, n(95), n(93), n(93), n(38), g,
       n(47), n(38), n(186), n(185), n(185), n(164), n(169), n(146), n(130), n(72), n(61), n(63), n(65),
       n(48), g, n(39))


if __name__ == '__main__':
    main()
