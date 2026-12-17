#!/usr/bin/env python3
"""A small Rez-like resource compiler/decompiler for Gauntlet's resource file (Gauntlet.Rsrc).

The developer made Gauntlet.Rsrc with ResEdit (every dialog still has ResEdit's default title
"New Dialog") and let Turbo Pascal copy it into the application with {$R Gauntlet.Rsrc}.
This tool keeps that file as text:

  rez.py derez <fork> <out.r> <artdir>   write the non-CODE resources of a resource fork as text;
                                         PICT and maps go to <artdir> as PNG
                                         (tools/art.py)
  rez.py rez <in.r> <out.rsrc>           compile the text back into a resource file

Text format (Rez syntax, a subset; the field order follows Apple's Types.r):
  resource 'DLOG' (1005, "Help Treasure", purgeable) { ... };     structured: DLOG DITL MENU MBAR
                                                                   BNDL FREF SIZE IRON clut
  data 'FONT' (786, purgeable) { $"0000 ..." };                    raw bytes
  read 'PICT' (5005) "rsrc/PICT_5005.png";                         a picture: pixels from the PNG, the
                                                                   rest from rsrc/PICT_5005.txt
  read 'maps' (90, "ObjPicMaps") "rsrc/ObjPicMaps.png", 32, 32, 22, 1;
                                                                   a bitmap sheet: frame width, height,
                                                                   number of frames, bits per pixel
  read 'XXXX' (1) "file";                                          raw bytes from a file
  read 'GSND' (81, "Zow") "../sounds/81_Zow.wav", 0x5500;          a GSND sound: 8-bit mono WAV samples,
                                                                   mode 0 and the given rate (Fixed); the
                                                                   WAV's whole-hertz rate is not exact
  layout data  { 'BNDL' 1000, 'DITL' 1000, ... };                  physical order of the data
  layout names { 'DITL' 1005, ... };                               order of the name list
The map order is the order of the resource statements. Attributes: sysheap purgeable locked
protected preload changed (or a number).
"""
import os, re, struct, sys
sys.path.insert(0, os.path.dirname(__file__))
import art, rsrcfile

ATTRS = [('sysheap', 0x40), ('purgeable', 0x20), ('locked', 0x10), ('protected', 0x08),
         ('preload', 0x04), ('changed', 0x02)]
PROCS = {0: 'documentProc', 1: 'dBoxProc', 2: 'plainDBox', 3: 'altDBoxProc', 4: 'noGrowDocProc',
         5: 'movableDBoxProc', 8: 'zoomDocProc', 12: 'zoomNoGrow', 16: 'rDocProc'}
KINDS = {4: 'Button', 5: 'CheckBox', 6: 'RadioButton', 7: 'Control', 8: 'StaticText',
         16: 'EditText', 32: 'Icon', 64: 'Picture', 0: 'UserItem'}
TEXTKINDS = (4, 5, 6, 8, 16)
IDKINDS = (7, 32, 64)


# ---------------------------------------------------------------- text helpers
def qstr(b):
    out = ''
    for c in b:
        ch = bytes([c]).decode('mac_roman')
        if c < 0x20 or c == 0x7f: out += '\\0x%02X' % c
        elif ch in '"\\': out += '\\' + ch
        else: out += ch
    return '"' + out + '"'


def qtype(t):
    return "'" + t + "'"


def hexlines(b, per=16, indent='\t'):
    rows = []
    for i in range(0, len(b), per):
        chunk = b[i:i + per]
        words = ' '.join(chunk[j:j + 2].hex().upper() for j in range(0, len(chunk), 2))
        rows.append(f'{indent}$"{words}"')
    return '\n'.join(rows) if rows else f'{indent}$""'


def header(r, extra_attrs=True):
    parts = [str(r['id'])]
    if r['name'] is not None: parts.append(qstr(r['name'].encode('mac_roman')))
    a = r['attrs']
    for n, bit in ATTRS:
        if a & bit: parts.append(n); a &= ~bit
    if a: parts.append('0x%02X' % a)
    return '(' + ', '.join(parts) + ')'


