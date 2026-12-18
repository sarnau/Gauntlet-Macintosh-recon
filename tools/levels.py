#!/usr/bin/env python3
"""Gauntlet (Mac) `Level Data` <-> data/levels.txt, byte for byte.

  levels.py decode Level_Data.bin levels.txt     binary -> text
  levels.py encode levels.txt Level_Data.bin     text -> binary
  levels.py check  levels.txt Level_Data.bin     encode and compare
  levels.py tomap  levels.txt N [N ...]          rewrite levels N ... as drawn maps (in place)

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

PENS = ['none', 'exit', 'door2', 'none3', 'door4', 'trap5', 'trap6', 'wall']
OLDPENS = {'conn2': 2, 'conn4': 4, 'door5': 5, 'door6': 6}   # names before 2026-12-19, still read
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


# ---------------------------------------------------------------- drawn maps
WALLCH = {'#': 7, 'D': 5, 'E': 1, '%': 2, '=': 4}          # map characters drawn by the wall stream
FIXED = {'T': 19, 'F': 20, 'f': 21, 'P': 22, 'p': 23, 'A': 24, 'K': 31, '^': 47, '<': 48, '(': 51,
         'X': 54, '4': 55, '8': 56, '@': 63, 'Z': 104}          # object characters every map knows
MONPOOL = 'abcehijkmnoqrtvwxyzgudls'      # monsters: g u d l s by type, then these for other strengths
GENPOOL = 'BCHIJMNQRVWY0123579GUOLS'      # generators: G U O L S by type; these also for other codes


def final_state(rec):
    """The map LoadLevel ends up with: {(x, y): ('wall', pen) | ('obj', code)}, borders included.
    Also the objects that the map cannot show (several on one cell, monsters under a border)."""
    cells, lost = {}, []
    x = y = pen = 0
    for c in walls(rec):
        if c[0] == 'goto':
            x, y, pen = c[1:]
            if pen in PENCH: cells[x, y] = ('wall', 5 if pen == 6 else pen)
        else:
            for _ in range(c[2]):
                x, y = (x + DXY[c[1]][0]) % 32, (y + DXY[c[1]][1]) % 32
                if pen in PENCH: cells[x, y] = ('wall', 5 if pen == 6 else pen)
    p = 0; seen = set()
    for c in objects(rec)[0]:
        if c[0] == 'skip': p += c[1]; continue
        for _ in range(c[2]):
            xy = (p % 32, (p // 32) % 32); p += 1
            if xy in seen and 64 <= c[1] <= 104: lost.append((xy, c[1]))
            seen.add(xy)
            cells[xy] = ('obj', c[1]) if c[1] else None
    left = not rec[1] & 0x80
    for xy in [(cx, 0) for cx in range(32)] + ([(0, cy) for cy in range(1, 32)] if left else []):
        if cells.get(xy) and cells[xy][0] == 'obj' and 64 <= cells[xy][1] <= 104: lost.append((xy, cells[xy][1]))
        cells[xy] = ('wall', 7)
    return {k: v for k, v in cells.items() if v}, left, lost


def map_block(rec):
    """A level as a drawn map: legend lines for the codes without a fixed character, then 32 rows."""
    cells, left, lost = final_state(rec)
    ch = {('wall', p): c for c, p in WALLCH.items()} | {('obj', v): c for c, v in FIXED.items()}
    L = ['map']
    for xy, v in sorted(cells.items(), key=lambda kv: (kv[0][1], kv[0][0])):
        if v in ch: continue
        code = v[1]; mon = 64 <= code <= 98
        pool = MONPOOL if mon else GENPOOL
        pref = ['gudls'[(code - 64) // 8]] if mon else ['GUOLS'[(code - 32) // 3]] if 32 <= code <= 46 else []
        used = set(ch.values()) | set(WALLCH) | set(FIXED) | {'.'}
        c = next((k for k in pref + list(pool) if k not in used), None)
        if c is None: raise ValueError('too many kinds of objects for the legend')
        ch[v] = c; L.append(f'  legend {c} {code}'.ljust(24) + f'; {objname(code)}')
    for y in range(32):
        L.append('  ' + ''.join(ch[cells[x, y]] if (x, y) in cells else '.' for x in range(32)))
    for xy, code in lost:
        L.append(f'; not shown: {objname(code)} ({code}) at {xy[0]},{xy[1]}, which the map cannot hold')
    return L


def compile_map(rows, legend, fail):
    """32 drawn rows -> (left wall, wall commands, object commands), checked to give that map back."""
    if len(rows) != 32 or any(len(r) != 32 for r in rows): fail('a map needs 32 rows of 32 characters')
    codes = dict(FIXED, **legend)
    cells = {}
    for y, row in enumerate(rows):
        for x, c in enumerate(row):
            if c == '.': continue
            if c in WALLCH: cells[x, y] = ('wall', WALLCH[c])
            elif c in codes: cells[x, y] = ('obj', codes[c])
            else: fail(f'map character {c!r} at {x},{y} is not in the legend')
    if any(cells.get((x, 0)) != ('wall', 7) for x in range(32)): fail('the top row must be wall (#): the game draws it')
    left = all(cells.get((0, y)) == ('wall', 7) for y in range(1, 32))
    if sum(v == ('obj', 63) for v in cells.values()) != 1: fail('a map needs exactly one player start (@)')
    border = {(x, 0) for x in range(32)} | ({(0, y) for y in range(1, 32)} if left else set())
    objs = {k: v[1] for k, v in cells.items() if v[0] == 'obj'}
    o = object_commands(objs)
    pens = {k: v[1] for k, v in cells.items() if v[0] == 'wall' and k not in border}
    tries = [wall_commands(pens, chain, objs, start) for chain in (True, False) for start in (0, 1, 2)]
    for w in sorted(tries, key=lambda w: len(wall_bytes(w))):      # the smallest the game reads right
        yield left, reorder(w, len(w)), o, cells


# objects that take over their cell completely (map cell and collision): wall lines may run under them
OVERDRAW = set(range(19, 25)) | {31} | set(range(32, 49)) | {51, 54, 55, 56}


def wall_commands(pens, chain=True, objs={}, start=0):
    """Cover the wall cells with goto + steps, as the original data does: lines start at an end point,
    may wrap around the map, and may run under objects that clear their cell anyway (OVERDRAW; not the
    player start or monsters, which would leave the wall's collision behind). The game tells a goto pair
    from steps by the top 3 bits of the next bytes, so the step after a goto must not use the direction
    whose bits equal the pen, and chained steps change direction; reorder() fixes the joints between
    segments. start picks where lines begin: 0 end points first, 1 row by row, 2 column by column."""
    todo = set(pens); cmds = []
    free = {k for k, v in objs.items() if v in OVERDRAW}

    def ends(c):
        return sum(((c[0] + dx) % 32, (c[1] + dy) % 32) in todo for dx, dy in DXY)
    while todo:
        x, y = min(todo, key=[lambda c: (ends(c), c[1], c[0]), lambda c: (c[1], c[0]), lambda c: (c[0], c[1])][start])
        p = pens[x, y]
        cmds.append(('goto', x, y, p)); todo.discard((x, y)); last = None
        while chain or last is None:
            best = None
            for d in range(8):
                if last is None and d == p or last is not None and d in (last, (last + 4) % 8): continue
                path = []; cx, cy = x, y
                while len(path) < 32:
                    cx, cy = (cx + DXY[d][0]) % 32, (cy + DXY[d][1]) % 32
                    if pens.get((cx, cy)) != p and (cx, cy) not in free: break
                    path.append((cx, cy))
                while path and path[-1] not in todo: path.pop()
                gain = len(set(path) & todo)
                if gain and (best is None or (gain, -len(path)) > (best[0], -len(best[2]))): best = (gain, d, path)
            if best is None: break
            _, d, path = best
            cmds.append(('step', d, len(path))); todo -= set(path); x, y = path[-1]; last = d
    return cmds


def wall_bytes(cmds):
    return b''.join(bytes([c[1] | c[3] << 5, c[2] | c[3] << 5]) if c[0] == 'goto' else bytes([c[1] << 5 | (c[2] - 1)])
                    for c in cmds)


class shuffle32:
    """xorshift32, so that tools/levels.js shuffles exactly the same way (seed 0 becomes 1)."""
    def __init__(self, seed): self.s = (seed & 0xFFFFFFFF) or 1

    def below(self, n):
        s = self.s; s ^= (s << 13) & 0xFFFFFFFF; s ^= s >> 17; s ^= (s << 5) & 0xFFFFFFFF
        self.s = s; return s % n


def reorder(cmds, seed):
    """Segments (a goto and its steps) draw disjoint lines, so their order does not change the map; it does
    change which byte follows which. Find an order the game reads back as these commands."""
    segs = []
    for c in cmds:
        if c[0] == 'goto': segs.append([])
        segs[-1].append(c)
    g = shuffle32(seed)
    for _ in range(500):
        flat = [c for sg in segs for c in sg]
        if walls(bytes([0, 0, 0, len(wall_bytes(flat)) & 255]) + wall_bytes(flat) + bytes(8)) == flat: return flat
        for i in range(len(segs) - 1, 0, -1):
            j = g.below(i + 1); segs[i], segs[j] = segs[j], segs[i]
    return cmds


def object_commands(objs):
    cmds = []; p = 0
    order = sorted(objs, key=lambda c: (c[1], c[0]))
    for xy in order:
        q = xy[1] * 32 + xy[0]
        if q < p: continue
        while q - p > 0:
            k = min(128, q - p); cmds.append(('skip', k)); p += k
        code = objs[xy]; n = 1
        while n < 20 and objs.get(((q + n) % 32, (q + n) // 32)) == code and q + n < 1024: n += 1
        cmds.append(('put', code, n)); p = q + n
    if cmds and cmds[-1][0] == 'put' and cmds[-1][2] == 1: cmds.append(('skip', 1))   # the game reads one byte on
    return cmds


def tomap(text, numbers):
    """Rewrite the given levels of levels.txt as drawn maps."""
    data = encode(text); out = []; cur = None; skip = False
    for line in text.splitlines():
        t = line.split(';', 1)[0].split()
        if t and t[0] == 'level':
            cur = int(t[1]); skip = False
            out.append(line)
            if cur in numbers:
                rec = data[(cur - 1) * 512:cur * 512]
                if rec[1] & 0x7F or rec[2] & 0x7F: out.append(f'spare ${rec[1] & 0x7F:02X} ${rec[2] & 0x7F:02X}')
                out += map_block(rec); skip = True
            continue
        if not skip: out.append(line)
    return '\n'.join(out) + '\n'


def encode(text):
    recs, cur, sect = [], None, None

    def fail(msg): sys.exit(f'levels.txt line {ln}: {msg}')
    for ln, line in enumerate(text.splitlines(), 1):
        t = line.split(';', 1)[0].split()
        if not t: continue
        k = t[0]
        if sect == 'map' and len(t) == 1 and len(k) == 32 and k != 'objects':
            cur['rows'].append(k); continue
        if k == 'level':
            if int(t[1]) != len(recs) + 1: fail(f'expected level {len(recs) + 1}')
            cur = dict(rows=None, legend={}, end=None, left=None, spare=(0, 0), walls=[], objects=[], tail=bytearray(), line=ln); recs.append(cur)
            sect = None
        elif cur is None: fail('text before the first level')
        elif k == 'left-wall': cur['left'] = {'yes': True, 'no': False}.get(t[1]) if len(t) == 2 else None
        elif k == 'spare':
            if len(t) != 3 or not all(re.fullmatch(r'\$?[0-7][0-9a-fA-F]', v) for v in t[1:]):
                fail('spare $xx $yy: two hex bytes, 00..7F')
            cur['spare'] = (int(t[1].lstrip('$'), 16), int(t[2].lstrip('$'), 16))
        elif k == 'map': sect = 'map'; cur['rows'] = []
        elif sect == 'map' and k == 'legend':
            if len(t) != 3 or len(t[1]) != 1 or t[1] in WALLCH or t[1] == '.': fail('legend char code')
            cur['legend'][t[1]] = int(t[2])
        elif k in ('walls', 'objects', 'tail'):
            sect = k
            if k == 'objects' and len(t) == 3 and t[1] == 'end': cur['end'] = int(t[2])
        elif sect == 'walls' and k == 'goto':
            x, y, pen = int(t[1]), int(t[2]), t[3]
            if not (0 <= x < 32 and 0 <= y < 32) or (pen not in PENS and pen not in OLDPENS):
                fail('goto x y pen: x, y 0..31, pen ' + ' '.join(PENS))
            cur['walls'].append(('goto', x, y, PENS.index(pen) if pen in PENS else OLDPENS[pen]))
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
        if r['rows'] is not None:
            if r['walls'] or r['objects']: fail(f'level {n}: give a map or commands, not both')
            why = 'the game reads the commands back as a different map'
            for left, w, o, cells in compile_map(r['rows'], r['legend'], fail):
                r['left'], r['walls'], r['objects'] = left, w, o
                try: rec = assemble(r, n)
                except ValueError as e: why = str(e); continue
                if final_state(rec)[0] == cells: break
            else: fail(f'level {n}: no commands found for this map: {why}')
            out += rec; continue
        if r['left'] is None: fail(f'level {n}: needs "left-wall yes" or "left-wall no"')
        try: out += assemble(r, n)
        except ValueError as e: fail(str(e))
    return bytes(out)


def assemble(r, n):
    """Commands -> 512-byte record; ValueError if they do not fit or the game would read them otherwise."""
    w = wall_bytes(r['walls'])
    o = bytearray()
    for c in r['objects']:
        o += bytes([0x80 | (c[1] - 1)]) if c[0] == 'skip' else bytes([c[1]] if c[2] == 1 else [c[1], c[2] - 2])
    if len(w) > 255: raise ValueError(f'level {n}: wall stream is {len(w)} bytes, at most 255')
    size = 4 + len(w) + len(o)
    end = r['end'] or size
    if size > 512 or end > 511 or size + len(r['tail']) > 512:
        raise ValueError(f'level {n}: {size + len(r["tail"])} bytes, at most 512')
    rec = bytes([end & 255, (0 if r['left'] else 0x80) | r['spare'][0], (0x80 if end > 255 else 0) | r['spare'][1],
                 len(w)]) + w + o + r['tail']
    rec = rec.ljust(512, b'\0')
    if walls(rec) != r['walls']: raise ValueError(f'level {n}: the game would read the wall commands differently')
    if objects(rec)[:2] != (r['objects'], size): raise ValueError(f'level {n}: the game would read the object commands differently')
    return rec


HEADER = """\
; Gauntlet (Mac) Level Data: 127 levels, built into the 65,024-byte `Level Data` file by tools/levels.py encode.
; Records 1-7 are levels 1-7; 8-117 are shuffled into levels 8 and up; 118-127 are the treasure rooms.
; Everything after ';' is a comment: the grid under each level is regenerated by `levels.py decode`, not read.
;
; left-wall yes|no   draw the left border wall (the top row is always wall)
; spare $xx $yy      bits 0-6 of header bytes 1 and 2; the game never reads them
; walls              turtle graphics on the 32x32 map, x = column, y = row, starting at 0,0 with pen none
;   goto x y pen     move to x,y and draw it; pen: none exit door2 none3 door4 trap5 trap6 wall
;                    (exit = cell 57; door2/door4 = cells 12/16, a door that a key opens; the two differ only for
;                    a lone piece, which stays upright (12) or lies across (16); trap5/trap6 = a trap
;                    wall, drawn as wall, that a trap tile removes; wall = wall. The older names conn2 conn4
;                    door5 door6 are still read.)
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
; map                a level drawn instead of commands (`levels.py tomap levels.txt N` converts level N);
;                    the encoder writes commands that the game reads back as exactly this map
;   legend c code    character c stands for object code (one line each; the fixed ones need none)
;   32 rows of 32    . floor  # wall  % = door (a key opens it)  D trap wall  E exit (wall pen)
;                    T treasure  F f food  P p potion  A amulet  K key  @ start (exactly once)
;                    X exit  4 exit to 4  8 exit to 8  ^ trap  < transporter  ( breakable wall  Z Death
;                    The top row must be wall; a left column of wall becomes the left border.
;                    A level in map form gets new commands, so `Level Data` no longer matches the disk.
;
; grid: # wall, % = door, D trap wall, E exit, T treasure, F f food, P potion, A amulet, K key, G generator,
;       m monster, Z Death, @ start, X 4 8 exits, ^ trap, < transporter, ( breakable wall, ? not handled
; Level 31: LoadLevel clears cell 18,2 after the walls (a fix in the code, not in the data)."""


if __name__ == '__main__':
    cmd, src, dst = (sys.argv[1:4] + [None])[:3]
    if cmd == 'decode':
        open(dst, 'w').write(decode(open(src, 'rb').read()))
    elif cmd == 'encode':
        open(dst, 'wb').write(encode(open(src).read()))
    elif cmd == 'tomap':                       # levels.py tomap levels.txt N [N ...]: those levels as drawn maps
        nums = {int(a) for a in sys.argv[3:]}
        text = tomap(open(src).read(), nums)
        open(src, 'w').write(text)
    elif cmd == 'check':
        a, b = encode(open(src).read()), open(dst, 'rb').read()
        bad = [n + 1 for n in range(max(len(a), len(b)) // 512) if a[n * 512:(n + 1) * 512] != b[n * 512:(n + 1) * 512]]
        print('IDENTICAL' if a == b else f'DIFFERENT in levels {bad}')
        sys.exit(a != b)
    else:
        sys.exit(__doc__)
