#!/usr/bin/env python3
"""Gauntlet's graphics as PNG, byte for byte: the 'maps' bitmaps and the PICT pictures.

'maps' resources are raw frames: 1-bit (B&W build) or 4-bit indexed (Color build, CLUT 1000), each
frame w x h pixels, rows padded to whole bytes, frames one after another. The PNG is a sheet of
frames, left to right and top to bottom; its width sets the number of columns. Cells after the last
frame are ignored. rez.py reads it with
    read 'maps' (90, "ObjPicMaps") "rsrc/ObjPicMaps.png", 32, 32, 22;      tile width, height, frames

A PICT becomes a PNG of its pixels and a recipe, PICT_n.txt, with everything else: the opcodes as hex,
and for every bitmap band its header (rowBytes, bounds, pixmap and colour table, source and
destination rectangles, transfer mode). rez.py reads it with
    read 'PICT' (12000, preload) "rsrc/PICT_12000.png";                   recipe: rsrc/PICT_12000.txt
The PNG covers the union of the bands' bounds, padding pixels included. Packed rows are compressed
again with PackBits as the original packer did; the recipe says which of two packers made the picture
("pack plain": runs of 3 or more; "pack endpair": also a pair at the end of a row), and keeps rows
that neither packer reproduces ("row band row hex", used only while the PNG row still matches).

  art.py export <type> <file> <out.png> [args]   maps: w h depth [clut]; PICT: writes out.png and .txt
  art.py check <file.png> <original> [w h n]     rebuild one resource and compare
"""
import os, struct, sys
from PIL import Image

BLACK, WHITE = 0, 255


# ---------------------------------------------------------------- palettes
def clut_palette(clut_data):
    """'clut' resource -> list of (r, g, b) by index (value field)."""
    seed, flags, n = struct.unpack('>IHH', clut_data[:8])
    pal = [(0, 0, 0)] * (n + 1)
    for i in range(n + 1):
        v, r, g, b = struct.unpack('>4H', clut_data[8 + i * 8:16 + i * 8])
        pal[i if flags & 0x8000 else v] = (r >> 8, g >> 8, b >> 8)
    return pal


def indices(img, depth, pal, prefer=()):
    """PNG -> list of rows of pixel values (0/1 for 1-bit, palette index otherwise)."""
    w, h = img.size
    if depth == 1:
        g = img.convert('L')
        return [[1 if g.getpixel((x, y)) < 128 else 0 for x in range(w)] for y in range(h)]
    if img.mode == 'P':
        px = img.load()
        rows = [[px[x, y] for x in range(w)] for y in range(h)]
    else:
        rgb = img.convert('RGB'); px = rgb.load(); look = {pal[i]: i for i in prefer}
        for i, c in enumerate(pal): look.setdefault(c, i)
        rows = []
        for y in range(h):
            row = []
            for x in range(w):
                c = px[x, y]
                if c not in look: raise ValueError(f'pixel {x},{y} colour {c} is not in the palette')
                row.append(look[c])
            rows.append(row)
    if any(v >> depth for r in rows for v in r): raise ValueError(f'palette index above {2 ** depth - 1}')
    return rows


def make_image(rows, depth, pal):
    h, w = len(rows), len(rows[0])
    if depth == 1:
        img = Image.new('1', (w, h))
        img.putdata([BLACK if v else WHITE for r in rows for v in r])
        return img
    img = Image.new('P', (w, h))
    flat = []
    for c in (pal + [(0, 0, 0)] * 256)[:256]: flat += c
    img.putpalette(flat)
    img.putdata([v for r in rows for v in r])
    return img


def pack_row(vals, depth):
    out = bytearray(); acc = 0; nb = 0
    for v in vals:
        acc = acc << depth | v; nb += depth
        if nb == 8: out.append(acc); acc = nb = 0
    if nb: out.append(acc << (8 - nb))
    return bytes(out)


def unpack_row(b, depth, w):
    vals = []
    for byte in b:
        for s in range(8 - depth, -1, -depth): vals.append(byte >> s & (2 ** depth - 1))
    return vals[:w]