def rect(b):
    t, l, bo, r = struct.unpack('>hhhh', b)
    return '{%d, %d, %d, %d}' % (t, l, bo, r)


# ---------------------------------------------------------------- decompilers (bytes -> text body)
def de_DLOG(d):
    if len(d) < 21: return None
    pid, vis, f1, go, f2, ref, ditl = struct.unpack('>hBBBBih', d[8:20])
    title = d[20:21 + d[20]]
    if f1 or f2 or len(d) != 21 + d[20] or vis > 1 or go > 1: return None
    return '\n'.join([
        f'\t{rect(d[:8])},', f'\t{PROCS.get(pid, str(pid))},',
        f'\t{"visible" if vis else "invisible"},', f'\t{"goAway" if go else "noGoAway"},',
        f'\t0x{ref & 0xffffffff:X},', f'\t{ditl},', f'\t{qstr(title[1:])}'])


def de_DITL(d):
    n = struct.unpack('>h', d[:2])[0] + 1
    p = 2; items = []
    for i in range(n):
        h = d[p:p + 4]; r = d[p + 4:p + 12]; k = d[p + 12]; ln = d[p + 13]
        body = d[p + 14:p + 14 + ln]; p += 14 + ln
        pad = None
        if ln & 1: pad = d[p]; p += 1
        kind = k & 0x7f; en = 'disabled' if k & 0x80 else 'enabled'
        if kind not in KINDS: return None
        if kind in TEXTKINDS: val = qstr(body)
        elif kind in IDKINDS:
            if ln != 2: return None
            val = str(struct.unpack('>h', body)[0])
        else:
            if ln: return None
            val = None
        s = f'\t\t/* [{i + 1}] */\n\t\t{rect(r)}, {KINDS[kind]} {{ {en}' + (f', {val}' if val else '') + ' }'
        if pad: s += f', pad 0x{pad:02X}'
        if any(h): s += f', handle 0x{h.hex().upper()}'
        items.append(s)
    if p != len(d): return None
    return '\t{\n' + ';\n'.join(items) + '\n\t}'


def de_MENU(d):
    mid, w, h, proc, fill, en = struct.unpack('>hhhhhI', d[:14])
    if fill: return None
    p = 14; title = d[p + 1:p + 1 + d[p]]; p += 1 + d[p]
    items = []
    while d[p]:
        t = d[p + 1:p + 1 + d[p]]; p += 1 + d[p]
        icon, key, mark, style = d[p:p + 4]; p += 4
        items.append('\t\t' + ', '.join([
            qstr(t), 'noIcon' if icon == 0 else str(icon), 'noKey' if key == 0 else qstr(bytes([key])),
            'noMark' if mark == 0 else qstr(bytes([mark])), 'plain' if style == 0 else str(style)]))
    p += 1
    if p != len(d): return None
    s = f'\t{mid}, textMenuProc' if proc == 0 else f'\t{mid}, {proc}'
    if w or h: s += f', size {w} {h}'
    s += f', 0x{en:08X}, {qstr(title)},\n\t{{\n' + ';\n'.join(items) + '\n\t}'
    return s


def de_MBAR(d):
    n = struct.unpack('>h', d[:2])[0]
    if len(d) != 2 + 2 * n: return None
    return '\t{ ' + ', '.join(str(x) for x in struct.unpack('>%dh' % n, d[2:])) + ' }'


def de_BNDL(d):
    sig, ver, nt = struct.unpack('>4shh', d[:8])
    p = 8; groups = []
    for _ in range(nt + 1):
        t, n = struct.unpack('>4sh', d[p:p + 6]); p += 6
        pairs = []
        for _ in range(n + 1):
            a, b = struct.unpack('>hh', d[p:p + 4]); p += 4; pairs.append(f'{a}, {b}')
        groups.append(f'\t\t{qtype(t.decode("mac_roman"))}, {{ ' + '; '.join(pairs) + ' }')
    if p != len(d): return None
    return f'\t{qtype(sig.decode("mac_roman"))}, {ver},\n\t{{\n' + ';\n'.join(groups) + '\n\t}'


