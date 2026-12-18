# Level Editor Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** A standalone browser page for painting Gauntlet levels that checks them with a JavaScript port of the level encoder and saves them into `data/levels.txt`, plus a quick disk build for playing them on the Mac.

**Architecture:** `tools/levels.js` ports the map path of `tools/levels.py` and is held to it by a parity test run with `node`. `tools/build_editor.py` embeds `levels.js`, the tile and sprite sheets and the 127 original levels into `level_editor.html` from `tools/editor_template.html`. `build_gauntlet.sh --disk-only` writes the floppy through `mkdisk.py` without compiling.

**Tech Stack:** Python 3 (`.venv/bin/python`: numpy, PIL), plain JavaScript (no libraries, no build step), Node 26 for tests only, POSIX sh.

**Spec:** `docs/superpowers/specs/2026-12-18-level-editor-design.md`

## Global Constraints

- One HTML file with its data embedded, no server, works offline; it never writes to the repository.
- Python and JavaScript must give byte-identical 512-byte records for every map, and the same error text for every rejected map.
- The full build stays strict: `tools/build_gauntlet.sh` without `--disk-only` must still fail on any difference from the original disks.
- Both disks stay identical with the shipped `data/levels.txt` (all command form).
- Original levels in the editor come from `resources/d1_Level_Data/_datafork` (the 1989 disk), not from `data/levels.txt`.
- Save writes the level as a `map` block in the format `levels.py tomap` writes, keeping the record's `spare` line, and leaves every other record of the loaded file byte for byte as it was.
- Default record number: 1.
- Python tools run with `.venv/bin/python`; tests are plain scripts in `tools/` that exit non-zero on failure (the repo has no test framework).

## Review Focus

- A `levels.txt` that is not the project's (wrong level count, garbage): load must refuse with a message and leave the current drawing alone. Test in Task 2 (`parseLevels` throws `levels.txt line N: …`) and Task 4 (load handler shows it).
- A level with errors when Save is pressed: the page asks before writing it. Test in Task 4.
- Painting the wrap row/column (row 32, column 32 on screen) must paint row 0 / column 0. Test in Task 4.
- Too many different monster/generator strengths for the legend letters (more than 24 of a kind): `mapBlock` must throw a clear error, not write a broken map. Test in Task 2 and in Python (`map_block` already raises `StopIteration`; make both say `too many kinds of objects for the legend`).
- A loaded command-form level that is too large or misread is shown anyway (it came from a valid file); only drawn changes are checked. Test in Task 4.

---

### Task 1: Deterministic segment reorder in Python

**Files:**
- Modify: `tools/levels.py` (`reorder`, around line 263; `map_block` legend letter choice, around line 188)
- Create: `tools/test_levels_maps.py`

**Interfaces:**
- Produces: `levels.shuffle32(seed: int)` returning a generator object `g` with `g.below(n: int) -> int` (0 ≤ result < n). Algorithm (copy exactly into Task 2):

```python
class shuffle32:                      # xorshift32; seed 0 becomes 1
    def __init__(self, seed): self.s = (seed & 0xFFFFFFFF) or 1
    def below(self, n):
        s = self.s; s ^= (s << 13) & 0xFFFFFFFF; s ^= s >> 17; s ^= (s << 5) & 0xFFFFFFFF
        self.s = s; return s % n
```

  `reorder` shuffles with Fisher–Yates: `for i in range(len(segs) - 1, 0, -1): j = g.below(i + 1); segs[i], segs[j] = segs[j], segs[i]`, 500 tries as now, seed unchanged (`len(cmds)`).
- Produces: `map_block` raises `ValueError('too many kinds of objects for the legend')` when no letter is free.

- [ ] **Step 1: Write the failing test** `tools/test_levels_maps.py`: for n in 1..127, `tomap` a copy of `data/levels.txt` for that level, `encode` it, assert `final_state(new)[0] == final_state(orig)[0]`; assert `encode(data/levels.txt)` equals `resources/d1_Level_Data/_datafork`; assert `'random' not in inspect.getsource(levels.reorder)`; assert `map_block` on a record with 25 different ghost strengths raises `ValueError` whose text is `too many kinds of objects for the legend` (build the record with `encode` of a small map whose legend uses codes 64–66 and 32–46 repeated across 25 codes; any 25 distinct non-fixed codes 64–98 will do).
- [ ] **Step 2: Run it:** `.venv/bin/python tools/test_levels_maps.py` → FAIL on the `random` and `ValueError` checks.
- [ ] **Step 3: Implement** `shuffle32` and the new `reorder`; make `map_block`'s `next(...)` fall back to raising the `ValueError`.
- [ ] **Step 4: Run it again** → PASS, and `.venv/bin/python tools/mkdisk.py build 1 build/out_mvm1/app/Gauntlet.bin "build/out_mvm1/Gauntlet - Disk 1.dsk"` still ends `every file IDENTICAL`.
- [ ] **Step 5: Commit** `tools/levels.py tools/test_levels_maps.py` — "levels.py: deterministic segment reorder (portable to JavaScript)".

