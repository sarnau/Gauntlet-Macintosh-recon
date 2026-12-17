#!/usr/bin/env python3
"""Build sprites/index.html: every hero, monster, shot and object frame of Gauntlet (Mac), in both builds,
animated in the 8 directions the game uses. Run from the Gauntlet folder:
    python3 tools/build_sprites.py

Frame order, from the table setup in CODE 2 ($0000-$0F00):
  * Directions are 4-bit masks (1 up, 2 left, 4 down, 8 right). A sheet stores one frame per mask in the
    order 1, 2, 3, 4, 6, 8, 9, 12 (up, left, up-left, down, down-left, right, up-right, down-right).
  * Heroes: 4 rows of 8 (frames f0..f3). The 7 animation slots point at f0 f1 f2 f1 f0 f2 f3; walking steps
    the slot (slot+1) mod 4, so the walk cycle is f0 f1 f2 f1. Slot 6 (f3) is only used going down an exit.
  * Monsters: 3 rows of 8 (f0..f2), same walk cycle.
  * Shots: 7 types x 8 directions."""
import os, sys, io, json, base64
import numpy as np
from PIL import Image
sys.path.insert(0, os.path.dirname(__file__))
from rsrc import macbinary, resources
from render_color import clut

def png_uri(rgba):
    b = io.BytesIO(); Image.fromarray(rgba, 'RGBA').save(b, 'PNG', optimize=True)
    return 'data:image/png;base64,' + base64.b64encode(b.getvalue()).decode()

def maps(path):
    return {rn: rd for rt, rid, rn, attr, rd in resources(macbinary(path)[4]) if rt == 'maps'}

BW = maps('macbinary/disk1/Gauntlet.bin')
CO = maps('macbinary/disk2/Gauntlet_(Color).bin')
PAL = clut('resources/d2_Gauntlet_(Color)/CLUT_1000.bin')

def bw_frames(name):
    """32x32 1-bit frames with the matching Shd mask (mask bit 1 = transparent), black ink on white."""
    pic = np.unpackbits(np.frombuffer(BW[name + 'PicMaps'], np.uint8)).reshape(-1, 32, 32)
    shd = np.unpackbits(np.frombuffer(BW[name + 'ShdMaps'], np.uint8)).reshape(-1, 32, 32)
    a = np.zeros(pic.shape + (4,), np.uint8)
    a[..., :3] = np.where(pic == 1, 0, 255)[..., None]
    a[..., 3] = np.where(shd == 0, 255, 0)
    return a

def co_frames(name):
    """16x16 4-bit frames, pixel-doubled to 32x32 as the game does; colour 7 is transparent."""
    d = np.frombuffer(CO[name + 'PicMaps'], np.uint8)
    px = np.stack([d >> 4, d & 15], 1).reshape(-1, 16, 16).repeat(2, 1).repeat(2, 2)
    a = np.zeros(px.shape + (4,), np.uint8)
    a[..., :3] = PAL[px]; a[..., 3] = np.where(px == 7, 0, 255)
    return a

def strip(frames):
    return png_uri(np.concatenate(list(frames), axis=1))

HEROES = [('Warrior', 'War'), ('Valkyrie', 'Val'), ('Wizard', 'Wiz'), ('Elf', 'Elf')]
MONSTERS = [('Ghost', 'Ghost'), ('Grunt', 'Grunt'), ('Demon', 'Demon'), ('Lobber', 'Lobbr'), ('Sorcerer', 'Sorcr'), ('Death', 'Death')]
# Named by shape; the four hero shots match the per-class shot sounds (arrow, sword, axe, fireball).
SHOTS = ['Arrow (Elf)', 'Sword (Valkyrie)', 'Axe (Warrior)', 'Fireball (Wizard)', 'Fireball (monster)', 'Rock (Lobber)', 'Spark']

data = {}
for build, fr in (('color', co_frames), ('bw', bw_frames)):
    sheets = []
    for label, key in HEROES:
        f = fr(key); sheets.append({'name': label, 'kind': 'hero', 'rows': 4, 'img': strip(f[:32])})
    for label, key in MONSTERS:
        f = fr(key); sheets.append({'name': label, 'kind': 'monster', 'rows': 3, 'img': strip(f[:24])})
    shots = fr('Shot')
    for i, label in enumerate(SHOTS):
        sheets.append({'name': label, 'kind': 'shot', 'rows': 1, 'img': strip(shots[i * 8:i * 8 + 8])})
    obj = fr('Obj')
    sheets.append({'name': 'Objects', 'kind': 'objects', 'rows': 0, 'n': len(obj), 'img': strip(obj)})
    data[build] = sheets

tpl = open(os.path.join(os.path.dirname(__file__), 'sprites_template.html')).read()
os.makedirs('sprites', exist_ok=True)
out = tpl.replace('/*__DATA__*/null', json.dumps(data, separators=(',', ':')))
open('sprites/index.html', 'w').write(out)
print('sprites/index.html', len(out) // 1024, 'KB')
