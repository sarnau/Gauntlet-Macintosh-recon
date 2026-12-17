#!/usr/bin/env python3
"""Render Gauntlet (Mac) Level Data records with the B&W tiles, following CODE 9 as read in Ghidra:
  wall bytecode (seg9_004e8/00076/002da), objects (seg9_00ef4/007d0),
  wall/door auto-tiling (seg9_010a4), 11..21 connector auto-tiling (seg9_01284),
  cell->tile pointer table (seg2_00004 @0x20180..0x20232).
Usage: render_levels.py [record ...]   (default: all 127) -> images/levels/level_NNN.png"""
import os, sys, numpy as np
from PIL import Image
sys.path.insert(0, os.path.dirname(__file__))
R = 'resources/d1_Gauntlet/'
LV = open('resources/d1_Level_Data/_datafork', 'rb').read()
def tiles(data, w, h):
    a = np.unpackbits(np.frombuffer(data, np.uint8)).reshape(-1, h, w)
    return a
maze = bytearray(open(R + 'maps_1807.bin', 'rb').read())
FLOORS = [25357, 10923, 31407, 21885, 6003, 13488, 23197, 4954]
WALLS = [21887, 5792, 12652, 16113, 31692, 26999]
OBJ = tiles(open(R + 'maps_90.bin', 'rb').read(), 32, 32); OBJM = tiles(open(R + 'maps_29250.bin', 'rb').read(), 32, 32)
MON = {k: (tiles(open(R + f'maps_{p}.bin', 'rb').read(), 32, 32), tiles(open(R + f'maps_{s}.bin', 'rb').read(), 32, 32))
       for k, p, s in (('ghost', 18889, 24085), ('grunt', 468, 22541), ('demon', 3810, 29631), ('lobber', 1691, 2340),
                       ('sorcerer', 8549, 6712), ('death', 31949, 32415), ('elf', 28860, 23514))}
DIRS = [(0, -1), (1, -1), (1, 0), (1, 1), (0, 1), (-1, 1), (-1, 0), (-1, -1)]
PEN = {1: 57, 2: 12, 4: 16, 5: 41, 6: 41, 7: 22}