def de_FREF(d):
    t, ic = struct.unpack('>4sh', d[:6]); n = d[6:7 + d[6]]
    if len(d) != 7 + d[6]: return None
    return f'\t{qtype(t.decode("mac_roman"))}, {ic}, {qstr(n[1:])}'


def de_SIZE(d):
    if len(d) != 10: return None
    f, a, b = struct.unpack('>HII', d)
    return f'\t0x{f:04X},\t/* flags */\n\t{a},\t/* preferred size */\n\t{b}\t/* minimum size */'


def de_IRON(d):
    s = '\t' + qstr(d[1:1 + d[0]])
    if len(d) > 1 + d[0]: s += ',\t/* bytes after the string */ $"' + d[1 + d[0]:].hex().upper() + '"'
    return s


def de_CLUT(d):
    seed, flags, n = struct.unpack('>IHh', d[:8])
    if len(d) != 8 + 8 * (n + 1):
        if len(d) % 8: return None
        rows = ['\t\t%d, 0x%04X, 0x%04X, 0x%04X' % struct.unpack('>HHHH', d[i:i + 8]) for i in range(0, len(d), 8)]
        return '\t{\t/* a bare ColorSpec array (no ColorTable header): value, red, green, blue */\n' + ';\n'.join(rows) + '\n\t}'
    rows = []
    for i in range(n + 1):
        v, r, g, b = struct.unpack('>HHHH', d[8 + 8 * i:16 + 8 * i])
        rows.append(f'\t\t{v}, 0x{r:04X}, 0x{g:04X}, 0x{b:04X}')
    return f'\t0x{seed:08X},\t/* seed */\n\t0x{flags:04X},\t/* flags */\n\t{{\t/* value, red, green, blue */\n' + ';\n'.join(rows) + '\n\t}'


DECOMP = {'DLOG': de_DLOG, 'DITL': de_DITL, 'MENU': de_MENU, 'MBAR': de_MBAR, 'BNDL': de_BNDL,
          'FREF': de_FREF, 'SIZE': de_SIZE, 'IRON': de_IRON, 'CLUT': de_CLUT}


def wav_to_gsnd(raw, rate):
    """GSND (Sound Driver FFSynthRec): mode.w = 0, rate (Fixed), 8-bit unsigned samples."""
    import io, wave
    with wave.open(io.BytesIO(raw)) as w:
        assert w.getnchannels() == 1 and w.getsampwidth() == 1, 'GSND needs 8-bit mono'
        return struct.pack('>hI', 0, rate) + w.readframes(w.getnframes())
HEXROW = {'ICN#': 4, 'ICON': 4}


# ---------------------------------------------------------------- parser
TOK = re.compile(r'''\s+|/\*.*?\*/|//[^\n]*|(\$"[^"]*")|("(?:[^"\\]|\\.)*")|('(?:[^'\\]|\\.){4}')|(-?0x[0-9A-Fa-f]+|-?\d+)|([A-Za-z_][A-Za-z0-9_#]*)|([{}(),;])''', re.S)


def tokens(src):
    pos = 0; out = []
    while pos < len(src):
        m = TOK.match(src, pos)
        if not m: raise SyntaxError('bad text at ' + repr(src[pos:pos + 40]))
        pos = m.end()
        hx, st, ty, num, ident, p = m.groups()
        if hx is not None: out.append(('hex', bytes.fromhex(hx[2:-1].replace(' ', '').replace('\n', ''))))
        elif st is not None: out.append(('str', unq(st[1:-1])))
        elif ty is not None: out.append(('type', ty[1:-1]))
        elif num is not None: out.append(('num', int(num, 0)))
        elif ident is not None: out.append(('id', ident))
        elif p is not None: out.append(('p', p))
    return out


def unq(s):
    out = bytearray(); i = 0
    while i < len(s):
        if s[i] == '\\':
            if s[i + 1:i + 3] == '0x': out.append(int(s[i + 3:i + 5], 16)); i += 5; continue
            out += s[i + 1].encode('mac_roman'); i += 2; continue
        out += s[i].encode('mac_roman'); i += 1
    return bytes(out)


