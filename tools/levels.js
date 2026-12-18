// Gauntlet (Mac) levels in JavaScript: the drawn-map path of tools/levels.py, ported line for line so the
// level editor judges a map exactly as the build does. tools/test_levels_js.py holds the two to
// byte-identical records and identical error messages. Cells are keyed y * 32 + x.
(function (root) {
'use strict';

const PENS = ['none', 'exit', 'door2', 'none3', 'door4', 'trap5', 'trap6', 'wall'];
const OLDPENS = {conn2: 2, conn4: 4, door5: 5, door6: 6};   // names before 2026-12-19, still read
const DIRS = ['n', 'ne', 'e', 'se', 's', 'sw', 'w', 'nw'];
const DXY = [[0, -1], [1, -1], [1, 0], [1, 1], [0, 1], [-1, 1], [-1, 0], [-1, -1]];
const PENCH = {1: 'E', 2: '%', 4: '=', 5: 'D', 6: 'D', 7: '#'};
const MONSTERS = {64: 'ghost', 72: 'grunt', 80: 'demon', 88: 'lobber', 96: 'sorcerer'};
const GENS = {32: 'ghost', 35: 'grunt', 38: 'demon', 41: 'lobber', 44: 'sorcerer'};
const WALLCH = {'#': 7, 'D': 5, 'E': 1, '%': 2, '=': 4};
const FIXED = {'T': 19, 'F': 20, 'f': 21, 'P': 22, 'p': 23, 'A': 24, 'K': 31, '^': 47, '<': 48, '(': 51,
               'X': 54, '4': 55, '8': 56, '@': 63, 'Z': 104};
const MONPOOL = 'abcehijkmnoqrtvwxyzgudls';
const GENPOOL = 'BCHIJMNQRVWY0123579GUOLS';
const OVERDRAW = new Set([19, 20, 21, 22, 23, 24, 31, 51, 54, 55, 56]);
for (let c = 32; c < 49; c++) OVERDRAW.add(c);

const key = (x, y) => y * 32 + x;
const wrap = v => ((v % 32) + 32) % 32;

class LevelError extends Error {}

function objname(c) {
  const fixed = {0: 'floor', 19: 'treasure', 20: 'food', 21: 'food', 22: 'potion', 23: 'potion', 24: 'amulet', 31: 'key',
                 47: 'trap', 48: 'transporter', 49: 'nothing (not handled)', 51: 'breakable wall', 54: 'exit',
                 55: 'exit to 4', 56: 'exit to 8', 63: 'player start', 104: 'Death'};
  if (c in fixed) return fixed[c];
  for (const b of Object.keys(GENS)) if (+b <= c && c <= +b + 2) return `${GENS[b]} generator, strength ${c - b + 1}`;
  for (const b of Object.keys(MONSTERS)) if (+b <= c && c <= +b + 2) return `${MONSTERS[b]}, strength ${c - b + 1}`;
  return 'not handled';
}

// DecodeWallStream: [['goto', x, y, pen] | ['step', dir, cells]]
function walls(rec) {
  const out = [], n = rec[3] + 4;
  const hi = k => k < rec.length ? rec[k] & 0xE0 : 0;
  let i = 4;
  while (i < n) {
    const b1 = rec[i], rem = n - i;
    let pair;
    if (rem === 1) pair = false;
    else if (rem === 2) pair = hi(i) === hi(i + 1);
    else if (rem === 3) pair = hi(i) === hi(i + 1) && hi(i) !== hi(i + 2);
    else pair = (hi(i) === hi(i + 1) && hi(i + 1) === hi(i + 2) && hi(i + 2) === hi(i + 3)) || (hi(i) === hi(i + 1) && hi(i) !== hi(i + 2));
    if (pair) { out.push(['goto', b1 & 31, rec[i + 1] & 31, b1 >> 5]); i += 2; }
    else { out.push(['step', b1 >> 5, (b1 & 31) + 1]); i += 1; }
  }
  return out;
}

// DecodeObjectStream: [commands, position it stopped at, header end]
function objects(rec) {
  const out = [], last = rec[0] + (rec[2] & 0x80 ? 256 : 0);
  let i = rec[3] + 4;
  for (;;) {
    const code = rec[i], nxt = i + 1 < rec.length ? rec[i + 1] : 0;
    if (code & 0x80) { out.push(['skip', (code & 0x7F) + 1]); i += 1; }
    else if (nxt & 0x80 || nxt >= 19) { out.push(['put', code, 1]); i += 1; }
    else { out.push(['put', code, nxt + 2]); i += 2; }
    if (i >= last) return [out, i, last];
  }
}

// The map LoadLevel ends up with, borders included, and the objects the map cannot show.
function finalState(rec) {
  const cells = new Map(), lost = [];
  let x = 0, y = 0, pen = 0;
  for (const c of walls(rec)) {
    if (c[0] === 'goto') {
      [, x, y, pen] = c;
      if (pen in PENCH) cells.set(key(x, y), ['wall', pen === 6 ? 5 : pen]);
    } else {
      for (let k = 0; k < c[2]; k++) {
        x = wrap(x + DXY[c[1]][0]); y = wrap(y + DXY[c[1]][1]);
        if (pen in PENCH) cells.set(key(x, y), ['wall', pen === 6 ? 5 : pen]);
      }
    }
  }
  let p = 0;
  const seen = new Set();
  for (const c of objects(rec)[0]) {
    if (c[0] === 'skip') { p += c[1]; continue; }
    for (let k = 0; k < c[2]; k++) {
      const xy = key(p % 32, Math.floor(p / 32) % 32); p += 1;
      if (seen.has(xy) && 64 <= c[1] && c[1] <= 104) lost.push([xy % 32, xy >> 5, c[1]]);
      seen.add(xy);
      if (c[1]) cells.set(xy, ['obj', c[1]]); else cells.delete(xy);
    }
  }
  const left = !(rec[1] & 0x80);
  const border = [];
  for (let cx = 0; cx < 32; cx++) border.push(key(cx, 0));
  if (left) for (let cy = 1; cy < 32; cy++) border.push(key(0, cy));
  for (const xy of border) {
    const v = cells.get(xy);
    if (v && v[0] === 'obj' && 64 <= v[1] && v[1] <= 104) lost.push([xy % 32, xy >> 5, v[1]]);
    cells.set(xy, ['wall', 7]);
  }
  return {cells, left, lost};
}

function sameCells(a, b) {
  if (a.size !== b.size) return false;
  for (const [k, v] of a) { const w = b.get(k); if (!w || w[0] !== v[0] || w[1] !== v[1]) return false; }
  return true;
}

function pyRepr(c) { return c === "'" ? `"'"` : c === '\\' ? "'\\\\'" : `'${c}'`; }

// A level as a drawn map: legend lines, then 32 rows, then notes on what the map cannot hold.
function mapBlock(rec) {
  const {cells, lost} = finalState(rec);
  const ch = new Map();                               // 'wall:p' / 'obj:c' -> character
  for (const [c, p] of Object.entries(WALLCH)) ch.set('wall:' + p, c);
  for (const [c, v] of Object.entries(FIXED)) ch.set('obj:' + v, c);
  const L = ['map'];
  for (const xy of [...cells.keys()].sort((a, b) => a - b)) {
    const v = cells.get(xy), id = v[0] + ':' + v[1];
    if (ch.has(id)) continue;
    const code = v[1], mon = 64 <= code && code <= 98;
    const pool = mon ? MONPOOL : GENPOOL;
    const pref = mon ? ['gudls'[Math.floor((code - 64) / 8)]] : (32 <= code && code <= 46 ? ['GUOLS'[Math.floor((code - 32) / 3)]] : []);
    const used = new Set([...ch.values(), ...Object.keys(WALLCH), ...Object.keys(FIXED), '.']);
    const c = [...pref, ...pool].find(k => !used.has(k));
    if (c === undefined) throw new LevelError('too many kinds of objects for the legend');
    ch.set(id, c);
    L.push(`  legend ${c} ${code}`.padEnd(24) + `; ${objname(code)}`);
  }
  for (let y = 0; y < 32; y++) {
    let row = '  ';
    for (let x = 0; x < 32; x++) { const v = cells.get(key(x, y)); row += v ? ch.get(v[0] + ':' + v[1]) : '.'; }
    L.push(row);
  }
  for (const [x, y, code] of lost) L.push(`; not shown: ${objname(code)} (${code}) at ${x},${y}, which the map cannot hold`);
  return L;
}

class shuffle32 {
  constructor(seed) { this.s = (seed >>> 0) || 1; }
  below(n) {
    let s = this.s;
    s = (s ^ (s << 13)) >>> 0; s = (s ^ (s >>> 17)) >>> 0; s = (s ^ (s << 5)) >>> 0;
    this.s = s; return s % n;
  }
}

function wallBytes(cmds) {
  const out = [];
  for (const c of cmds) {
    if (c[0] === 'goto') out.push(c[1] | c[3] << 5, c[2] | c[3] << 5);
    else out.push(c[1] << 5 | (c[2] - 1));
  }
  return out;
}

function sameCmds(a, b) {
  if (a.length !== b.length) return false;
  for (let i = 0; i < a.length; i++) {
    if (a[i].length !== b[i].length) return false;
    for (let j = 0; j < a[i].length; j++) if (a[i][j] !== b[i][j]) return false;
  }
  return true;
}

function wallCommands(pens, chain, objs, start) {
  const todo = new Set(pens.keys()), cmds = [];
  const free = new Set([...objs].filter(([, v]) => OVERDRAW.has(v)).map(([k]) => k));
  const ends = c => { let n = 0; for (const [dx, dy] of DXY) if (todo.has(key(wrap(c % 32 + dx), wrap((c >> 5) + dy)))) n++; return n; };
  const order = [c => ends(c) * 1024 + c, c => c, c => (c % 32) * 32 + (c >> 5)][start];
  while (todo.size) {
    let pick = -1, pv = Infinity;
    for (const c of todo) { const v = order(c); if (v < pv) { pv = v; pick = c; } }
    let x = pick % 32, y = pick >> 5;
    const p = pens.get(pick);
    cmds.push(['goto', x, y, p]); todo.delete(pick);
    let last = null;
    while (chain || last === null) {
      let best = null;
      for (let d = 0; d < 8; d++) {
        if ((last === null && d === p) || (last !== null && (d === last || d === (last + 4) % 8))) continue;
        const path = [];
        let cx = x, cy = y;
        while (path.length < 32) {
          cx = wrap(cx + DXY[d][0]); cy = wrap(cy + DXY[d][1]);
          const k = key(cx, cy);
          if (pens.get(k) !== p && !free.has(k)) break;
          path.push(k);
        }
        while (path.length && !todo.has(path[path.length - 1])) path.pop();
        const gain = [...new Set(path)].filter(k => todo.has(k)).length;
        if (gain && (best === null || gain > best[0] || (gain === best[0] && path.length < best[2].length))) best = [gain, d, path];
      }
      if (best === null) break;
      const [, d, path] = best;
      cmds.push(['step', d, path.length]);
      for (const k of path) todo.delete(k);
      x = path[path.length - 1] % 32; y = path[path.length - 1] >> 5; last = d;
    }
  }
  return cmds;
}

function reorder(cmds, seed) {
  const segs = [];
  for (const c of cmds) { if (c[0] === 'goto') segs.push([]); segs[segs.length - 1].push(c); }
  const g = new shuffle32(seed);
  for (let t = 0; t < 500; t++) {
    const flat = [].concat(...segs), wb = wallBytes(flat);
    const probe = Uint8Array.from([0, 0, 0, wb.length & 255, ...wb, 0, 0, 0, 0, 0, 0, 0, 0]);
    if (sameCmds(walls(probe), flat)) return flat;
    for (let i = segs.length - 1; i > 0; i--) { const j = g.below(i + 1); [segs[i], segs[j]] = [segs[j], segs[i]]; }
  }
  return cmds;
}

function objectCommands(objs) {
  const cmds = [];
  let p = 0;
  for (const q of [...objs.keys()].sort((a, b) => a - b)) {
    if (q < p) continue;
    while (q - p > 0) { const k = Math.min(128, q - p); cmds.push(['skip', k]); p += k; }
    const code = objs.get(q);
    let n = 1;
    while (n < 20 && q + n < 1024 && objs.get(q + n) === code) n++;
    cmds.push(['put', code, n]); p = q + n;
  }
  if (cmds.length && cmds[cmds.length - 1][0] === 'put' && cmds[cmds.length - 1][2] === 1) cmds.push(['skip', 1]);
  return cmds;
}

// Commands -> 512-byte record; LevelError if they do not fit or the game would read them otherwise.
function assemble(r) {
  const w = wallBytes(r.walls), o = [];
  for (const c of r.objects) {
    if (c[0] === 'skip') o.push(0x80 | (c[1] - 1));
    else if (c[2] === 1) o.push(c[1]);
    else o.push(c[1], c[2] - 2);
  }
  if (w.length > 255) throw new LevelError(`wall stream is ${w.length} bytes, at most 255`);
  const size = 4 + w.length + o.length, tail = r.tail || [];
  const end = r.end || size;
  if (size > 512 || end > 511 || size + tail.length > 512) throw new LevelError(`${size + tail.length} bytes, at most 512`);
  const rec = new Uint8Array(512);
  rec.set([end & 255, (r.left ? 0 : 0x80) | r.spare[0], (end > 255 ? 0x80 : 0) | r.spare[1], w.length, ...w, ...o, ...tail]);
  if (!sameCmds(walls(rec), r.walls)) throw new LevelError('the game would read the wall commands differently');
  const [oc, stop] = objects(rec);
  if (!sameCmds(oc, r.objects) || stop !== size) throw new LevelError('the game would read the object commands differently');
  return rec;
}

// 32 drawn rows -> record. Throws LevelError with the build's message (without "level N: ").
function compileRows(rows, legend, spare) {
  if (rows.length !== 32 || rows.some(r => r.length !== 32)) throw new LevelError('a map needs 32 rows of 32 characters');
  const codes = Object.assign({}, FIXED, legend), cells = new Map();
  rows.forEach((row, y) => [...row].forEach((c, x) => {
    if (c === '.') return;
    if (c in WALLCH) cells.set(key(x, y), ['wall', WALLCH[c]]);
    else if (c in codes) cells.set(key(x, y), ['obj', codes[c]]);
    else throw new LevelError(`map character ${pyRepr(c)} at ${x},${y} is not in the legend`);
  }));
  const isWall = k => { const v = cells.get(k); return v && v[0] === 'wall' && v[1] === 7; };
  for (let x = 0; x < 32; x++) if (!isWall(key(x, 0))) throw new LevelError('the top row must be wall (#): the game draws it');
  let left = true;
  for (let y = 1; y < 32; y++) if (!isWall(key(0, y))) left = false;
  if ([...cells.values()].filter(v => v[0] === 'obj' && v[1] === 63).length !== 1) throw new LevelError('a map needs exactly one player start (@)');
  const border = new Set();
  for (let x = 0; x < 32; x++) border.add(key(x, 0));
  if (left) for (let y = 1; y < 32; y++) border.add(key(0, y));
  const objs = new Map([...cells].filter(([, v]) => v[0] === 'obj').map(([k, v]) => [k, v[1]]));
  const o = objectCommands(objs);
  const pens = new Map([...cells].filter(([k, v]) => v[0] === 'wall' && !border.has(k)).map(([k, v]) => [k, v[1]]));
  const tries = [];
  for (const chain of [true, false]) for (const start of [0, 1, 2]) tries.push(wallCommands(pens, chain, objs, start));
  tries.sort((a, b) => wallBytes(a).length - wallBytes(b).length);
  let why = 'the game reads the commands back as a different map';
  for (const t of tries) {
    const w = reorder(t, t.length);
    let rec;
    try { rec = assemble({left, walls: w, objects: o, spare: spare || [0, 0]}); }
    catch (e) { if (!(e instanceof LevelError)) throw e; why = e.message; continue; }
    if (sameCells(finalState(rec).cells, cells)) return rec;
  }
  throw new LevelError(`no commands found for this map: ${why}`);
}

function compileMap(rows, legend, spare) {
  try {
    const rec = compileRows(rows, legend || {}, spare);
    return {ok: true, rec, wallBytes: rec[3], size: 4 + rec[3] + objectsLength(rec)};
  } catch (e) {
    if (e instanceof LevelError) return {ok: false, error: e.message};
    throw e;
  }
}

function objectsLength(rec) { return objects(rec)[1] - rec[3] - 4; }

const int = (s, fail) => { if (!/^[+-]?\d+$/.test(s || '')) fail(`not a number: ${s}`); return parseInt(s, 10); };

// Every level of a levels.txt, map or command form: [{n, start, end, spare, rec}] (start/end: line indexes,
// end exclusive, up to the next level line). Throws Error('levels.txt line N: ...') as the build would.
// opts.keepBroken: a drawn map that does not compile comes back as {n, start, end, spare, rows, legend, error}
// instead (the editor opens it to be fixed). opts.scanOnly: only {n, start, end, spare}, nothing compiled.
function parseLevels(text, opts) {
  opts = opts || {};
  const lines = text.split(/\r\n|\r|\n/), recs = [];
  let cur = null, sect = null, ln = 0;
  const fail = msg => { throw new Error(`levels.txt line ${ln}: ${msg}`); };
  lines.forEach((line, idx) => {
    ln = idx + 1;
    const t = line.split(';', 1)[0].split(/\s+/).filter(Boolean);
    if (!t.length) return;
    const k = t[0];
    if (sect === 'map' && t.length === 1 && k.length === 32 && k !== 'objects') { cur.rows.push(k); return; }
    if (k === 'level') {
      if (int(t[1], fail) !== recs.length + 1) fail(`expected level ${recs.length + 1}`);
      if (cur) cur.end = idx;
      cur = {rows: null, legend: {}, end: null, left: null, spare: [0, 0], walls: [], objects: [], tail: [], line: ln, start: idx};
      recs.push(cur); sect = null;
    } else if (cur === null) fail('text before the first level');
    else if (k === 'left-wall') cur.left = t.length === 2 ? ({yes: true, no: false})[t[1]] ?? null : null;
    else if (k === 'spare') {
      if (t.length !== 3 || !t.slice(1).every(v => /^\$?[0-7][0-9a-fA-F]$/.test(v))) fail('spare $xx $yy: two hex bytes, 00..7F');
      cur.spare = [parseInt(t[1].replace(/^\$/, ''), 16), parseInt(t[2].replace(/^\$/, ''), 16)];
    }
    else if (k === 'map') { sect = 'map'; cur.rows = []; }
    else if (sect === 'map' && k === 'legend') {
      if (t.length !== 3 || t[1].length !== 1 || t[1] in WALLCH || t[1] === '.') fail('legend char code');
      cur.legend[t[1]] = int(t[2], fail);
    } else if (k === 'walls' || k === 'objects' || k === 'tail') {
      sect = k;
      if (k === 'objects' && t.length === 3 && t[1] === 'end') cur.objEnd = int(t[2], fail);
    } else if (sect === 'walls' && k === 'goto') {
      const x = int(t[1], fail), y = int(t[2], fail), pen = t[3];
      if (!(0 <= x && x < 32 && 0 <= y && y < 32) || !(PENS.includes(pen) || pen in OLDPENS)) fail('goto x y pen: x, y 0..31, pen ' + PENS.join(' '));
      cur.walls.push(['goto', x, y, PENS.includes(pen) ? PENS.indexOf(pen) : OLDPENS[pen]]);
    } else if (sect === 'walls' && k === 'step') {
      if (!DIRS.includes(t[1]) || !(1 <= int(t[2], fail) && int(t[2], fail) <= 32)) fail('step dir cells: dir ' + DIRS.join(' ') + ', cells 1..32');
      cur.walls.push(['step', DIRS.indexOf(t[1]), int(t[2], fail)]);
    } else if (sect === 'objects' && k === 'put') {
      const code = int(t[1], fail), cnt = t.length > 2 ? int(t[2].replace(/^\*+/, ''), fail) : 1;
      if (!(0 <= code && code < 128) || !(1 <= cnt && cnt <= 20)) fail('put code [*count]: code 0..127, count 1..20');
      cur.objects.push(['put', code, cnt]);
    } else if (sect === 'objects' && k === 'skip') {
      if (!(1 <= int(t[1], fail) && int(t[1], fail) <= 128)) fail('skip cells: 1..128');
      cur.objects.push(['skip', int(t[1], fail)]);
    } else if (sect === 'tail') {
      const h = t.join('');
      if (!/^([0-9a-fA-F]{2})*$/.test(h)) fail('tail: hex bytes');
      for (let i = 0; i < h.length; i += 2) cur.tail.push(parseInt(h.slice(i, i + 2), 16));
    } else fail(`unknown line: ${line.trim()}`);
  });
  if (cur) cur.end = lines.length;
  if (recs.length !== 127) throw new Error(`levels.txt: ${recs.length} levels, a Gauntlet levels.txt has 127`);
  return recs.map((r, i) => {
    const n = i + 1;
    ln = r.line;
    let rec;
    if (r.rows !== null) {
      if (r.walls.length || r.objects.length) fail(`level ${n}: give a map or commands, not both`);
      if (opts.scanOnly) return {n, start: r.start, end: r.end, spare: r.spare};
      try { rec = compileRows(r.rows, r.legend, r.spare); }
      catch (e) {
        if (!(e instanceof LevelError)) throw e;
        if (opts.keepBroken) return {n, start: r.start, end: r.end, spare: r.spare, rows: r.rows, legend: r.legend, error: e.message};
        const nc = 'no commands found for this map: ', dflt = 'the game reads the commands back as a different map';
        if (!e.message.startsWith(nc)) fail(e.message);
        const why = e.message.slice(nc.length);
        fail(`level ${n}: ${nc}${why === dflt ? why : `level ${n}: ${why}`}`);
      }
    } else {
      if (r.left === null) fail(`level ${n}: needs "left-wall yes" or "left-wall no"`);
      try { rec = assemble({left: r.left, walls: r.walls, objects: r.objects, spare: r.spare, end: r.objEnd, tail: r.tail}); }
      catch (e) { if (!(e instanceof LevelError)) throw e; fail(`level ${n}: ${e.message}`); }
    }
    return {n, start: r.start, end: r.end, spare: r.spare, rec};
  });
}

// The file with level n's lines replaced by a drawn map; every other line, the line ends and the final
// newline unchanged.
function replaceLevel(text, n, block, spare) {
  const levels = parseLevels(text, {scanOnly: true}), lv = levels[n - 1], lines = text.split(/\r\n|\r|\n/);
  const nl = text.includes('\r\n') ? '\r\n' : text.includes('\r') ? '\r' : '\n', final = /[\r\n]$/.test(text);
  if (final) lines.pop();
  const head = [lines[lv.start]];
  if (spare && (spare[0] || spare[1])) head.push(`spare $${spare[0].toString(16).toUpperCase().padStart(2, '0')} $${spare[1].toString(16).toUpperCase().padStart(2, '0')}`);
  const tailBlank = lv.end < lines.length ? [''] : [];
  return [...lines.slice(0, lv.start), ...head, ...block, ...tailBlank, ...lines.slice(lv.end)].join(nl) + (final ? nl : '');
}

const Levels = {PENS, DIRS, DXY, WALLCH, FIXED, objname, walls, objects, finalState, mapBlock, wallBytes,
                compileMap, parseLevels, replaceLevel, LevelError};
if (typeof module !== 'undefined' && module.exports) module.exports = Levels;
else root.Levels = Levels;
})(this);
