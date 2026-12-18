# Level editor in the browser: design

## Intent

Design new Gauntlet levels and play them on the Mac. The page lets you paint a 32×32 level with the game's own tiles and sprites. It tells you while you draw whether the level fits the game's limits, and it saves the level into `data/levels.txt`, so the normal build (`tools/build_gauntlet.sh`) puts it on a floppy you boot in Mini vMac.

## Goals

- Paint every kind of cell a level can hold: wall, door, exit wall, both connector kinds, treasure, food (2), potions (2), amulet, key, generators (5 types × 3 strengths), monsters (5 types × 3 strengths), Death, player start, exits (normal, to 4, to 8), trap, transporter, breakable wall, floor.
- Show the level as the game draws it: walls joined up, floor shadows, the record's floor and wall style, the wrap-around edge, black and white or Color.
- Check as you draw, with the same answer the build will give:
  - wall bytes used, of 255; record bytes used, of 512;
  - errors: no player start, more than one, top row not all wall, no commands found that the game reads back as this map;
  - a notice when an opened level loses something in map form (a monster under the top or left border, as in record 117); drawn levels cannot hit this, because a monster in column 0 simply turns the left border off.
- Open any of the 127 original levels (as on the 1989 disk), a level from a `levels.txt` you load, or an empty level.
- Save: load your current `data/levels.txt` once, then download it with the chosen record replaced by the drawn level; every other record stays exactly as it was. Without a loaded file, "Copy level" copies one level's block to the clipboard.

## Non-goals

- Playing or simulating the game in the browser.
- Editing levels in command form (`goto` / `step` / `put` / `skip`), the spare header bits or the unread tail bytes.
- Adding records: there are 127, a new level replaces one.

## Anti-goals

- The page must never accept a level that the build then rejects, or reject one the build accepts.
- The full build must stay strict: it still fails on any difference from the original disks.
- The page must not change anything in the repository by itself; the shipped `levels.txt` stays as it is until you save over it.

## Constraints

- Shareable as a standalone page, like `map_viewer.html`: one HTML file with its data embedded, no server, works offline.
- The wall and object encoder lives in `tools/levels.py` (`compile_map`, `wall_commands`, `reorder`, `object_commands`, `assemble`, and the decoders `walls` / `objects` / `final_state` they verify with).
- `reorder` uses Python's `random.Random`, whose sequence a browser cannot reproduce.
- Graphics come from the sources through `tools/sources.py`, as for the other pages.

## Approaches

1. **Local editor served by Python, running `levels.py` itself.** One encoder, exact checks, can write `data/levels.txt` directly. Needs a command to start it and only runs on this Mac.
2. **Standalone page with the encoder ported to JavaScript.** Runs anywhere and can be shared; checks instantly. Costs a second copy of the encoder, which must always agree with the Python one.
3. **Standalone page without checks.** Quickest, but busy levels fail only at build time.

**Picked: 2.** The second copy is kept honest by a test that runs both encoders on all 127 levels and requires byte-identical records.

## The design

### Files

| File | What it is |
|---|---|
| `tools/levels.js` | The map compiler in JavaScript: a line-for-line port of the Python map path (`compile_map` and everything it calls, plus the decoders it checks with). No page code. |
| `tools/editor_template.html` | The editor page: layout, drawing, palette, status, open and save. |
| `tools/build_editor.py` | Builds `level_editor.html`: embeds `levels.js`, the tile and sprite sheets (as `build_viewer.py` makes them) and the 127 original levels as drawn maps, decoded from `Level Data` on the original disk image (not from `data/levels.txt`, so a saved edit never replaces an original in the page). |
| `level_editor.html` | The built page, next to `map_viewer.html`. |
| `tools/test_levels_js.py` | Parity test: converts every level to a map, compiles it with Python and with `levels.js` (run by `node`), and requires identical 512-byte records and identical error messages for a set of broken maps. |

### Quick disk build

`tools/build_gauntlet.sh --disk-only [--color] --slot N` writes the floppy in seconds, without compiling:

- It uses the application from the last full build in that slot, or the original application from the disk image if there is none (they are byte-identical).
- It encodes `data/levels.txt` and compiles the sound file as the full build does, through `tools/mkdisk.py`.
- It lists each file as identical or changed and exits successfully when only `Level Data` changed; any other difference still fails.

The full build is unchanged and stays strict.

### One change to `levels.py`

`reorder` gets a small deterministic shuffle (a fixed 32-bit generator and Fisher–Yates) in place of `random.Random`, written the same way in both languages. Only levels in map form are affected; the shipped `levels.txt` is all commands, so both disks stay identical.

### The page

```
+------------------------------------------------------------+
| Record [ 1 v]  Open: [original v] [levels.txt...] [Empty]  |
| Look: (B&W) (Color)   Undo  Redo                           |
+--------------------------------------+---------------------+
|                                      | Palette             |
|   33 x 33 cells, real tiles,         |  walls / doors      |
|   wrap row and column dimmed         |  items              |
|                                      |  generators x3      |
|                                      |  monsters x3        |
|                                      |  exits, special     |
|                                      | Tool: draw line box |
+--------------------------------------+---------------------+
| Walls 143/255  Record 391/512   OK  / errors and warnings  |
| [Save levels.txt]  [Copy level]                            |
+------------------------------------------------------------+
```

- **Tools:** draw (click and drag), line, filled box, and erase (right-click or the floor brush). Undo and redo. The wrap row and column mirror row 0 and column 0 and can be painted.
- **Record number** sets the floor and wall style the game will use, and where the level goes when saved. Default 1: levels 1–7 are always played in order and never mirrored, so record 1 is the first level of a new game.
- **Checks** run the JavaScript compiler after each change (debounced). A failed level stays editable; Save warns and asks before writing a level with errors.
- **Opening `levels.txt`** reads both forms: map blocks directly, and command levels by running their commands (no bytes involved).
- **Saving** needs your `levels.txt` loaded first (the page has no copy of it, and writing all records as maps would change every record). It writes the level as a `map` block with legend lines, in the format `levels.py tomap` writes, and keeps the record's `spare` line.
- **Draft:** the current level is kept in the browser's local storage, so a reload loses nothing.

## Calls made while writing this (check these)

- The quick disk build is a `--disk-only` option of the existing build script, not a new script.

- Save works on a `levels.txt` you load, so earlier edits to other records survive.
- "Original" levels come from the 1989 disk, not from the current `data/levels.txt`.
- The left border stays derived from column 0, as `levels.py` does; there is no separate setting.

## Left to the builder

- Palette layout, icons and tooltips (reuse the viewer's descriptions).
- Keyboard shortcuts.
- Whether the box tool fills or draws an outline (both are cheap).
- Debounce timing for the checks.