class P:
    def __init__(self, toks): self.t = toks; self.i = 0
    def peek(self): return self.t[self.i] if self.i < len(self.t) else (None, None)
    def get(self, kind=None, val=None):
        k, v = self.peek()
        if (kind and k != kind) or (val is not None and v != val):
            raise SyntaxError(f'expected {kind} {val!r}, got {k} {v!r} near token {self.i}')
        self.i += 1; return v

    def block(self):
        """{ groups } -> list of groups (split on ';'), each a list of values (split on ',')."""
        self.get('p', '{'); groups = [[]]
        while True:
            k, v = self.peek()
            if (k, v) == ('p', '}'): self.i += 1; break
            if (k, v) == ('p', ';'): self.i += 1; groups.append([]); continue
            if (k, v) == ('p', ','): self.i += 1; continue
            groups[-1].append(self.value())
        return [g for g in groups if g]

    def value(self):
        k, v = self.peek()
        if (k, v) == ('p', '{'): return ('list', self.block())
        self.i += 1
        if k == 'id' and self.peek() == ('p', '{'): return ('call', v, self.block())
        return (k, v)


def flat(groups):
    return [x for g in groups for x in g]


def num(v):
    k, x = v
    if k != 'num': raise SyntaxError(f'number expected, got {v}')
    return x


# ---------------------------------------------------------------- compilers (parsed body -> bytes)
def pstr(b): return bytes([len(b)]) + b


def rect_of(v):
    return struct.pack('>hhhh', *[num(x) for x in flat(v[1])])


def co_DLOG(g):
    v = flat(g)
    pid = num(v[1]) if v[1][0] == 'num' else {n: k for k, n in PROCS.items()}[v[1][1]]
    return rect_of(v[0]) + struct.pack('>hBBBBih', pid, v[2][1] == 'visible', 0, v[3][1] == 'goAway', 0,
                                       num(v[4]) - (1 << 32 if num(v[4]) >= 1 << 31 else 0), num(v[5])) + pstr(v[6][1])


def co_DITL(g):
    items = flat(g)[0][1]
    out = struct.pack('>h', len(items) - 1)
    rk = {n: k for k, n in KINDS.items()}
    for it in items:
        r, call = it[0], it[1]
        kind = rk[call[1]]; args = flat(call[2])
        k = kind | (0x80 if args[0][1] == 'disabled' else 0)
        if kind in TEXTKINDS: body = args[1][1]
        elif kind in IDKINDS: body = struct.pack('>h', num(args[1]))
        else: body = b''
        pad = 0; h = b'\0' * 4
        rest = it[2:]
        for j in range(0, len(rest), 2):
            if rest[j][1] == 'pad': pad = num(rest[j + 1])
            elif rest[j][1] == 'handle': h = struct.pack('>I', num(rest[j + 1]))
        out += h + rect_of(r) + bytes([k, len(body)]) + body
        if len(body) & 1: out += bytes([pad])
    return out


def co_MENU(g):
    v = flat(g)
    mid = num(v[0]); proc = 0 if v[1] == ('id', 'textMenuProc') else num(v[1]); i = 2
    w = h = 0
    if v[i] == ('id', 'size'): w, h = num(v[i + 1]), num(v[i + 2]); i += 3
    en = num(v[i]); title = v[i + 1][1]; items = v[i + 2][1]
    out = struct.pack('>hhhhhI', mid, w, h, proc, 0, en) + pstr(title)
    for it in items:
        t, icon, key, mark, style = it
        out += pstr(t[1]) + bytes([0 if icon == ('id', 'noIcon') else num(icon),
                                   0 if key == ('id', 'noKey') else key[1][0],
                                   0 if mark == ('id', 'noMark') else mark[1][0],
                                   0 if style == ('id', 'plain') else num(style)])
    return out + b'\0'


def co_MBAR(g):
    ids = [num(x) for x in flat(flat(g)[0][1])]
    return struct.pack('>h', len(ids)) + struct.pack('>%dh' % len(ids), *ids)


