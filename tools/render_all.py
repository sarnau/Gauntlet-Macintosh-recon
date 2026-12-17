#!/usr/bin/env python3
"""Render every named 'maps' resource of both builds into images/. Run from the Gauntlet folder."""
import os, sys, re, struct
sys.path.insert(0, os.path.dirname(__file__))
from rsrc import macbinary, resources
from render import bw
from render_color import render
os.makedirs('images/bw', exist_ok=True); os.makedirs('images/color', exist_ok=True)
def geom(name):
    if re.match(r'(Floor|Wall)', name): return 24, 24
    if name in ('Title',): return 512, 342
    if 'Pointer' in name: return 16, 16
    if name in ('SymbolMaps','NumberMaps'): return 8, 10
    return 32, 32
for src, color in (('macbinary/disk1/Gauntlet.bin', False), ('macbinary/disk2/Gauntlet_(Color).bin', True)):
    for rt, rid, rn, attr, rd in resources(macbinary(src)[4]):
        if rt != 'maps': continue
        tmp = os.path.join('images', '_tmp.bin')
        open(tmp, 'wb').write(rd)
        if color:
            w, h = (16, 16) if re.search(r'(Elf|Val|War|Wiz|Ghost|Grunt|Sorcr|Death|Lobbr|Demon)', rn) else (24, 24) if re.match(r'(Floor|Wall|Extra)', rn) else (16, 16)
            render(tmp, w, h, f'images/color/{rn}.png', 'resources/d2_Gauntlet_(Color)/CLUT_1000.bin')
        else:
            w, h = geom(rn)
            if rn == 'Title': bw(tmp, 64, f'images/bw/{rn}.png', scale=1)
            elif rn == 'MazeMaps': bw(tmp, 3, f'images/bw/{rn}.png', colsplit=24)
            else: bw(tmp, w // 8, f'images/bw/{rn}.png', colsplit=h)
        print(src.split('/')[1], rn, len(rd))
    os.remove(tmp)