def cspec_palette(data):
    """A bare ColorSpec array (the Color build's 'CLUT' 1000: value, r, g, b, no header) -> palette."""
    pal = [(0, 0, 0)] * 16
    for i in range(len(data) // 8):
        v, r, g, b = struct.unpack('>4H', data[i * 8:i * 8 + 8])
        pal[v & 15] = (r >> 8, g >> 8, b >> 8)
    return pal


# ---------------------------------------------------------------- maps
def maps_to_png(data, w, h, depth, pal=None, cols=None):
    rb = (w * depth + 7) // 8; fsize = rb * h
    n, rest = divmod(len(data), fsize)
    assert not rest, f'{len(data)} bytes is not a whole number of {w}x{h} frames'
    cols = cols or min(n, 8)
    nrows = (n + cols - 1) // cols
    sheet = [[0] * (cols * w) for _ in range(nrows * h)]
    for f in range(n):
        oy, ox = f // cols * h, f % cols * w
        for y in range(h):
            sheet[oy + y][ox:ox + w] = unpack_row(data[f * fsize + y * rb:f * fsize + (y + 1) * rb], depth, w)
    return make_image(sheet, depth, pal), n


def png_to_maps(path, w, h, n, depth, pal=None):
    img = Image.open(path)
    rows = indices(img, depth, pal)
    cols = img.size[0] // w
    if img.size[0] % w or cols * (img.size[1] // h) < n:
        raise ValueError(f'{path}: {img.size[0]}x{img.size[1]} does not hold {n} frames of {w}x{h}')
    out = bytearray()
    for f in range(n):
        oy, ox = f // cols * h, f % cols * w
        for y in range(h): out += pack_row(rows[oy + y][ox:ox + w], depth)
    return bytes(out)


def maps_geometry(name, size, color):
    """-> (w, h, frames, depth, columns of the sheet) for a 'maps' resource of either build."""
    depth = 4 if color else 1
    if name == 'Title': w, h, cols = 512, 342, 1
    elif name in ('SymbolMaps', 'NumberMaps'): w, h, cols = 16, 16, 10   # CopyDigit / CopyGlyph16
    elif name.startswith('Pointer'): w, h, cols = 32, 32, 1    # one sprite, drawn by DRAWSPRI
    elif name.startswith(('Floor', 'Wall', 'Maze', 'Extra')): w, h, cols = 24, 24, 11 if name.startswith('Floor') else 10
    else: w, h, cols = (16, 16, 8) if color else (32, 32, 8)
    if name.startswith('Obj'): cols = 11
    if name == 'ExtraMaps': cols = 6
    fsize = (w * depth + 7) // 8 * h
    assert size % fsize == 0, (name, size)
    return w, h, size // fsize, depth, cols


# ---------------------------------------------------------------- PackBits
def unpackbits(src, n):
    out = bytearray(); i = 0
    while len(out) < n:
        c = src[i]; i += 1
        if c < 128: out += src[i:i + c + 1]; i += c + 1
        elif c > 128: out += bytes([src[i]]) * (257 - c); i += 1
    return bytes(out[:n])


def packbits(row, endpair=False):
    out = bytearray(); lit = bytearray(); i = 0; n = len(row)

    def flush():
        nonlocal lit
        while lit:
            out.append(len(lit[:128]) - 1); out.extend(lit[:128]); lit = lit[128:]
    while i < n:
        j = i
        while j < n and row[j] == row[i] and j - i < 128: j += 1
        if j - i >= 3 or (endpair and j - i == 2 and j == n):
            flush(); out += bytes([257 - (j - i), row[i]]); i = j
        else:
            lit.append(row[i]); i += 1
    flush()
    return bytes(out)


# ---------------------------------------------------------------- PICT
def pict_parse(d):
    """-> chunks: ('hex', bytes) | ('bits', header bytes, info, packed rows or None)."""
    v2 = d[10:12] == b'\x00\x11'
    chunks = [('hex', d[2:10])]; i = 10; cur = bytearray()
    while i < len(d):
        s = i
        if v2:
            if i % 2: cur.append(d[i]); i += 1; s = i
            op, = struct.unpack('>H', d[i:i + 2]); i += 2
        else:
            op = d[i]; i += 1
        if op in (0x90, 0x98):
            rb, = struct.unpack('>H', d[i:i + 2]); bounds = struct.unpack('>4h', d[i + 2:i + 10])
            if rb & 0x8000:
                depth, = struct.unpack('>H', d[i + 28:i + 30])
                ct = i + 46; n = struct.unpack('>H', d[ct + 6:ct + 8])[0] + 1
                ctab = d[ct:ct + 8 + n * 8]; i = ct + 8 + n * 8
            else:
                depth, ctab = 1, None; i += 10
            i += 18
            hdr = d[s:i]; rowb = rb & 0x3FFF; nrows = bounds[2] - bounds[0]
            packed = op == 0x98 and rowb >= 8
            rows = []
            for _ in range(nrows):
                if not packed: rows.append(d[i:i + rowb]); i += rowb; continue
                if rowb > 250: k, = struct.unpack('>H', d[i:i + 2]); i += 2
                else: k = d[i]; i += 1
                rows.append(d[i:i + k]); i += k
            if cur: chunks.append(('hex', bytes(cur))); cur = bytearray()
            chunks.append(('bits', hdr, dict(rowbytes=rowb, bounds=bounds, depth=depth, ctab=ctab,
                                             packed=packed), rows))
            continue
        if op == 0x11: i += 2 if v2 else 1
        elif op == 0x0C00: i += 24
        elif op in (0x00, 0x1E): pass
        elif op == 0xA0: i += 2
        elif op == 0xA1: i += 4 + struct.unpack('>H', d[i + 2:i + 4])[0]
        elif op in (0x1A, 0x1B): i += 6
        elif op == 0x01: i += struct.unpack('>H', d[i:i + 2])[0]
        elif op == 0xFF:
            cur += d[s:]; chunks.append(('hex', bytes(cur))); return chunks
        else: raise ValueError(f'PICT opcode {op:#x} at {s} not handled')
        cur += d[s:i]
    raise ValueError('PICT without end opcode')


def bits_info(hdr):
    v2 = hdr[0] == 0
    o = 2 if v2 else 1
    rb, = struct.unpack('>H', hdr[o:o + 2]); bounds = struct.unpack('>4h', hdr[o + 2:o + 10])
    depth = struct.unpack('>H', hdr[o + 28:o + 30])[0] if rb & 0x8000 else 1
    ctab = hdr[o + 46:-18] if rb & 0x8000 else None
    op = hdr[o - 1]
    return dict(rowbytes=rb & 0x3FFF, bounds=bounds, depth=depth, ctab=ctab, packed=op == 0x98 and rb & 0x3FFF >= 8)


def union(bands):
    t = min(b['bounds'][0] for b in bands); l = min(b['bounds'][1] for b in bands)
    bot = max(b['bounds'][2] for b in bands); r = max(b['bounds'][1] + b['rowbytes'] * 8 // b['depth'] for b in bands)
    return t, l, bot, r


def pict_export(d, png, txt, rid):
    chunks = pict_parse(d)
    bands = [c[2] for c in chunks if c[0] == 'bits']
    t, l, bot, r = union(bands)
    depth = bands[0]['depth']; assert all(b['depth'] == depth for b in bands)
    pal = clut_palette(bands[0]['ctab']) if bands[0]['ctab'] else None
    sheet = [[0] * (r - l) for _ in range(bot - t)]
    for c in chunks:
        if c[0] != 'bits': continue
        b = c[2]; w = b['rowbytes'] * 8 // depth
        for k, row in enumerate(c[3]):
            raw = unpackbits(row, b['rowbytes']) if b['packed'] else row
            y = b['bounds'][0] + k - t; x = b['bounds'][1] - l
            sheet[y][x:x + w] = unpack_row(raw, depth, w)
    make_image(sheet, depth, pal).save(png)
    prefer, clash = [], []
    if pal:          # colours that appear more than once in the table: which index an RGB pixel means
        used = {}
        for row in sheet:
            for v in row: used.setdefault(pal[v], set()).add(v)
        for c, ix in sorted(used.items(), key=lambda kv: min(kv[1])):
            if len(ix) > 1: clash.append(c)
            elif pal.index(c) != min(ix): prefer.append(min(ix))
    # pick the packer that reproduces most rows; keep the others verbatim
    packed = [(bi, k, c[3][k], unpackbits(c[3][k], c[2]['rowbytes']))
              for bi, c in enumerate(x for x in chunks if x[0] == 'bits') if c[2]['packed'] for k in range(len(c[3]))]
    miss = {e: [p for p in packed if packbits(p[3], e) != p[2]] for e in (False, True)}
    endpair = len(miss[True]) < len(miss[False])
    L = [f'; PICT {rid}: built by tools/rez.py from this recipe and {os.path.basename(png)}, which holds the pixels.',
         '; hex: bytes as they are (frame, opcodes). bits: a bitmap band, from its opcode up to its pixel data',
         ';   (rowBytes, bounds, [pixmap, colour table], srcRect, dstRect, mode); its rows come from the PNG.',
         '; pack: which PackBits packer made the packed rows; row: a packed row kept as it was.',
         f'pack {"endpair" if endpair else "plain"}']
    if prefer: L += ['; prefer: for an RGB PNG, these indices win over earlier entries of the same colour',
                     'prefer ' + ' '.join(map(str, prefer))]
    if clash: L.append('; keep the PNG indexed: the picture draws ' + ', '.join('#%02x%02x%02x' % c for c in clash) +
                       ' with two different indices, which an RGB PNG cannot tell apart')
    bi = 0
    for c in chunks:
        if c[0] == 'hex':
            for k in range(0, len(c[1]), 32): L.append('hex ' + c[1][k:k + 32].hex(' '))
            continue
        b = c[2]
        L.append(f'bits {c[1][:12].hex(" ")}'.ljust(52) + f'; band {bi}: rows {b["bounds"][0]}-{b["bounds"][2] - 1}, '
                 f'{b["rowbytes"]} bytes a row, {b["depth"]}-bit, {"packed" if b["packed"] else "not packed"}')
        rest = c[1][12:]
        for k in range(0, len(rest), 32): L.append('  ' + rest[k:k + 32].hex(' '))
        for p in miss[endpair]:
            if p[0] == bi: L.append(f'row {bi} {p[1]} {p[2].hex()}')
        bi += 1
    open(txt, 'w').write('\n'.join(L) + '\n')


def pict_build(png):
    txt = os.path.splitext(png)[0] + '.txt'
    chunks = []; endpair = False; keep = {}; prefer = []
    for line in open(txt):
        t = line.split(';', 1)[0].split()
        if not t: continue
        if t[0] == 'pack': endpair = {'plain': False, 'endpair': True}[t[1]]
        elif t[0] == 'prefer': prefer = [int(x) for x in t[1:]]
        elif t[0] == 'hex': chunks.append(['hex', bytearray.fromhex(''.join(t[1:]))])
        elif t[0] == 'bits': chunks.append(['bits', bytearray.fromhex(''.join(t[1:]))])
        elif t[0] == 'row': keep[int(t[1]), int(t[2])] = bytes.fromhex(t[3])
        elif chunks and chunks[-1][0] == 'bits' and line.startswith('  '): chunks[-1][1] += bytes.fromhex(''.join(t))
        else: raise ValueError(f'{txt}: unknown line {line.strip()}')
    bands = [bits_info(bytes(c[1])) for c in chunks if c[0] == 'bits']
    t, l, bot, r = union(bands)
    depth = bands[0]['depth']
    pal = clut_palette(bands[0]['ctab']) if bands[0]['ctab'] else None
    img = Image.open(png)
    if img.size != (r - l, bot - t): raise ValueError(f'{png}: must be {r - l}x{bot - t}, the size of the bands')
    rows = indices(img, depth, pal, prefer)
    out = bytearray(b'\0\0'); bi = 0
    for c in chunks:
        if c[0] == 'hex': out += c[1]; continue
        b = bands[bi]; out += c[1]; w = b['rowbytes'] * 8 // depth
        for k in range(b['bounds'][2] - b['bounds'][0]):
            y = b['bounds'][0] + k - t; x = b['bounds'][1] - l
            raw = pack_row(rows[y][x:x + w], depth)
            if not b['packed']: out += raw; continue
            pk = keep.get((bi, k))
            if pk is None or unpackbits(pk, b['rowbytes']) != raw: pk = packbits(raw, endpair)
            out += (struct.pack('>H', len(pk)) if b['rowbytes'] > 250 else bytes([len(pk)])) + pk
        bi += 1
    out[0:2] = struct.pack('>H', len(out) & 0xFFFF)
    return bytes(out)


if __name__ == '__main__':
    a = sys.argv
    if len(a) > 2 and a[1] == 'export' and a[2] == 'PICT':
        pict_export(open(a[3], 'rb').read(), a[4], os.path.splitext(a[4])[0] + '.txt', a[5] if len(a) > 5 else '?')
    elif len(a) > 2 and a[1] == 'export' and a[2] == 'maps':
        pal = clut_palette(open(a[8], 'rb').read()) if len(a) > 8 else None
        maps_to_png(open(a[3], 'rb').read(), int(a[5]), int(a[6]), int(a[7]), pal)[0].save(a[4])
    else:
        sys.exit(__doc__)