def co_BNDL(g):
    v = flat(g)
    sig, ver, groups = v[0][1], num(v[1]), v[2][1]
    out = struct.pack('>4shh', sig.encode('mac_roman'), ver, len(groups) - 1)
    for grp in groups:
        t, pairs = grp[0][1], grp[1][1]
        out += struct.pack('>4sh', t.encode('mac_roman'), len(pairs) - 1)
        for pr in pairs: out += struct.pack('>hh', num(pr[0]), num(pr[1]))
    return out


def co_FREF(g):
    v = flat(g)
    return struct.pack('>4sh', v[0][1].encode('mac_roman'), num(v[1])) + pstr(v[2][1])


def co_SIZE(g):
    v = flat(g)
    return struct.pack('>HII', num(v[0]), num(v[1]), num(v[2]))


def co_IRON(g):
    v = flat(g)
    return pstr(v[0][1]) + b''.join(x[1] for x in v[1:])


def co_CLUT(g):
    v = flat(g)
    if v[0][0] == 'list':
        return b''.join(struct.pack('>HHHH', *[num(x) for x in r]) for r in v[0][1])
    rows = v[2][1]
    out = struct.pack('>IHh', num(v[0]), num(v[1]), len(rows) - 1)
    for r in rows: out += struct.pack('>HHHH', *[num(x) for x in r])
    return out


COMP = {'DLOG': co_DLOG, 'DITL': co_DITL, 'MENU': co_MENU, 'MBAR': co_MBAR, 'BNDL': co_BNDL,
        'FREF': co_FREF, 'SIZE': co_SIZE, 'IRON': co_IRON, 'CLUT': co_CLUT}


def parse_header(p):
    p.get('p', '('); rid = p.get('num'); name = None; attrs = 0
    while p.peek() != ('p', ')'):
        p.get('p', ',')
        k, v = p.peek(); p.i += 1
        if k == 'str': name = v.decode('mac_roman')
        elif k == 'num': attrs |= v
        else: attrs |= dict(ATTRS)[v]
    p.get('p', ')')
    return rid, name, attrs


def compile_r(path):
    src = open(path, encoding='utf-8').read()
    base = os.path.dirname(path)
    p = P(tokens(src))
    refs = []; layout = {}
    while p.peek()[0] is not None:
        kw = p.get('id')
        if kw == 'layout':
            which = p.get('id'); items = flat(p.block())
            layout[which] = [(items[i][1], num(items[i + 1])) for i in range(0, len(items), 2)]
            p.get('p', ';'); continue
        t = p.get('type'); rid, name, attrs = parse_header(p)
        if kw == 'data':
            data = b''.join(x[1] for x in flat(p.block()))
        elif kw == 'read':
            fn = p.get('str').decode('mac_roman')
            data = open(os.path.join(base, fn), 'rb').read()
            if t == 'GSND' and fn.lower().endswith('.wav'):
                p.get('p', ','); data = wav_to_gsnd(data, p.get('num'))
            elif t == 'PICT' and fn.lower().endswith('.png'):
                data = art.pict_build(os.path.join(base, fn))
            elif t == 'maps' and fn.lower().endswith('.png'):
                geo = []
                for _ in range(4): p.get('p', ','); geo.append(p.get('num'))
                data = ('maps', os.path.join(base, fn), geo)    # needs the clut: built below
        elif kw == 'resource':
            data = COMP[t](p.block())
        else:
            raise SyntaxError('unknown statement ' + kw)
        p.get('p', ';')
        refs.append(dict(type=t, id=rid, name=name, attrs=attrs, data=data))
    # 'maps' from PNG: 4-bit sheets may be RGB, matched against the build's CLUT 1000
    clut = next((r['data'] for r in refs if r['type'] == 'CLUT' and r['id'] == 1000), None)
    for r in refs:
        if isinstance(r['data'], tuple):
            _, fn, (w, h, n, depth) = r['data']
            r['data'] = art.png_to_maps(fn, w, h, n, depth, art.cspec_palette(clut) if clut else None)
    # names: in the order of 'layout names'
    names = bytearray(); byk = {(r['type'], r['id']): r for r in refs}
    for r in refs: r['noff'] = 0xffff
    for k in layout.get('names', []):
        r = byk[k]; r['noff'] = len(names); names += pstr(r['name'].encode('mac_roman'))
    assert all(r['noff'] != 0xffff or r['name'] is None for r in refs), 'named resource missing from layout names'
    types = []
    for r in refs:
        if r['type'] not in types: types.append(r['type'])
    spec = dict(appdata=bytes(240), mapres=bytes(6), fileattr=0, types=types, refs=refs, names=bytes(names),
                data_order=layout.get('data', [(r['type'], r['id']) for r in refs]))
    return rsrcfile.build(spec)


