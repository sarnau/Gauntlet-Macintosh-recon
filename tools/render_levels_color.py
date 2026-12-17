#!/usr/bin/env python3
"""Render all 127 levels with the Color build's graphics into images/levels_color/level_NNN.png.
Uses the shared decoder in render_levels.py. Color tiles are 24x24 at 4 bits per pixel (CLUT 1000);
the tile bank is Floor n (22) + Wall n (19) + ExtraMaps (6). Sprites are 16x16 and pixel-doubled to
32x32 like the game does at load time; colour 7 is transparent. Run from the Gauntlet folder:
    python3 tools/render_levels_color.py [level ...]"""
import os, sys
import numpy as np
from PIL import Image
sys.path.insert(0, os.path.dirname(__file__))
argv, sys.argv = sys.argv[1:], sys.argv[:1]
import render_levels as rl
from render_color import clut

CR = 'resources/d2_Gauntlet_(Color)/'
PAL = clut(CR + 'CLUT_1000.bin')
CFLOORS = [19310, 21358, 22011, 23489, 16546, 15754, 10412, 7561]
CWALLS = [17634, 31111, 5123, 12406, 2605, 12210]
CMON = {'ghost': 27864, 'grunt': 8431, 'demon': 10950, 'lobber': 5751, 'sorcerer': 7197, 'death': 16745, 'elf': 20103}

def c4(rid, w, h):
    d = np.frombuffer(open(CR + f'maps_{rid}.bin', 'rb').read(), np.uint8)
    px = np.stack([d >> 4, d & 15], 1).reshape(-1)
    return px[:len(px) // (w * h) * w * h].reshape(-1, h, w)

EXTRA = list(c4(21394, 24, 24))
OBJ = [f.repeat(2, 0).repeat(2, 1) for f in c4(18827, 16, 16)]
MON = {k: c4(v, 16, 16)[4].repeat(2, 0).repeat(2, 1) for k, v in CMON.items()}

def sprite(code):
    """Same frame choice as render_levels.obj_sprite, returning a 32x32 colour-index array."""
    if code in rl.OBJFRAME: return OBJ[rl.OBJFRAME[code]]
    if 32 <= code <= 46: return OBJ[16 + (code - 32) % 3 if code < 35 else 19 + (code - 32) % 3]
    for base, k in ((64, 'ghost'), (72, 'grunt'), (80, 'demon'), (88, 'lobber'), (96, 'sorcerer'), (104, 'death')):
        if base <= code <= base + 2: return MON[k]
    if code == 63: return MON['elf']
    return None

def render(n, out):
    bank = list(c4(CFLOORS[(n - 1) % 8], 24, 24)) + list(c4(CWALLS[((n - 1) // 4) % 6], 24, 24)) + EXTRA
    g, objs = rl.decode(rl.LV[(n - 1) * 512: n * 512])
    img = np.zeros((32 * 24 + 8, 32 * 24 + 8), np.uint8)
    for r in range(32):
        for c in range(32):
            img[r * 24:r * 24 + 24, c * 24:c * 24 + 24] = rl.tile_for(g[r][c], bank)
    for r, c, code in objs:
        s = sprite(code)
        if s is None: continue
        reg = img[r * 24:r * 24 + 32, c * 24:c * 24 + 32]; h, w = reg.shape
        reg[:] = np.where(s[:h, :w] == 7, reg, s[:h, :w])
    Image.fromarray(rl.with_wrap(PAL[img[:768, :768]])).save(out)

if __name__ == '__main__':
    os.makedirs('images/levels_color', exist_ok=True)
    for n in [int(a) for a in argv] or range(1, 128):
        render(n, f'images/levels_color/level_{n:03d}.png')
