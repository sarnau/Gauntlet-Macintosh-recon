#!/usr/bin/env python3
"""Build map_viewer.html: an interactive browser for all 127 Gauntlet (Mac) levels.
Reuses the decoder in render_levels.py (which follows CODE 9 as read in Ghidra) and embeds
the B&W tiles and sprites as PNG atlases. Run from the Gauntlet folder:
    python3 tools/build_viewer.py"""
import os, sys, io, json, base64
import numpy as np
from PIL import Image
sys.path.insert(0, os.path.dirname(__file__))
sys.argv = sys.argv[:1]
import render_levels as rl

def png_uri(rgba):
    b = io.BytesIO(); Image.fromarray(rgba, 'RGBA').save(b, 'PNG', optimize=True)
    return 'data:image/png;base64,' + base64.b64encode(b.getvalue()).decode()

def ink(bits, mask=None):
    """1-bit tile -> RGBA, black ink on white like the Mac screen; mask bit 0 = opaque."""
    h, w = bits.shape
    a = np.zeros((h, w, 4), np.uint8)
    v = np.where(bits == 1, 0, 255).astype(np.uint8)
    a[..., 0] = a[..., 1] = a[..., 2] = v
    a[..., 3] = 255 if mask is None else np.where(mask == 0, 255, 0)
    return a

def atlases():
    """The tile and sprite sheets of both builds as PNG data URIs (also used by build_editor.py)."""
    # Tile atlas: row 0 = MazeMaps (47), rows 1-8 = Floor sets (22 each), rows 9-14 = Wall sets (19 each)
    maze = rl.tiles(bytes(rl.maze), 24, 24)
    floors = [rl.tiles(rl.S.BW['maps', i], 24, 24) for i in rl.FLOORS]
    walls = [rl.tiles(rl.S.BW['maps', i], 24, 24) for i in rl.WALLS]
    rows = [maze] + floors + walls
    W = max(len(r) for r in rows)
    atlas = np.zeros((24 * len(rows), 24 * W, 4), np.uint8)
    for y, row in enumerate(rows):
        for x, t in enumerate(row):
            atlas[y * 24:y * 24 + 24, x * 24:x * 24 + 24] = ink(t)

    # Sprite atlas: 22 object frames, then one frame (facing down) for each monster and the elf (player start)
    spr = [ink(rl.OBJ[i], rl.OBJM[i]) for i in range(len(rl.OBJ))]
    MONS = ['ghost', 'grunt', 'demon', 'lobber', 'sorcerer', 'death', 'elf']
    for k in MONS:
        spr.append(ink(rl.MON[k][0][4], rl.MON[k][1][4]))
    satlas = np.concatenate(spr, axis=1)

    # Color build: 4 bits per pixel with CLUT 1000. Tiles are 24x24; sprites are 16x16 and the game
    # pixel-doubles them to 32x32 at load time (its blitter draws 32 rows and skips $77 bytes, so colour 7 is transparent).
    sys.path.insert(0, os.path.dirname(__file__))
    from render_color import clut
    PAL = clut(rl.S.COLOR['CLUT', 1000])
    def c4(rid, w, h):
        d = np.frombuffer(rl.S.COLOR['maps', rid], np.uint8)
        px = np.stack([d >> 4, d & 15], 1).reshape(-1)
        return px[:len(px) // (w * h) * w * h].reshape(-1, h, w)
    def crgba(idx, transparent=False):
        a = np.zeros(idx.shape + (4,), np.uint8)
        a[..., :3] = PAL[idx]; a[..., 3] = np.where(transparent & (idx == 7), 0, 255)
        return a
    CFLOORS = [19310, 21358, 22011, 23489, 16546, 15754, 10412, 7561]
    CWALLS = [17634, 31111, 5123, 12406, 2605, 12210]
    cextra = c4(21394, 24, 24)
    crows = [[None] * 41 + list(cextra)] + [c4(i, 24, 24) for i in CFLOORS] + [c4(i, 24, 24) for i in CWALLS]
    catlas = np.zeros((24 * len(crows), 24 * W, 4), np.uint8)
    for y, row in enumerate(crows):
        for x, t in enumerate(row):
            if t is not None: catlas[y * 24:y * 24 + 24, x * 24:x * 24 + 24] = crgba(t)
    CMON = {'ghost': 27864, 'grunt': 8431, 'demon': 10950, 'lobber': 5751, 'sorcerer': 7197, 'death': 16745, 'elf': 20103}
    cobj = c4(18827, 16, 16)
    cspr = [crgba(f, True) for f in cobj] + [crgba(c4(CMON[k], 16, 16)[4], True) for k in MONS]
    csatlas = np.concatenate([s.repeat(2, 0).repeat(2, 1) for s in cspr], axis=1)
    return {'tiles': png_uri(atlas), 'sprites': png_uri(satlas), 'nObj': len(rl.OBJ),
            'ctiles': png_uri(catlas), 'csprites': png_uri(csatlas), 'floorN': len(floors[0]), 'wallN': len(walls[0])}


if __name__ == '__main__':
    # A few of the game's sounds (sounds/*.wav, exported from Gauntlet.snds), picked by resource name
    sounds = {}
    for f in sorted(os.listdir('sounds')):
        name = f.split('_', 1)[1][:-4]
        if name in ('Chest', 'Food', 'key', 'Door', 'Exit', 'Transporter', 'Ghost', 'Lobber', 'Death', 'Welcome'):
            sounds[name] = 'data:audio/wav;base64,' + base64.b64encode(open('sounds/' + f, 'rb').read()).decode()

    levels = []
    for n in range(1, 128):
        rec = rl.LV[(n - 1) * 512:n * 512]
        g, objs = rl.decode(rec, raw=True)  # the page mirrors and auto-tiles, as LoadLevel does
        cells = bytes(v for row in g for v in row)
        ob = bytes(v for o in objs for v in o)
        levels.append([base64.b64encode(cells).decode(), base64.b64encode(ob).decode()])

    A = atlases()
    data = {k: A[k] for k in ('tiles', 'sprites', 'nObj', 'ctiles', 'csprites')}
    data.update(sounds=sounds, floorN=A['floorN'], wallN=A['wallN'], levels=levels)
    tpl = open(os.path.join(os.path.dirname(__file__), 'viewer_template.html')).read()
    out = tpl.replace('/*__DATA__*/null', json.dumps(data, separators=(',', ':')))
    open('map_viewer.html', 'w').write(out)
    print('map_viewer.html', len(out), 'bytes')