# ---------------------------------------------------------------- derez
def derez(fork, out_r, artdir, title=''):
    p = rsrcfile.parse(fork)
    refs = [r for r in p['refs'] if r['type'] != 'CODE']
    rel = os.path.relpath(artdir, os.path.dirname(out_r))
    os.makedirs(artdir, exist_ok=True)
    lines = [f'/* {title}', '   Resource file Gauntlet.Rsrc (all resources except CODE), compiled by tools/rez.py.',
             '   Turbo Pascal copies it into the application with {$R Gauntlet.Rsrc}. */', '']
    fallback = []
    body = []
    clut = next((r['data'] for r in refs if r['type'] == 'CLUT' and r['id'] == 1000), None)
    # both builds carry the CLUTs; only the B&W build has 1-bit masks (…ShdMaps)
    color = not any(r['type'] == 'maps' and r['name'].endswith(('ShdMaps', 'Shdw')) for r in refs)
    for r in refs:
        t = r['type']; d = r['data']; text = None
        if t in DECOMP:
            try: text = DECOMP[t](d)
            except Exception: text = None
            if text is not None:
                try:
                    ok = COMP[t](P(tokens('{\n' + text + '\n}')).block()) == d
                except Exception:
                    ok = False
                if not ok: text = None
            if text is None: fallback.append(f'{t} {r["id"]}')
        if text is not None:
            body.append(f'resource {qtype(t)} {header(r)} {{\n{text}\n}};\n')
        elif t == 'PICT':
            fn = f'PICT_{r["id"]}.png'
            art.pict_export(d, os.path.join(artdir, fn), os.path.join(artdir, f'PICT_{r["id"]}.txt'), r['id'])
            body.append(f'read {qtype(t)} {header(r)} "{rel}/{fn}";')
        elif t == 'maps':
            fn = f'{r["name"]}.png'
            w, h, n, depth, cols = art.maps_geometry(r['name'], len(d), color)
            img, _ = art.maps_to_png(d, w, h, depth, art.cspec_palette(clut) if color else None, cols)
            img.save(os.path.join(artdir, fn))
            body.append(f'read {qtype(t)} {header(r)} "{rel}/{fn}", {w}, {h}, {n}, {depth};')
        else:
            body.append(f'data {qtype(t)} {header(r)} {{\n{hexlines(d, HEXROW.get(t, 16))}\n}};\n')
    order = sorted(refs, key=lambda r: r['off'])
    lines.append('/* Physical order of the resource data in the file, as ResEdit left it. */')
    lines.append('layout data {\n' + ',\n'.join(f'\t{qtype(r["type"])} {r["id"]}' for r in order) + '\n};\n')
    named = sorted((r for r in refs if r['noff'] != 0xffff), key=lambda r: r['noff'])
    lines.append('/* Order of the resource names in the map. */')
    lines.append('layout names {\n' + ',\n'.join(f'\t{qtype(r["type"])} {r["id"]}' for r in named) + '\n};\n')
    lines += body
    open(out_r, 'w', encoding='utf-8').write('\n'.join(lines) + '\n')
    return fallback


if __name__ == '__main__':
    if sys.argv[1] == 'derez':
        fb = derez(open(sys.argv[2], 'rb').read(), sys.argv[3], sys.argv[4],
                   sys.argv[5] if len(sys.argv) > 5 else '')
        print('written', sys.argv[3], '; kept as hex:', ', '.join(fb) or 'none')
    elif sys.argv[1] == 'rez':
        open(sys.argv[3], 'wb').write(compile_r(sys.argv[2]))
    else:
        sys.exit(__doc__)
