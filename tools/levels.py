#!/usr/bin/env python3
"""Gauntlet (Mac) `Level Data` <-> data/levels.txt, byte for byte.

  levels.py decode Level_Data.bin levels.txt     binary -> text
  levels.py encode levels.txt Level_Data.bin     text -> binary
  levels.py check  levels.txt Level_Data.bin     encode and compare

The file is 127 records of 512 bytes. Each record is (CODE 9, LoadLevel and its two stream decoders):
  byte 0      end of the object stream (+256 if byte 2 bit 7)
  byte 1      bit 7 set: no left border wall. Bits 0-6 are never read.
  byte 2      bit 7: see byte 0. Bits 0-6 are never read.
  byte 3      N, the length of the wall stream
  4..N+3      wall stream (DecodeWallStream)
  N+4..end-1  object stream (DecodeObjectStream)
  end..511    never read: leftover memory from the editor that saved the file

The text holds the streams as commands, so a record is rebuilt from them exactly; the header bytes 0, 3 and the
bit 7 of byte 2 are worked out from the commands. The decoder here follows the game, not a reading of the format:
the encoder decodes what it wrote and refuses a level whose bytes the game would read differently from the text
(for example a single `put` followed by a byte below 19 would become a run).
"""
import re, sys

PENS = ['none', 'exit', 'conn2', 'none3', 'conn4', 'door5', 'door6', 'wall']
DIRS = ['n', 'ne', 'e', 'se', 's', 'sw', 'w', 'nw']      # step byte bits 5-7, via the StuffHex table 1,9,8,C,4,6,2,3
DXY = [(0, -1), (1, -1), (1, 0), (1, 1), (0, 1), (-1, 1), (-1, 0), (-1, -1)]
PENCH = {1: 'E', 2: '%', 4: '=', 5: 'D', 6: 'D', 7: '#'}
MONSTERS = {64: 'ghost', 72: 'grunt', 80: 'demon', 88: 'lobber', 96: 'sorcerer'}
GENS = {32: 'ghost', 35: 'grunt', 38: 'demon', 41: 'lobber', 44: 'sorcerer'}


def objname(c):
    fixed = {0: 'floor', 19: 'treasure', 20: 'food', 21: 'food', 22: 'potion', 23: 'potion', 24: 'amulet', 31: 'key',
             47: 'trap', 48: 'transporter', 49: 'nothing (not handled)', 51: 'breakable wall', 54: 'exit',
             55: 'exit to 4', 56: 'exit to 8', 63: 'player start', 104: 'Death'}
    if c in fixed: return fixed[c]
    for b, n in GENS.items():
        if b <= c <= b + 2: return f'{n} generator, strength {c - b + 1}'
    for b, n in MONSTERS.items():
        if b <= c <= b + 2: return f'{n}, strength {c - b + 1}'
    return 'not handled'


def objch(c):
    ch = {0: ' ', 19: 'T', 20: 'F', 21: 'f', 22: 'P', 23: 'P', 24: 'A', 31: 'K', 47: '^', 48: '<', 51: '(', 54: 'X',
          55: '4', 56: '8', 63: '@', 104: 'Z'}
    if c in ch: return ch[c]
    if 32 <= c <= 46: return 'G'
    if 64 <= c <= 98: return 'm'
    return '?'


def walls(rec):
    """DecodeWallStream: [('goto', x, y, pen) | ('step', dir, cells)]."""
    out, n, i = [], rec[3] + 4, 4
    hi = lambda k: rec[k] & 0xE0 if k < len(rec) else 0
    while i < n:
        b1, rem = rec[i], n - i
        if rem == 1: pair = False
        elif rem == 2: pair = hi(i) == hi(i + 1)
        elif rem == 3: pair = hi(i) == hi(i + 1) and hi(i) != hi(i + 2)
        else: pair = (hi(i) == hi(i + 1) == hi(i + 2) == hi(i + 3)) or (hi(i) == hi(i + 1) and hi(i) != hi(i + 2))
        if pair:
            out.append(('goto', b1 & 31, rec[i + 1] & 31, b1 >> 5)); i += 2
        else:
            out.append(('step', b1 >> 5, (b1 & 31) + 1)); i += 1
    return out


def objects(rec):
    """DecodeObjectStream: [('put', code, count) | ('skip', cells)], and the position it stopped at."""
    out, i = [], rec[3] + 4
    last = rec[0] + (256 if rec[2] & 0x80 else 0)
    while True:                                       # repeat ... until i >= last
        code, nxt = rec[i], rec[i + 1] if i + 1 < len(rec) else 0
        if code & 0x80: out.append(('skip', (code & 0x7F) + 1)); i += 1
        elif nxt & 0x80 or nxt >= 19: out.append(('put', code, 1)); i += 1
        else: out.append(('put', code, nxt + 2)); i += 2
        if i >= last: return out, i, last