### Task 2: `tools/levels.js`, the map compiler in JavaScript

**Files:**
- Create: `tools/levels.js`
- Create: `tools/test_levels_js.py`

**Interfaces:**
- Consumes: Task 1's `shuffle32` algorithm and every rule of the Python map path (`walls`, `objects`, `final_state`, `compile_map`, `wall_commands`, `wall_bytes`, `reorder`, `object_commands`, `assemble`, `map_block`), ported line for line with the same names in camelCase.
- Produces, on a global `Levels` object (and `module.exports` under Node):
  - `Levels.compileMap(rows: string[32], legend: {[ch]: code}, spare: [int, int]) -> {ok: true, rec: Uint8Array(512), wallBytes: int, size: int} | {ok: false, error: string}`. `error` is exactly the Python `fail` text without the `levels.txt line N: ` prefix and with `level N: ` removed.
  - `Levels.finalState(rec: Uint8Array) -> {cells: Map<int y*32+x, ['wall', pen] | ['obj', code]>, left: bool, lost: [[x, y, code]]}`
  - `Levels.mapBlock(rec: Uint8Array) -> string[]` — the lines `map_block` writes, identical text.
  - `Levels.parseLevels(text: string) -> [{n, start: lineIndex, end: lineIndex, spare: [a, b], rec: Uint8Array}]` — every level of a `levels.txt`, map or command form, assembled; throws `Error('levels.txt line N: …')` with the Python message on bad input, including a level count other than 127.
  - `Levels.replaceLevel(text: string, n: int, block: string[], spare: [a, b]) -> string` — the file with level n's lines replaced by `level n`, the spare line when non-zero, and `block`; all other lines unchanged.
  - `Levels.FIXED`, `Levels.WALLCH`, `Levels.objname(code)` as in Python.

- [ ] **Step 1: Write the failing test** `tools/test_levels_js.py`. It writes a small Node driver to the scratch dir that `require`s `tools/levels.js`, and checks:
  - for every level 1..127 of `data/levels.txt` turned into a map with `levels.tomap`: Python `encode` record == JS `compileMap` record (byte for byte), and JS `mapBlock(rec)` == Python `map_block(rec)`;
  - `parseLevels(data/levels.txt)` records == Python `encode` output, all 127;
  - these broken maps give the same error text in both: no `@`; two `@`; top row with a `.`; unknown character `?`; 31 rows; a map whose walls need more than 255 bytes (a checkerboard of `#` over rows 1–31);
  - `replaceLevel(text, 1, mapBlock(rec1), spare)` then `parseLevels` gives the same 127 records as before, and lines outside level 1 are unchanged.
- [ ] **Step 2: Run it:** `.venv/bin/python tools/test_levels_js.py` → FAIL (`levels.js` missing).
- [ ] **Step 3: Implement** `tools/levels.js` as specified; no DOM access.
- [ ] **Step 4: Run it** → PASS (prints the number of levels and error cases compared).
- [ ] **Step 5: Commit** `tools/levels.js tools/test_levels_js.py` — "levels.js: the map compiler in JavaScript, held to levels.py by a parity test".

### Task 3: Quick disk build

**Files:**
- Modify: `tools/mkdisk.py` (`build`, the `__main__` block, the docstring)
- Modify: `tools/build_gauntlet.sh` (argument loop, header comment)
- Create: `tools/test_mkdisk_levels.py`

**Interfaces:**
- Produces: `mkdisk.build(n, app_bin, out, levels_text=None, allow_levels=False) -> bool`. With `allow_levels`, a difference only in `Level Data`'s data fork prints `changed (your levels)` for that file and the summary line `disk N "…": out -> identical to the original disk except Level Data`, and returns True; any other difference returns False as now. `levels_text` defaults to reading `data/levels.txt`.
- Produces: CLI `mkdisk.py build N app.bin out.dsk [--levels-may-change]`.
- Produces: `tools/build_gauntlet.sh [--color] --slot N --disk-only`: no asm check, no compile; app = `$OUT/app/$APPNAME.bin` if it exists, else `macbinary/disk1/Gauntlet.bin` or `macbinary/disk2/Gauntlet_(Color).bin`; runs `mkdisk.py build … --levels-may-change`; prints which app it used.