def decode(rec, raw=False):
    """raw=True stops before auto-tiling: that is the state the game mirrors for levels above 7."""
    g = [[0] * 32 for _ in range(32)]; objs = []
    N = rec[3]; end = N + 4; x = y = 0; pen = 0; i = 4
    hi = lambda v: v & 0xE0
    def put(cx, cy):
        if pen in PEN: g[cy][cx] = PEN[pen]
    while i < end:
        a, b, c, d = (rec[i:i + 4] + b'\0\0\0\0')[:4]; rem = end - i
        if rem == 1: pair = False
        elif rem == 2: pair = hi(a) == hi(b)
        elif rem == 3: pair = hi(a) == hi(b) and hi(a) != hi(c)
        else: pair = (hi(a) == hi(b) == hi(c) == hi(d)) or (hi(a) == hi(b) and hi(a) != hi(c))
        if pair:
            # WallStream_Goto: the game's map is column-major (index = y + 32*x); the pen byte holds x
            x, y, pen = a & 31, b & 31, a >> 5; put(x, y); i += 2
        else:
            dx, dy = DIRS[a >> 5]
            for _ in range((a & 31) + 1):
                y = (y + dy) % 32; x = (x + dx) % 32; put(x, y)
            i += 1
    start = rec[0] + (256 if rec[2] & 0x80 else 0)
    i = end; r = cc = 0
    def place(code):
        nonlocal r, cc
        g[r][cc] = 0  # PlaceObjectCode clears the cell first, so objects knock out walls under them
        if code == 47: g[r][cc] = 8
        elif code == 48: g[r][cc] = 60
        elif code == 51: g[r][cc] = 40
        elif 54 <= code <= 56: g[r][cc] = code + 3
        elif code:
            objs.append((r, cc, code))
        cc = (cc + 1) % 32
        if cc == 0: r = (r + 1) % 32
    while True:  # repeat ... until i >= start: the last command may read one byte past start (8 levels do)
        a = rec[i]; b = rec[i + 1] if i + 1 < len(rec) else 0
        if a & 0x80:
            p = r * 32 + cc + (a & 0x7f) + 1; cc = p % 32; r = (p // 32) % 32; i += 1
        elif b & 0x80 or b >= 19: place(a); i += 1
        else:
            for _ in range(b + 2): place(a)
            i += 2
        if i >= start: break
    # borders (LoadLevel $9180C): top row always wall; left column (rows 1-31) unless byte 1 bit 7.
    # Each border cell also overwrites the cell's 3x3 block of the collision grid, which removes any item or
    # generator placed there; a monster (SpawnMonster) keeps its record. Only levels 45, 70, 82 and 94 (row 0,
    # from a run that wraps past the last cell) and 117 (two ghosts in row 0) have objects under a border.
    for cc in range(32): g[0][cc] = 22
    left = not rec[1] & 0x80
    if left:
        for r in range(1, 32): g[r][0] = 22
    objs = [o for o in objs if not (o[0] == 0 or (left and o[1] == 0)) or 64 <= o[2] <= 104]
    if raw: return g, objs
    # wall/door auto-tiling (AutoTileWallsDoors $910A4): 1=up 2=left 4=down 8=right
    isw = lambda v: 22 <= v <= 37 or 41 <= v <= 56
    for rr in range(32):
        for c2 in range(32):
            if isw(g[rr][c2]):
                if isw(g[(rr - 1) % 32][c2]): g[rr][c2] += 1; g[(rr - 1) % 32][c2] += 4
                if isw(g[rr][(c2 - 1) % 32]): g[rr][c2] += 2; g[rr][(c2 - 1) % 32] += 8
    # floor shadows (LoadLevel -> $815D6): a floor cell 0..7 becomes 1*left + 2*down-left + 4*down,
    # counting walls and doors (22..56) after auto-tiling
    isd = lambda v: 22 <= v <= 56
    for rr in range(32):
        for c2 in range(32):
            if 0 <= g[rr][c2] <= 7:
                g[rr][c2] = isd(g[rr][(c2 - 1) % 32]) + 2 * isd(g[(rr + 1) % 32][(c2 - 1) % 32]) + 4 * isd(g[(rr + 1) % 32][c2])
    # 11..21 connectors (seg9_01284)
    isc = lambda v: 11 <= v <= 21
    M = {1: 12, 4: 12, 5: 12, 2: 16, 8: 16, 10: 16, 3: 11, 6: 13, 7: 14, 9: 15, 11: 17, 12: 18, 13: 19, 14: 20}
    snap = [row[:] for row in g]
    for rr in range(32):
        for c2 in range(32):
            if isc(snap[rr][c2]):
                m = isc(g[(rr - 1) % 32][c2]) + 2 * isc(g[rr][(c2 - 1) % 32]) + 4 * isc(g[(rr + 1) % 32][c2]) + 8 * isc(g[rr][(c2 + 1) % 32])
                if m in M: g[rr][c2] = M[m]
    return g, objs

def with_wrap(px):
    """The map wraps in both directions (the game draws and collides modulo 32 cells), so the top row
    and left column are also the bottom and right border. Add them once more, dimmed, below and right."""
    pad = ((0, 24), (0, 24)) + ((0, 0),) * (px.ndim - 2)
    out = np.pad(px, pad, mode='wrap').astype(np.uint16)
    out[768:] = out[768:] // 2 + 64; out[:768, 768:] = out[:768, 768:] // 2 + 64
    return out.astype(np.uint8)

def tile_for(cell, bank):
    if cell <= 40: return bank[cell]
    if cell <= 56: return bank[22 + cell - 41]
    if cell <= 62: return bank[40 + cell - 56]
    return bank[0]

OBJFRAME = {19: 0, 20: 3, 21: 5, 22: 9, 23: 10, 24: 15, 31: 6}
def obj_sprite(code):
    if code in OBJFRAME: return OBJ[OBJFRAME[code]], OBJM[OBJFRAME[code]]
    if 32 <= code <= 46:
        f = 16 + (code - 32) % 3 if code < 35 else 19 + (code - 32) % 3
        return OBJ[f], OBJM[f]
    for base, k in ((64, 'ghost'), (72, 'grunt'), (80, 'demon'), (88, 'lobber'), (96, 'sorcerer'), (104, 'death')):
        if base <= code <= base + 2: return MON[k][0][4], MON[k][1][4]
    if code == 63: return MON['elf'][0][4], MON['elf'][1][4]
    return None

def render(n, out):
    rec = LV[(n - 1) * 512: n * 512]
    bank = bytearray(maze)
    fl = open(R + f'maps_{FLOORS[(n - 1) % 8]}.bin', 'rb').read(); wl = open(R + f'maps_{WALLS[((n - 1) // 4) % 6]}.bin', 'rb').read()
    bank[0:len(fl)] = fl; bank[22 * 72:22 * 72 + len(wl)] = wl
    T = tiles(bytes(bank), 24, 24)
    g, objs = decode(rec)
    img = np.zeros((32 * 24 + 8, 32 * 24 + 8), np.uint8)
    for rr in range(32):
        for c2 in range(32):
            img[rr * 24:rr * 24 + 24, c2 * 24:c2 * 24 + 24] = tile_for(g[rr][c2], T)
    unknown = 0
    for rr, c2, code in objs:
        if code == 49: continue  # not handled by the game (PlaceObjectCode just leaves floor)
        s = obj_sprite(code)
        if s is None: unknown += 1; continue
        pic, mask = s; y0, x0 = rr * 24, c2 * 24
        reg = img[y0:y0 + 32, x0:x0 + 32]; h, w = reg.shape
        reg[:] = np.where(mask[:h, :w] == 0, pic[:h, :w], reg)
    Image.fromarray(with_wrap(((1 - img[:768, :768]) * 255).astype(np.uint8))).save(out)
    return unknown

if __name__ == '__main__':
    os.makedirs('images/levels', exist_ok=True)
    recs = [int(a) for a in sys.argv[1:]] or range(1, len(LV) // 512 + 1)
    for n in recs:
        u = render(n, f'images/levels/level_{n:03d}.png')
        if u: print(n, 'unknown objects', u)