def grid(rec, wcmds, ocmds):
    g = [[' '] * 32 for _ in range(32)]
    x = y = pen = 0
    for c in wcmds:
        if c[0] == 'goto':
            x, y, pen = c[1:]
            if pen in PENCH: g[y][x] = PENCH[pen]
        else:
            for _ in range(c[2]):
                x, y = (x + DXY[c[1]][0]) % 32, (y + DXY[c[1]][1]) % 32
                if pen in PENCH: g[y][x] = PENCH[pen]
    p = 0
    for c in ocmds:
        if c[0] == 'skip': p += c[1]; continue
        for _ in range(c[2]):
            g[(p // 32) % 32][p % 32] = objch(c[1]); p += 1
    g[0] = ['#'] * 32
    if not rec[1] & 0x80:
        for r in range(1, 32): g[r][0] = '#'
    return [''.join(r) for r in g]


def decode(data):
    assert len(data) % 512 == 0
    L = [HEADER]
    for n in range(len(data) // 512):
        rec = data[n * 512:(n + 1) * 512]
        w = walls(rec)
        o, end, last = objects(rec)
        look = f'floor set {n % 8 + 1}, wall set {(n // 4) % 6 + 1}' + (', treasure room' if n >= 117 else '')
        L += ['', f'level {n + 1}    ; {look}']
        L.append('left-wall no' if rec[1] & 0x80 else 'left-wall yes')
        if rec[1] & 0x7F or rec[2] & 0x7F: L.append(f'spare ${rec[1] & 0x7F:02X} ${rec[2] & 0x7F:02X}')
        L.append('walls')
        x = y = 0
        for c in w:
            if c[0] == 'goto':
                L.append(f'  goto {c[1]} {c[2]} {PENS[c[3]]}'); x, y = c[1], c[2]
            else:
                x, y = (x + DXY[c[1]][0] * c[2]) % 32, (y + DXY[c[1]][1] * c[2]) % 32
                L.append(f'  step {DIRS[c[1]]} {c[2]}'.ljust(24) + f'; to {x},{y}')
        L.append('objects' + (f'    end {last}    ; the header ends the stream {end - last} byte(s) early, '
                              'but the game reads the last command whole' if end != last else ''))
        p = 0
        for c in o:
            if c[0] == 'skip':
                p += c[1]; L.append(f'  skip {c[1]}'.ljust(24) + f'; to {p % 32},{(p // 32) % 32}')
            else:
                s = f'  put {c[1]}' + (f' *{c[2]}' if c[2] > 1 else '')
                L.append(s.ljust(24) + f'; {p % 32},{(p // 32) % 32} {objname(c[1])}'); p += c[2]
        tail = rec[max(end, last):].rstrip(b'\0')
        if tail:
            L.append(f'tail    ; {len(tail)} bytes the game never reads, then zeros to 512')
            L += ['  ' + tail[k:k + 32].hex(' ') for k in range(0, len(tail), 32)]
        L += [';  ' + r for r in grid(rec, w, o)]
    return '\n'.join(L) + '\n'


def encode(text):
    recs, cur, sect = [], None, None

    def fail(msg): sys.exit(f'levels.txt line {ln}: {msg}')
    for ln, line in enumerate(text.splitlines(), 1):
        t = line.split(';', 1)[0].split()
        if not t: continue
        k = t[0]
        if k == 'level':
            if int(t[1]) != len(recs) + 1: fail(f'expected level {len(recs) + 1}')
            cur = dict(end=None, left=None, spare=(0, 0), walls=[], objects=[], tail=bytearray(), line=ln); recs.append(cur)
            sect = None
        elif cur is None: fail('text before the first level')
        elif k == 'left-wall': cur['left'] = {'yes': True, 'no': False}.get(t[1]) if len(t) == 2 else None
        elif k == 'spare': cur['spare'] = (int(t[1].lstrip('$'), 16), int(t[2].lstrip('$'), 16))
        elif k in ('walls', 'objects', 'tail'):
            sect = k
            if k == 'objects' and len(t) == 3 and t[1] == 'end': cur['end'] = int(t[2])
        elif sect == 'walls' and k == 'goto':
            x, y, pen = int(t[1]), int(t[2]), t[3]
            if not (0 <= x < 32 and 0 <= y < 32) or pen not in PENS: fail('goto x y pen: x, y 0..31, pen ' + ' '.join(PENS))
            cur['walls'].append(('goto', x, y, PENS.index(pen)))
        elif sect == 'walls' and k == 'step':
            if t[1] not in DIRS or not 1 <= int(t[2]) <= 32: fail('step dir cells: dir ' + ' '.join(DIRS) + ', cells 1..32')
            cur['walls'].append(('step', DIRS.index(t[1]), int(t[2])))
        elif sect == 'objects' and k == 'put':
            code, cnt = int(t[1]), int(t[2].lstrip('*')) if len(t) > 2 else 1
            if not 0 <= code < 128 or not 1 <= cnt <= 20: fail('put code [*count]: code 0..127, count 1..20')
            cur['objects'].append(('put', code, cnt))
        elif sect == 'objects' and k == 'skip':
            if not 1 <= int(t[1]) <= 128: fail('skip cells: 1..128')
            cur['objects'].append(('skip', int(t[1])))
        elif sect == 'tail': cur['tail'] += bytes.fromhex(''.join(t))
        else: fail(f'unknown line: {line.strip()}')
    out = bytearray()
    for n, r in enumerate(recs, 1):
        ln = r['line']
        if r['left'] is None: fail(f'level {n}: needs "left-wall yes" or "left-wall no"')
        w = bytearray()
        for c in r['walls']:
            w += bytes([c[1] | c[3] << 5, c[2] | c[3] << 5]) if c[0] == 'goto' else bytes([c[1] << 5 | (c[2] - 1)])
        o = bytearray()
        for c in r['objects']:
            o += bytes([0x80 | (c[1] - 1)]) if c[0] == 'skip' else bytes([c[1]] if c[2] == 1 else [c[1], c[2] - 2])
        if len(w) > 255: fail(f'level {n}: wall stream is {len(w)} bytes, at most 255')
        size = 4 + len(w) + len(o)
        end = r['end'] or size
        if size > 512 or end > 511 or size + len(r['tail']) > 512:
            fail(f'level {n}: {size + len(r["tail"])} bytes, at most 512')
        rec = bytes([end & 255, (0 if r['left'] else 0x80) | r['spare'][0], (0x80 if end > 255 else 0) | r['spare'][1],
                     len(w)]) + w + o + r['tail']
        rec = rec.ljust(512, b'\0')
        if walls(rec) != r['walls']: fail(f'level {n}: the game would read the wall commands differently')
        if objects(rec)[:2] != (r['objects'], size): fail(f'level {n}: the game would read the object commands differently')
        out += rec
    return bytes(out)


HEADER = """\
; Gauntlet (Mac) Level Data: 127 levels, built into the 65,024-byte `Level Data` file by tools/levels.py encode.
; Records 1-7 are levels 1-7; 8-117 are shuffled into levels 8 and up; 118-127 are the treasure rooms.
; Everything after ';' is a comment: the grid under each level is regenerated by `levels.py decode`, not read.
;
; left-wall yes|no   draw the left border wall (the top row is always wall)
; spare $xx $yy      bits 0-6 of header bytes 1 and 2; the game never reads them
; walls              turtle graphics on the 32x32 map, x = column, y = row, starting at 0,0 with pen none
;   goto x y pen     move to x,y and draw it; pen: none exit conn2 none3 conn4 door5 door6 wall
;                    (exit = cell 57, conn2/conn4 = connector cells 12/16, door5/door6 = door, wall = wall)
;   step dir n       move n cells (1-32) in dir n ne e se s sw w nw, drawing each with the pen
; objects            row by row from 0,0; each put first clears the cell, so objects knock out walls
;   put code [*n]    place code on n cells (n 1-20)
;   skip n           leave n cells (1-128)
; objects end n      only where the header's end lies inside the last command (level 11): the game reads on
;   codes            0 floor, 19 treasure, 20/21 food, 22/23 potion, 24 amulet, 31 key, 47 trap, 48 transporter,
;                    51 breakable wall, 54 exit, 55 exit to 4, 56 exit to 8, 63 player start (once per level),
;                    generators 32 ghost 35 grunt 38 demon 41 lobber 44 sorcerer (+0..2 = strength 1-3),
;                    monsters 64 ghost 72 grunt 80 demon 88 lobber 96 sorcerer (+0..2 = strength 1-3), 104 Death
; tail               hex bytes after the object stream that the game never reads (leftover memory)
;
; grid: # wall, D door, E exit, % = connectors, T treasure, F f food, P potion, A amulet, K key, G generator,
;       m monster, Z Death, @ start, X 4 8 exits, ^ trap, < transporter, ( breakable wall, ? not handled
; Level 31: LoadLevel clears cell 18,2 after the walls (a fix in the code, not in the data)."""


if __name__ == '__main__':
    cmd, src, dst = sys.argv[1:4]
    if cmd == 'decode':
        open(dst, 'w').write(decode(open(src, 'rb').read()))
    elif cmd == 'encode':
        open(dst, 'wb').write(encode(open(src).read()))
    elif cmd == 'check':
        a, b = encode(open(src).read()), open(dst, 'rb').read()
        bad = [n + 1 for n in range(max(len(a), len(b)) // 512) if a[n * 512:(n + 1) * 512] != b[n * 512:(n + 1) * 512]]
        print('IDENTICAL' if a == b else f'DIFFERENT in levels {bad}')
        sys.exit(a != b)
    else:
        sys.exit(__doc__)