- [ ] **Step 1: Write the failing test** `tools/test_mkdisk_levels.py`: with the original app from `macbinary/`, `build(1, app, tmp, levels_text=orig, allow_levels=True)` is True; with level 1's text replaced by a map that adds one key, `allow_levels=True` is True and the output contains `except Level Data`; the same with `allow_levels=False` is False.
- [ ] **Step 2: Run it** → FAIL (unexpected keyword).
- [ ] **Step 3: Implement** the `mkdisk.py` and `build_gauntlet.sh` changes.
- [ ] **Step 4: Run it** → PASS; then `sh tools/build_gauntlet.sh --slot 1 --disk-only` and `sh tools/build_gauntlet.sh --color --slot 2 --disk-only` each finish in under 30 s and report the disk identical.
- [ ] **Step 5: Commit** — "build: --disk-only writes the floppy without compiling, allowing changed levels".

### Task 4: The editor page

**Files:**
- Modify: `tools/build_viewer.py` (move the atlas building into `atlases() -> dict` with keys `tiles, sprites, nObj, ctiles, csprites, floorN, wallN`; `build_viewer.py` keeps writing the same `map_viewer.html`, byte for byte)
- Create: `tools/build_editor.py`
- Create: `tools/editor_template.html`
- Create: `level_editor.html` (built)

**Interfaces:**
- Consumes: Task 2's `Levels` API; `build_viewer.atlases()`; the viewer's `autotile`, `tileXY`, `sprIndex` and `CAT` descriptions (copy them into the template; they are page code).
- Produces: `level_editor.html`, data embedded as `const DATA = {...atlases, levelsJs: <source of levels.js inlined as a script>, originals: [127 × base64 512-byte records from resources/d1_Level_Data/_datafork]}`.

Page behaviour (all from the spec's "The page" section):
- Grid 33×33 cells of 24 px, cell values from `finalState` turned into the game's cell numbers and auto-tiled; floor and wall style from the record number (`(n−1) % 8`, `⌊(n−1)/4⌋ % 6`); B&W / Color toggle; wrap row and column dimmed and paintable (they edit row 0 / column 0).
- Palette: every brush from the spec's Goals list; generators and monsters each as type × strength 1–3. Tools: draw (drag), line, box, erase (right-click or floor brush). Undo/redo stack of whole-level snapshots.
- After each change (debounced) `compileMap` runs; the status bar shows `Walls x/255`, `Record y/512` and either `OK` or the error.
- Open: record selector (1–127) loads `originals[n-1]`; "Open levels.txt" file input runs `parseLevels`, keeps the text, and loads the selected record from it; "Empty" = top row and column 0 wall, `@` at 2,2.
- When an opened level's `finalState().lost` is not empty, show a notice listing them.
- Save (enabled after a file is loaded): if the level has errors, `confirm()` first; then download `levels.txt` = `replaceLevel(text, n, mapBlock(rec), spare)`. Copy level: the same block on the clipboard.
- Draft in `localStorage` key `gauntlet-editor-draft` (record number, cells, spare); restored on load.

- [ ] **Step 1: Refactor** `build_viewer.py` into `atlases()`; run it; `md5` of `map_viewer.html` unchanged.
- [ ] **Step 2: Write** `build_editor.py` and `editor_template.html`; run `.venv/bin/python tools/build_editor.py` → prints `level_editor.html N bytes`.
- [ ] **Step 3: Check in the browser pane** (`file://…/level_editor.html`), each by JavaScript in the page plus a screenshot:
  - record 1 opens and looks like `map_viewer.html` level 1; status `OK`;
  - painting a key at row 32 col 5 (the wrap row) sets row 0 col 5 → status shows the top-row error;
  - erasing `@` gives the no-start error; undo restores it;
  - loading a garbage file shows the parse error and keeps the drawing;
  - loading `data/levels.txt`, adding 3 keys to record 1 and saving produces a file whose only changed lines are level 1's; `.venv/bin/python tools/levels.py check` on it succeeds; Save with an error present asks first;
  - opening record 117 shows the lost-ghosts notice;
  - reload restores the draft.
- [ ] **Step 4: Play-test path:** copy the saved file over `data/levels.txt` in a scratch checkout copy (not the repo's), or run Task 3's `--disk-only` with it via `mkdisk.build(..., levels_text=...)`; disk reported `except Level Data`. Restore nothing in the repo (it was never changed).
- [ ] **Step 5: Commit** `tools/build_viewer.py tools/build_editor.py tools/editor_template.html level_editor.html` — "Level editor in the browser".

### Task 5: Docs

**Files:**
- Modify: `README.md` (layout table row for `level_editor.html`; Building: `--disk-only`; a short "Designing levels" paragraph: open the page, load `data/levels.txt`, save, copy over `data/levels.txt`, `--disk-only`, boot the floppy)
- Modify: `ANALYSIS.md` §4 "Level source" (the editor and `levels.js` parity test) and §7 files list

- [ ] **Step 1: Write** the doc changes.
- [ ] **Step 2: Run** all three tests and both `--disk-only` builds once more → all pass.
- [ ] **Step 3: Commit and push** — "Docs: level editor and quick disk build".
