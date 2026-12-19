# Gauntlet for the Macintosh (Mindscape / Tengen, 1989): analysis

The source is two Applesauce A2R flux captures, imaged by 4am on 2020‑01‑09. Both decode to 800K HFS disks with no bad sectors.

## 1. Media

| Disk | Volume | Files |
|---|---|---|
| 1 | `GAUNTLET` | `Gauntlet` (APPL/IRON, B&W, rsrc 326,626 B), `Gauntlet.snds`, `Level Data`, `Desktop` |
| 2 | `Gauntlet (Color)` | `Gauntlet (Color)` (APPL/IRON, Mac II 16‑color, rsrc 352,224 B), `Gauntlet.snds`, `Level Data`, `Desktop` |

- **Format:** standard Mac GCR, format byte `$22` (double‑sided, 2:1 interleave), 12→8 sectors per track by speed zone.
- **No copy protection.** All 1600 sectors per disk decode with valid checksums. The flux shows no non‑standard tracks, and the code has no key‑disk, serial or manual check.
- **Identical on both disks:** `Level Data` is byte‑identical, and `Gauntlet.snds` has identical resources; its two copies differ only in 121 bytes of leftover memory in the fork header and map handles, and in the Finder metadata.
- **Credits:** the `IRON` signature resources read "Gauntlet ©1985, 1989 Tengen" (B&W) and "Atari™ Gauntlet ©1989, 1986 Tengen" (Color). `SIZE` asks for 675,840 bytes (660 KB).

## 2. Program structure

How the parts work together (layers, states, the world model, one frame, rendering, memory) is described in [ARCHITECTURE.md](ARCHITECTURE.md).

The main logic is compiled Pascal (A6 stack frames, no symbols). Graphics routines are hand‑written 68000 assembly with old‑style MacsBug names.

**Compiler: Borland Turbo Pascal for the Macintosh 1.1** (November 1987, from [WinWorld](https://winworldpc.com/product/turbo-pascal/1x-mac), in `~/Downloads/Think Pascal/Turbo Pascal Mac 1.1/`). Turbo Pascal links its runtime and toolbox glue, taken from the compiler application itself, into CODE 1 ahead of the program. Gauntlet's CODE 1 (B&W build, 8,864 bytes) matches the `Turbo 1.1` application in 8,597 bytes using 8‑byte windows; the multiply, divide and string routines at $0000 sit there as one block at resource‑fork offset $CF5C. The only unmatched part is the last 267 bytes ($2195–$22A0): Gauntlet's own start‑up code, a chain of `JSR n(A5)` calls into its jump table. The Color build's CODE 1 matches equally (8,594 of 8,842). `UnitMover`, a program built with Turbo, contains 7,288 of the same bytes. Turbo 1.1 also shipped the Mac II interfaces the Color build needs. The earlier **Turbo Pascal 1.00A** (November 1986, also from WinWorld, in `~/Downloads/Think Pascal/Turbo Pascal Mac 1.00A/`) matches only 8,028 bytes of either build: 45 bytes of the runtime at $04AF and many 4–8‑byte spots in the glue from $0514 on differ. Only 17 of the 34 aligned 256‑byte blocks occur in it, against 30 for 1.1. So both builds were linked with 1.1.

Compilers ruled out first, with `tools/compiler_id/`:
- **Lightspeed/THINK Pascal 1.0, 2.0/2.0.3 and 4.5:** their programs have jump‑table entry 0 = `JMP n(A5)` and CODE 1 at jump‑table offset 8, followed by THINK's runtime; none of Gauntlet's runtime occurs in their libraries. Their `Interface.lib` glue matches partly, because all these products carried Apple's interface code.
- **Macintosh Pascal:** an interpreter that cannot build applications.
- **MPW Pascal 2.0.2:** the same runtime routine names, but different code (`%I_MUL4` takes stack operands, Gauntlet's multiply uses D0/D1).
- **TML Pascal 2.0:** none of the runtime code; its programs start CODE 1 with a `JMP` to the main program.

| B&W seg | Role |
|---|---|
| CODE 1 | Pascal runtime and glue. Main program state machine (menu / start / play / quit) |
| CODE 2 | Startup: toolbox init, 512×342 window, offscreen buffer, loads `maps` and `GSND`, installs sound VBL task |
| CODE 3 | `LOADBLOC` `DRAWBLOC`: 24×24 tile blitter |
| CODE 4 | `LOADSPRI` `DRAWSPRI`: masked 32×32 sprite blitter (unrolled, 26 KB) |
| CODE 5 | `LOADSCRO` `SCROLL`: playfield scroller |
| CODE 6 | Screen and HUD: `COPYTOSC`, floor/wall loaders, score/clock digits, intro and treasure‑room screens |
| CODE 7 | Event loop, menus, dialogs, new/load/save game |
| CODE 8 | Object placement, monster spawning, damage, sound triggers |
| CODE 9 | Level loader, map mirroring, treasure‑room generator |
| CODE 10 | Monster AI (see section 6) |
| CODE 11 | Keyboard/mouse input, pickups, potions, exits |
| CODE 12 | Game loop, segment preloader, music |

**Color build** (matched against B&W in Ghidra by instruction sequence, then by call sites; 72 functions named):

| Color seg | B&W equivalent |
|---|---|
| CODE 1–4 | CODE 1–4 (startup in CODE 2 rewritten; blitters redone for 4‑bit pixels) |
| CODE 5 | CODE 5 + 6 merged (scroll entry point, screen/HUD, floor/wall loaders) |
| CODE 6–11 | CODE 7–12 |

- The game logic is the same: level decoding, object placement, monster AI and pickups are instruction‑for‑instruction identical apart from removed drawing calls and the few changes listed under "B&W and Color compared" below, and in Color CODE 7–9 even sit at the same segment offsets as in B&W CODE 8–10.
- Tiles are 24×24 at 4 bits per pixel, so the tile table steps $120 bytes per cell instead of 72; the table itself is at the same global (A5−$550A).
- The MacsBug names are gone, so the Color names were carried over from the B&W program.
- Startup reads the screen PixMap's `pixelSize`. Anything other than 4 shows DLOG 3000 ("Mac II Gauntlet will only run with sixteen colors…") and quits.
- Frames are built in an 87,552‑byte offscreen (342 rows × 256 rowBytes) and copied with `CopyBits`.
- **Drawing routines (CODE 3–5).** These were rewritten for 4‑bit pixels, so instruction matching could not pair them. Instead, `tools/ghidra/pair_by_calls.py` lines up the call lists of functions named in both builds, and each pair was then checked by reading the code. `NameColorDrawing.java` applies the names:

  | Color | Name | What it does |
  |---|---|---|
  | $30014 | `DRAWBLOC` | 24×24 tile into the offscreen |
  | $40014 | `DRAWSPRI` | 32×32 sprite into the offscreen; bytes equal to $77 are skipped |
  | $50014 / $5003e | `COPYFROM` / `COPYTOSC` | `CopyBits` window → offscreen / offscreen → window |
  | $51710 | `REQUESTS` | set the port, then offscreen → window |
  | $5089a / $508fe | `DrawGlyph16` / `DrawGlyph12` | new: `CopyBits` one 16×16 or 12×16 glyph into the offscreen |
  | $5082a | `EraseStatusGlyph` | new: fill a 16×16 or 12×16 rect (used by `HIDEPOIN`, `ERASEITE`) |
  | $50a1c / $50a7c / $50b40 | `DRAW2DIG` / `DRAW4DIG` / `DRAW6DIG` | numbers, now via `DrawGlyph16` instead of B&W's inline bit copying |
  | $509c0 | `DrawNumberRecursive` | new recursive number printer; nothing calls it: dead code |
  | $50cf2 / $50d52 | `DrawLevelPanel` / `ClearLevelPanel` | new: the level panel (PICT 9008 + number) at the bottom right, split out of B&W `INTROSCR` |
  | $50da6 / $50e9c | `DRAWITEM` / `ERASEITE` | inventory marks and power‑up icons in the status panel |
  | $514ce | `SPLASHSC` | title and credits splash |

  B&W `SCROLL`, `ERASESPR`, `HIDEPOIN` and `DRAWCODE` have no Color counterpart (the Color `ERASECLO` is a rewrite with `EraseStatusGlyph`): the Color `GameLoop` calls `DRAWSCRE` (redraw every visible tile) each frame where B&W scrolls the offscreen, and Color code that removes an object never calls a sprite eraser.

### B&W and Color compared

Found by comparing the two recreated sources procedure by procedure (comments ignored) and the two applications resource by resource. Of the 150 procedures both builds have, the differences are almost all drawing calls removed (`ERASESPR`, the tile redraws under moving monsters and shots, `Scroll`); the rules of play are the same.

| | B&W | Color |
|---|---|---|
| Machine | any Mac, 1‑bit screen | Mac II in 16 colours; anything else gets DLOG 3000, at start‑up (then quits) and on every File menu command |
| Drawing | scrolls the offscreen and erases sprites | redraws every visible tile each frame (`DRAWSCRE`) |
| Sprites | 32×32 | 16×16, pixel‑doubled to 32×32 at load; colour 7 transparent |
| Palette | none | `CLUT` 1001 (title and menus) and 1000 (play), set by `SetScreenColors` |
| Level number | intro screen only | also a panel at the bottom right during play (`DrawLevelPanel`, PICT 9008) |
| `IRON` string | "Gauntlet ©1985, 1989 Tengen" | "Atari™ Gauntlet ©1989, 1986 Tengen" |

Differences in behaviour:

- **Idle timer:** when a ghost, Death or a monster's melee hurts a player (`UpdateMonsters`, `MonsterStepChase`), Color resets the timer to 512 instead of 384, so the level opens up later while monsters are hitting. Three of B&W's thirteen 384s became 512; everywhere else both builds use 384, and 256 when a monster's shot hits.
- **End of play:** whenever the frame loop ends (level done, Esc, game over), the Color `GameLoop` waits until every sound and speech has finished (`while gCurSound > 0`, `while gCurPrio > 0`).
- **Sounds:** `HeartBeat` has priority 30 instead of 60. B&W saves the sound volume at start (`GetSoundVol`) and restores it on quit; Color never touches it. Color calls `SysBeep(1)` at start‑up and also loads `Magic` into slots 20 and 23 (priority 0); no Color code plays those slots.
- **Level file:** B&W opens `Level Data` with `FSOpen` and quits to the Finder if that fails; Color opens it read‑only with `PBOpen` (`OpenLevelFile`) and ignores the error.
- **Cursor:** Color hides the cursor again every frame if the low‑memory `CrsrState` ($8D0) says it is visible.
- **Characters dialog:** both disable the same menu items after a character change; Color does it at once, B&W after the dialog closes.

Resources: 50 are byte‑identical (menus, fonts, icons, most dialogs). B&W alone has two dialogs no code shows, DLOG 1000 (Switcher, MacsBug, RAM caches and similar "will impede the performance of Gauntlet") and DLOG 6000 ("Please insert the disk: Gauntlet Disk Two"), plus its 1‑bit art. Color alone has DLOG 3000, the colour PICTs 9000–9008 and its 4‑bit art. DITL 1002 (controls) and 5000 (disk full) differ only in layout and wording. Four Color procedures are never called: `DRAWNUM` (except by itself), `RandomBelow`, `SaveWindowImage` and `LOADSCRE`; B&W has four as well (`DRAWCODE`, `DisableInGameItems`, `ProbeAhead`, `ProbeForTarget`; the last two are also uncalled in Color).

### Rendering and timing
- **Frame rate:** fixed by `TickCount` busy‑wait at 6 ticks per frame, about 10 fps. There is no VBL‑synced drawing.
- **B&W drawing:** goes into a 21,888‑byte 1‑bit offscreen (512×342, rowBytes 64). If the window sits at (0,0) on a 512‑pixel screen, `COPYTOSC` `BlockMove`s the buffer straight to `ScreenBase` ($824). Otherwise it uses `CopyBits`.
- **Scrolling:** the 336×336 playfield shifts in place in 8‑pixel steps. Only the newly exposed edge is redrawn with `DRAWBLOC`.
- **Background tasks:** DITL 1000 warns that Switcher, MacsBug, RAM caches, spoolers and network software slow the game.

### Input
GetKeys is read once per frame. Up to 2 players, each choosing one of 4 control schemes:

| Scheme | Move | Fire |
|---|---|---|
| Keypad | 7 8 9 / 4 6 / 1 2 3 | keypad 5 or 0 |
| Left keys | Q W E / A D / Z X C | S or Space |
| Right keys | U I O / J L / M , . | K or ; |
| Mouse | direction from pointer to player | button |

- **Magic potion:** Return (player 1) or Tab (player 2).
- **Back to menu:** Esc or `.
- **File menu:** Resume, **Resurrect** (unlimited continues on the current level), New, Load, Save, Quit.

### Sound
- **Slots, traced:** CODE 2 ($1268) loads each GSND by name into a numbered slot with a priority. `PlaySound(slot)` calls then name the sound for each event:

  | Slot | Sound (priority) | Played by |
  |---|---|---|
  | 1 | Exit (100) | stepping on an exit |
  | 2 | Magic (70) | `MagicBlast` |
  | 3 | Hit (40) | melee hits in `UpdateMonsters`, shot hits in `MoveShots` |
  | 4 | Ghost (40) | a ghost touching a player |
  | 6 | Door (60) | opening a door with a key, trap tiles, the idle timer |
  | 7 | Key (50) | two `PickupItem` branches (keys among them) |
  | 8 | Chest (20) | treasure and other pick‑ups |
  | 9 | Food (50) | food |
  | 10 | Lobber (40) | a lobber throwing |
  | 11 | Death (60) | Death draining a player |
  | 12 | Scream (100) | `PlayerDies` |
  | 13 | Transporter (60) | `UseTransporter` |
  | 14 | CountDown (30) | low health warning in `GameLoop` |
  | 15 | HeartBeat (60) | each second of the treasure‑room clock |
  | 16–17 | arrow / sword / axe / fireball (20) | shots by player 1 / 2, by class |
  | 18–20, 21–23 | ooh, ow (50), class name (150) | player 1, player 2 |
  | 24–28 | Welcome, …needs food badly, …is about to die, Your life force is running out, Shot the food (150) | speech |
- **Driver:** the old **Sound Driver**, not the Sound Manager.
- **Mixing:** a VBL task (every 2 ticks) keeps an async free‑form `_Write` to driver −4 running. Near the end of each buffer it patches the request to chain the next pending sound or silence, using a slot/priority table. Speech has the highest priority (150), then Exit (100), then Magic (70).
- **`GSND` format:** a raw `FFSynthRec`: `mode.w = 0`, `rate = $00005500` (≈7,389 Hz), then 8‑bit unsigned samples.
- **Contents:** 38 sounds, including weapon swishes, the "Welcome", "Warrior/Valkyrie/Wizard/Elf", "…needs food badly" and "…is about to die" speech, and 17.7 s of music. All are exported to `sounds/*.wav`; `sound.html` plays them, with each sound's slot, priority and the code that plays it.

### Source recreation (B&W build)

`src/` holds Turbo Pascal 1.1 source that compiles, in the real compiler running in an emulated Mac Plus, to **CODE 0–12 byte‑identical to the original** (all 193 jump‑table entries, 24,152 bytes of globals, 160 procedures, 118,482 bytes). `src/Gauntlet.pas` has the globals, types and main program; `src/segNN.inc` one file per segment. Build and compare with `sh tools/build_gauntlet.sh --slot 1` (scoreboard per segment and procedure). How it works and the compiler rules found by experiment: `docs/TURBO_RULES.md`, `docs/AGENT_GUIDE.md`, per‑segment notes in `docs/notes/`.
- The graphics routines (CODE 3–6) are Pascal compiled with `{$D+}` (hence the MacsBug names) whose inner loops are named INLINE procedures, expanded at every call site (the blitters appear 25 and 49 times). Turbo 1.1 has no inline assembler, so the original source had these as hex words, almost certainly assembled elsewhere and pasted in. In the recreation that machine code is real 68000 assembler: `src/asm/*.s` and `src_color/asm/*.s` (61 routines, macros for the size variants), assembled with vasm by `tools/asm2inc.py`, which writes the INLINE word lists and the code StuffHex strings into marked regions of the `.inc` files; the build checks that they are up to date.
- Bugs of the original reproduced on purpose (marked `sic` in the source): two sprite clipping cases without the buffer base (CODE 4), the level‑≥100 digit address added twice (CODE 6), file‑error tests `not err in [0]` that only catch −1 (CODE 7).
- **Color build:** `src_color/` (same layout) compiles to CODE 0–11 of `Gauntlet (Color)` byte‑identical (193 jump‑table entries, 24,908 bytes of globals, 163 procedures, 93,270 bytes); build with `sh tools/build_gauntlet.sh --slot 1 --color`. 84 procedures are the B&W source unchanged; the rest were adapted or written new (4‑bit tile and sprite blitters, colour ports, palette, glyph drawing). It is compiled with `{$D-}` (no MacsBug names), merges B&W's CODE 5 and 6 into one segment, and opens five colour ports; Turbo 1.1's own QuickDraw unit already has Color QuickDraw. Map and differences: `docs/COLOR_MAP.md`, notes in `docs/notes_color/`.
- The constant tables that the game builds at run time with `StuffHex` stay hex string literals in the source, as they must have been in the original. The sound and mouse VBL tasks, also built with `StuffHex`, come from `soundtask.s` and `mousetask.s`. Two oddities of the original code: the Color sprite blitter compares `cmp.b #$7777,d0` (both bytes of the immediate set, which an assembler only accepts with type checking off), and a `beq.s` in the sound task jumps into the middle of an instruction.
- **Names:** every procedure and global has a real name; `docs/NAMES.md` lists the 101 names given to former placeholders (`S07_0142` → `ShowAboutBox`, `g5D02` → `gCurLevel`, …). No placeholders remain. The generic record fields are named too (`pFrame`/`pDir`, `mFrame`/`mAction`; see NAMES.md), and every procedure and function in both sources, nested ones included, has a comment saying what it does, with the bugs and oddities found while reading (for example the Color `DRAWNUM`, never called, draws only the leading digit).
- **Whole application files:** both applications are rebuilt complete, byte‑identical to the shipped files (resource fork, empty data fork and Finder information; checked as MacBinary II against the disk images). The non‑CODE resources are source too: `src/Gauntlet.r` and `src_color/Gauntlet.r` (Rez syntax; dialogs, item lists, menus, bundle, colour tables and signature as text, icons and fonts as hex, pictures and sprite maps as PNG files in `rsrc/`, see §3). `tools/rez.py` compiles them into `Gauntlet.Rsrc`, and the program copies that into the application with `{$B+} {$T APPLIRON} {$R Gauntlet.Rsrc}`.
  - The developer made `Gauntlet.Rsrc` with **ResEdit**, not RMaker: every dialog has ResEdit's default title "New Dialog", and odd‑length dialog item texts are padded with leftover memory bytes instead of zeros. The physical order of the data in the fork is ResEdit's editing history (for example MENU 1000, SIZE, DITL 1002 and PICT 11000 sit at the end, after the sprite maps), recorded in `layout` statements.
  - **As RMaker sources:** `rmaker/` holds the same resources for RMaker 2.0, the resource compiler on the Turbo Pascal 1.1 disk (`tools/rmaker_src.py write`). What its machine code and the tests showed:
    - `TYPE DITL = GNRL` and `TYPE DLOG = GNRL` are ignored: RMaker looks for the type itself first, and these two stand before `GNRL` in its table. `MENU` stands behind it, so `TYPE MENU = GNRL` works. It is needed, because RMaker's own `MENU` format writes the resource ID (1000–1002) as the menu ID, and the game's menus have the IDs 1–3.
    - Hex data is limited to 65,535 bytes: each byte is added with `addq.w`, and at 64K the length starts again at 0, without a message. The `GSND` "Music" (130,854 bytes) is therefore compiled in two parts and joined with `.R`, which adds 32‑bit lengths.
    - Checked twice: with RMaker's code in a CPU emulator (`rmaker_src.py check`), and with RMaker on the emulated Mac in Mini vMac. Of the 245 resources, 215 are identical. The 17 `DLOG` have the flags `$FFFF` instead of `$0100`, and 13 `DITL` have other filler bytes; nothing else differs. Turbo Pascal also compiled both programs with RMaker's `Gauntlet.Rsrc`: the same comparison gives only these differences, and all CODE resources are identical. These two applications were not played.
  - Turbo's `{$R}` keeps the input file's layout: names, map order and data order are copied, and the CODE resources are appended at the end.
  - What Turbo cannot reproduce is leftover memory of the machine that built the original. It is recorded in `src/Gauntlet.stamp` and `src_color/Gauntlet.stamp` and put back by `tools/appfile.py`: the 240 bytes after the fork header (Turbo's file‑info buffer with leftover memory, the Finder icon position and the creation date), the map's handle and file reference number, the master‑pointer addresses of 21 (Color: 20) resources that were loaded when the file was written, and the Finder's name, 'inited' flag and dates.
  - **The Color version was compiled on a Mac II:** each of its 12 CODE resources has the same 64‑byte "name", read through a stray pointer, and the bytes are a run of Mac II ROM addresses ($4080xxxx) from the trap dispatch table. The B&W build has no such names.
  - Build both, including the comparison: `sh tools/build_gauntlet.sh --slot 1` and `sh tools/build_gauntlet.sh --slot 2 --color` (the build disk is 2 MB; an 800K disk is too small for the whole application).

## 3. Graphics (`maps` resources)

| Asset | B&W | Color |
|---|---|---|
| Heroes (War/Val/Wiz/Elf) | 32 frames, 32×32 1‑bit + separate `Shd` mask set | 32 frames, 16×16 4‑bit (index 7 = transparent) |
| Monsters (Ghost, Grunt, Demon, Lobber, Sorcerer, Death) | 24 frames, 32×32 + mask | 24 frames, 16×16 |
| Objects | 22 × 32×32: chests, food, key, cider, 7 potions, 3 bone‑pile generators, 3 transporter tiles | same, 16×16 |
| Shots | 56 × 32×32 | 56 × 16×16 |
| Floors | 8 sets × 22 tiles, 24×24 | same, 4‑bit |
| Walls | 6 sets × 19 tiles, 24×24 | same, 4‑bit |
| Extra tiles | `MazeMaps` (47 tiles incl. EXIT/EXIT 4/EXIT 8, traps) | `ExtraMaps` (6 tiles) |
| Title | 512×342 1‑bit full‑screen bitmap | PICT |
| Digits and power‑up symbols (`NumberMaps`, `SymbolMaps`) | 10 glyphs each, 16×16 1‑bit (`CopyDigit`, 32 bytes apart) | 10 glyphs each, 16×16 4‑bit (`CopyGlyph16`, 128 bytes apart); the key and potion marks are 12 pixels wide inside their glyph |
| Pointer (`PointerMaps`) | one 32×32 sprite + `PointerShdw` mask | one 32×32 4‑bit sprite |

- **Palette:** the Color build uses its own 16‑entry `CLUT 1000`.
- **Color sprites** are stored at 16×16 and pixel‑doubled to 32×32 when loaded; the Color sprite blitter draws 32 rows and skips any byte equal to $77, so colour 7 is transparent. Color tiles stay 24×24, and the tile bank is Floor (22) + Wall (19) + `ExtraMaps` (6: three exits, three transporters).
- **Pointer overread:** the loader copies 1,152 (B&W) or 4,608 (Color) bytes from the 128‑ or 512‑byte pointer resource, so it reads past the resource's end; only the first frame is ever drawn, so nothing shows.
- **As PNG:** `src/rsrc/` and `src_color/rsrc/` hold every `maps` resource as a PNG sheet (frames left to right, top to bottom; 1‑bit black and white, or 4‑bit indexed with `CLUT 1000`) and every PICT as a PNG plus a recipe (`PICT_n.txt`: the opcodes as hex, the band headers, which PackBits packer made it). `tools/art.py` converts both ways and `tools/rez.py` builds the resources from them, byte for byte. The pictures came from two packers: most encode a run of 3 or more bytes, PICT 9103 also a pair at the end of a row, and 2 of its rows match neither (the picture was probably patched by hand), so its recipe keeps those 2 as they were. An edited PNG may be saved as RGB, except Color PICT 9005, which draws three colours with two indices each and has to stay indexed.
- **Leftover from development:** CODE 2 still opens a separate `Gauntlet.maps` file (Color: `M2Gauntlet.maps`). Neither is on the disks: the open fails and the resources are found in the application, so the art was later merged into it. From the calls (`OpenResFile`, then `GetNamedResource('maps', name)`) it was an ordinary resource file holding the `maps` resources below.

### Format of the `maps` resources

Each resource is raw bitmap data: no header, size field, frame count or compression. Frames follow one another, rows top to bottom, the leftmost pixel in the highest bits. The sizes are hard-coded in the program, which finds the resources by name only; the IDs look arbitrary.

**B&W: 44 resources, 1 bit per pixel (1 = black)**

| Resources | Frame | Frames | Bytes per frame | Bytes |
|---|---|---|---|---|
| `Title` | 512×342 | 1 | 21,888 | 21,888 |
| `MazeMaps` | 24×24 | 47 | 72 | 3,384 |
| `Floor0`–`Floor7` | 24×24 | 22 | 72 | 1,584 |
| `Wall0`–`Wall5` | 24×24 | 19 | 72 | 1,368 |
| `Elf`, `Val`, `War`, `Wiz` + `PicMaps` / `ShdMaps` | 32×32 | 32 | 128 | 4,096 |
| `Ghost`, `Grunt`, `Sorcr`, `Lobbr`, `Demon`, `Death` + `PicMaps` / `ShdMaps` | 32×32 | 24 | 128 | 3,072 |
| `ObjPicMaps`, `ObjShdMaps` | 32×32 | 22 | 128 | 2,816 |
| `ShotPicMaps`, `ShotShdMaps` | 32×32 | 56 | 128 | 7,168 |
| `PointerMaps`, `PointerShdw` | 32×32 | 1 | 128 | 128 |
| `SymbolMaps`, `NumberMaps` | 16×16 | 10 | 32 | 320 |

The `Shd` resources are the sprite masks: the blitter computes `screen := (screen and mask) or picture`, so a 0 bit in the mask hides the background.

**Color: 30 resources, 4 bits per pixel** (two pixels per byte, the left one in the high half; indices into `CLUT 1000`)

| Resources | Frame | Frames | Bytes per frame | Bytes |
|---|---|---|---|---|
| `ExtraMaps` | 24×24 | 6 | 288 | 1,728 |
| `Floor0`–`Floor7` | 24×24 | 22 | 288 | 6,336 |
| `Wall0`–`Wall5` | 24×24 | 19 | 288 | 5,472 |
| the four heroes' `PicMaps` | 16×16 | 32 | 128 | 4,096 |
| the six monsters' `PicMaps` | 16×16 | 24 | 128 | 3,072 |
| `ObjPicMaps` | 16×16 | 22 | 128 | 2,816 |
| `ShotPicMaps` | 16×16 | 56 | 128 | 7,168 |
| `PointerMaps` | 32×32 | 1 | 512 | 512 |
| `SymbolMaps`, `NumberMaps` | 16×16 | 10 | 128 | 1,280 |

There are no `Shd` masks (colour 7 is transparent), no `MazeMaps` and no `Title` (a PICT instead).

**Frame order:** the eight directions run up, left, up‑left, down, down‑left, right, up‑right, down‑right. Heroes have 4 animation steps × 8 directions, monsters 3 × 8, shots 7 types × 8.

## 4. Level Data

The file is 127 records of 512 bytes (`Level Data`, 65,024 B). The record for level *n* is at offset (n−1)·512.

- **Map layout:** the game stores the 32×32 map column by column (index = y + 32·x), as the screen‑drawing loop in `GameLoop` shows. The map wraps in both directions: the screen drawing reads cells modulo 32 and the collision grid wraps modulo 96, so there is no bottom or right border of its own. Row 31 lies against the top wall and column 31 against the left wall, which is why the renders and the viewer repeat row 0 and column 0, dimmed, below and to the right. The first version of our decoder read it row by row in places, which swapped axes and gave broken walls.
- **Header:** byte 0 (+256 if byte 2 bit 7) = end of the object section; byte 1 bit 7 clear = draw a left border wall (rows 1–31); byte 3 = N, the wall‑stream length. The top row is always wall. Bits 0–6 of bytes 1 and 2 are never read.
- **After the objects:** the rest of each record is never read. It is leftover memory from whatever saved the file: zeros, fragments of other levels, and in several of the last records (117, 123–127) bytes that look like 6502 code.
- **Walls** (`DecodeWallStream` $904E8): a turtle‑graphics byte stream from byte 4 to N+4.
  - A step byte holds a 3‑bit direction (up, up‑right, right, down‑right, down, down‑left, left, up‑left, through a StuffHex table 1,9,8,C,4,6,2,3 into `g_DirVectors`) and a 5‑bit run (run+1 cells).
  - A move‑to pair is `x|pen<<5, y`. Whether the next bytes are a pair is decided by a look‑ahead over up to 4 bytes (same top‑3 bits).
  - Pens: 7 → wall (cell 22), 5/6 → trap wall (41: drawn as wall, removed by a trap tile), 1 → exit (57), 2/4 → door cells 12/16 (opened by a key). Pens 0 and 3 just move.
- **Objects** (`DecodeObjectStream`/`PlaceObjectCode` $907D0): run‑length coded, row‑major from N+4. Every placed code first clears its cell, so objects knock out walls under them; the borders are drawn after the objects, and each border cell overwrites its cell in the collision grid, which removes an item or generator there (a monster keeps its record).
  - The loop is `repeat … until i >= end`, and it reads the byte after a code before deciding. When the last code is followed by a byte below 19 that lies past the end, the game reads the pair as a run. Records 11, 45, 47, 70, 77, 82, 94 and 114 end that way. What it adds: 2 more keys in level 11 (row 31), 4 more grunt generators in 45, one more generator in 82 and in 114; the rest of those runs wraps into row 0, under the top wall. Our first decoders placed that last code once; they now follow the game.

  | Codes | Meaning |
  |---|---|
  | high bit set | skip (b&$7F)+1 cells |
  | < 19 as 2nd byte | repeat count (+2) |
  | 19 | treasure |
  | 20/21 | food |
  | 22/23 | potion |
  | 24 | amulet |
  | 31 | key |
  | 32–46 | 5 generator types × 3 strengths |
  | 47 | floor cell 8 (exit‑type tile) |
  | 48 | cell 60 (transporter) |
  | 49 | not handled by `PlaceObjectCode`: the cell is just cleared to floor. Used once, level 48 row 25 col 10, so it is a stray byte in the data |
  | 51 | cell 40, a breakable wall (collision type $FC) |
  | 64–98 | monsters at strength 1–3 (64 ghost, 72 grunt, 80 demon, 88 lobber, 96 sorcerer) |
  | 104 | Death (200 drain) |
  | 54/55/56 | exit / exit to 4 / exit to 8 (cells 57–59) |
  | 63 | player start (exactly once in every record) |

- **Auto‑tiling** after decoding:
  - `AutoTileWalls` ($910A4) adds a neighbour mask to every wall and trap-wall cell (1 = up, 2 = left, 4 = down, 8 = right): walls become cells 22–37, trap walls 41–56.
  - Floor shadows: `LoadLevel` then calls $815D6 for every floor cell 0–7, setting it to 1·(wall or trap wall to the left) + 2·(down‑left) + 4·(below), counting cells 22–56. Floor tiles 0–7 of each set are these drop‑shadow variants. (Our decoders missed this step until now; all renders and the viewer include it.)
  - `AutoTileDoors` ($91284) turns the door cells 11–21 into straight, corner and T pieces 11–20.
- **Tile table** (`InitGlobalsAndTileTable` $20180): each cell value points at a 24×24 tile in the `MazeMaps` bank.
  - `SelectFloorSet` copies Floor*n* over tiles 0–21. `SelectWallSet` copies Wall*n* over tiles 22–40.
  - Cells 0–40 use tile = cell. Trap walls 41–56 reuse the wall tiles 22–37. Cells 57–62 use the extra tiles 41–46 (EXIT, EXIT 4, EXIT 8, three transporter tiles).
- **Rendered maps:** `tools/render_levels.py` (B&W) and `tools/render_levels_color.py` (Color) render all 127 records to `images/levels/level_NNN.png` and `images/levels_color/level_NNN.png` (not kept in git; the level viewer shows them all), drawn with the real tiles and sprites, unmirrored. Check: only 2 of the 12,861 objects land on a wall cell (2,569 with the earlier, transposed decoder); with the end‑of‑stream runs above there are 12,869. `data/levels.txt` has the ASCII grids.
- **Level source:** `data/levels.txt` holds every record as commands (`goto x y pen`, `step dir n`, `put code *n`, `skip n`), plus the unread tail as hex and an ASCII grid as a comment. `tools/levels.py encode` rebuilds the 65,024‑byte file from it byte for byte, and `decode` writes it from the file. The encoder decodes what it wrote with the game's rules and refuses commands the game would read differently. A level can also be drawn: a `map` block of 32 rows (a character per cell, a legend for monsters and generators) replaces its commands, and the encoder finds commands for it. These follow the original author's habits: lines start at end points, wrap around the map, and run under objects that clear their cell anyway. Ambiguous joints between line segments are avoided by reordering the segments. `levels.py tomap levels.txt N` turns level N into a map. All 127 levels converted this way compile back to the same maps; the largest needs 500 of the 512 bytes. The one loss: level 117's two ghosts under the top wall, which a map cannot show.
- **Level editor:** `level_editor.html` (built by `tools/build_editor.py` from `tools/editor_template.html`) paints a level in the game's graphics and saves it into `levels.txt` as a map. It compiles the map as you draw with `tools/levels.js`, a line‑for‑line port of the map path of `levels.py` (including its segment shuffle, now a seeded xorshift so both languages agree). `tools/test_levels_js.py` checks that both give the same 512 bytes for all 127 levels, the same map text and the same error messages. `build_gauntlet.sh --disk-only` then writes a floppy with the new levels in under a second.
- **Interactive viewer:** `map_viewer.html` (built by `tools/build_viewer.py` from `tools/viewer_template.html`) shows every level in the Color or B&W graphics, with the game's mirroring, how each level gets picked, a few of the game's sounds, hover descriptions, per‑level counts and highlighting across all levels. Records 118–127 hold no monsters, lots of treasure and many exits: they are the treasure rooms.

## 5. Gameplay rules found in code

- **Health:**
  - Start 2000, −1 every 12 frames (about −0.8/s at 10 fps).
  - Below 100 the heartbeat/countdown warning plays.
  - Food gives +100 health (and +100 score). Poison does 100 damage and is meant to remove a potion power (see the bug below).
- **Score** (every write to the score field, traced in Ghidra):

  | Points | Event |
  |---|---|
  | +100 | picking up treasure, food, keys or potions |
  | +100 × treasures | end of a treasure room, per player (counter set in `PickupItem`, added in `GameLoop`) |
  | +25 | each melee blow on a monster (`UpdatePlayer`); each Magic hit on a monster (`MagicBlast`) |
  | +25 × strength | a monster killed by teleporting onto it (`TelefragMonster`) |
  | +10 | a ghost touching you (it dies), or you walking into a ghost |
  | +10 | each melee blow or Magic hit on a generator |
  | +1000 | Death killed by Magic or by teleporting onto it |
  | 0 | **killing anything with shots**: `MoveShots` never touches the score |

  `MagicBlast` keeps hitting a monster `magic` times even after it has died, so each hit still scores +25.
- **Character classes** (`InitPlayerClass` $71002 copies a 38‑byte hex string per class into the player record with StuffHex):

  | Class | Shield (+$0A) | Magic (+$0C) | Shot speed (+$0E) | Shot power (+$10) | Melee (+$12) |
  |---|---|---|---|---|---|
  | 0 Elf | 1 | 3 | 4 | 1 | 1 |
  | 1 Valkyrie | 3 | 2 | 3 | 1 | 1 |
  | 2 Warrior | 2 | 1 | 3 | 2 | 1 |
  | 3 Wizard | 0 | 4 | 3 | 1 | 1 |

  All classes start with 2000 health and capacity 10. The class order comes from the class names in CODE 2.
- **Combat:**
  - **Player shots** take shot power off a monster's strength; it dies at 0. Death is immune to shots. A generator takes one hit, or two if shot power ≥ 2. Each hit lowers a generator by one strength level, and a strength‑1 generator is destroyed.
  - **Melee** (walking into a monster) takes 1 off its strength and scores +25. With a melee value ≥ 2 (a Sword potion) the blow lands twice. More Sword potions add nothing.
  - **Magic** (`MagicBlast`, 15×15 cells around the view) hits every monster `magic` times and every generator `magic − 1` times.
  - **Damage to players** is reduced by shield. Monster fireballs and rocks do 10 − shield. A ghost does strength × (10 − shield). Grunt, demon and sorcerer melee does strength × 5, reduced by shield.
  - When health drops below 400, one of three warnings is picked at random (`seg8_019fe`).
- **Inventory:** capacity 10, keys and potions share it. An amulet gives invisibility for 256 frames.
- **Status panel items:** `DRAWITEM`/`ERASEITE` take the pickup type: 7 (key) and 10 (magic potion) are drawn as 12×16 tally marks, and 11–16 (the power potions) as 16×16 icons. Keys count rightwards from x = 324, potions leftwards from x = 512.
- **Pickups** (`PickupItem` $B1358; pickup type = object frame + 1):

  | Type | Item | Effect |
  |---|---|---|
  | 1–3 | treasure | +100 score, or counted in treasure rooms |
  | 4, 5, 8 | food, cider | +100 health, +100 score |
  | 9 | poisoned cider | 100 damage; clears the first potion‑power icon but never lowers its stat (bug) |
  | 6 | amulet | invisibility |
  | 7 | key | +1 key if there is room, +100 score |
  | 10 | magic potion | +1 potion if there is room, +100 score |
  | 11 | Shield potion | +1 to player field +$0A: damage taken is reduced by shield |
  | 12 | Manna potion | +1 to +$0C: number of Magic hits per potion use |
  | 13 | Lightning potion | +1 to +$0E: shot speed, 2×value steps per frame |
  | 14 | Bullseye potion | sets +$10: shot power (see the bug below) |
  | 15 | Sword potion (by icon) | +1 to +$12: melee value, read in `UpdatePlayer`; ≥2 makes each blow land twice |
  | 16 | Hand potion | capacity +5 |

  Each special potion applies once per player. A second copy is stored as an ordinary magic potion.
- **Player record:** 38 bytes at A5−$5B2C + player×38 (players 1 and 2): class +0, animation frame +1, facing direction +2, state +3 (1 walking, 2 firing, 3 melee, 4 leaving by an exit), power‑up owned flags +4..+9, Shield +$0A, Magic +$0C, shot speed +$0E, shot power +$10, melee +$12, capacity +$14, keys +$16, potions +$18, health +$1E (long), score +$22 (long).
- **Level order** (`PickNextLevel` $91C42, `InitNewGame` $72104, `SwapLevelOrder` $70FBA, `GameLoop`):
  - Levels 1–7 are fixed: level *n* of a game is record *n*.
  - A new game fills a table (A5−$1C0) with 1–117, then makes 1024 random swaps among entries 8–117. Level *n* ≥ 8 is record `table[(n−8) mod 110 + 8]`, so the shuffled order repeats every 110 levels.
  - **Five records are never played:** if the pick is 33, 54, 81, 99 or 115 (a Pascal set in `PickNextLevel`), it is replaced by `Random mod 113 + 5` (records 5–117), rerolled until it is none of the five. The skipped maps are complete: each has one start, working exits and only known codes, and nothing sets them apart from levels that are played (other levels also have transporters and breakable walls). The code tests the five numbers and nothing else, so the reason is not in the program or the data.
  - **Mirroring** (`LoadLevel`, records above 7, treasure rooms included): `MirrorMapA` (1 in 2) flips rows 1–31 top to bottom, then `MirrorMapB` (1 in 2) flips columns 1–31 left to right. Row 0 and column 0 stay put. The map is mirrored before `AutoTileWalls` runs, so walls still join up. The 96×96 collision grid is mirrored over units 3–95 (unit c ↔ 98 − c), which maps each cell's 3×3 block exactly onto the mirrored cell's, so objects stay on their cells. The player start is mirrored too.
  - **Level‑change extras**, rolled in `GameLoop` when the level just finished is the 8th or later:
    - 1 in 4: "Find the Hidden Potion". `LoadLevel` puts a random power potion (types 11–16) on a random free cell.
    - 1 in 4, rolled separately in `LoadLevel`: poisoned cider (type 9) on a random free cell.
    - 1 in 4 each: "Shots Now Hurt Other Players" (a player's shot does `DamagePlayer(other, 20, 2)`) or "Shots Now Stun Other Players" (calls the routine at jump‑table offset $60A instead, presumably the stun; not traced further). Otherwise a player's shot does no damage to the other player.
- **Special cells** (`UpdatePlayer` → $B20CA when a player steps on a cell):
  - **Exits** 57–59 put the player in the exit state (spinning down, sound slot 1). A normal exit leaves the *next level number* (A5−$5D04) at current + 1; **Exit 4** (cell 58) sets it to 4 and **Exit 8** (cell 59) to 8. From level 8 on, a level number is looked up in the shuffled order. Exit 4 and Exit 8 occur only in levels 1 (both) and 4 (Exit 8).
  - **Transporters** 60–62 (`UseTransporter` $B1A36, sound slot 13): the game searches the 15×15 cells on screen for the transporter nearest to the player by |dx| + |dy| (more than 6 px away, so not the one being stood on), then walks the rotation table to find a free cell next to it and moves the player there.
  - **Trap tiles** 8–10 (object code 47; $B0452, door sound): stepping on one turns every trap tile in the level into floor and removes every trap wall, fixing up the neighbouring trap walls' masks.
  - **Door with key** ($B0194, sound slot 6): uses one key and opens the whole connected door (cells 11–21).
- **Idle timer** (A5−$5D0E; the Color build resets it to 512 when a monster hurts a player, see above): set to 384 at level start and reset by `MoveShots` (a shot hits), `MagicBlast` and `UpdatePlayer`. `GameLoop` counts it down once per frame. At 192, $B0264 opens every door (cells 11–21) and takes away every loose key; at 0, $B0370 turns every wall and trap wall (cells 22–56) into an exit. So a stalled level eventually opens up.
- **Look:** floor style = (record−1) mod 8; wall style = ((record−1) div 4) mod 6.
- **Treasure rooms:** a new game sets the first to come after level 11–14 (`Random & 3` + 11), then each one sets the next 4–7 levels later. `LoadTreasureRoom` ($91F7A) loads record `Random mod 10 + 118` and sets a 30‑second timer. The treasure room does not count as a level.
- **Confirmed bug:** the Bullseye potion (type 14) does `bullseye := lightning + 1` instead of `bullseye := bullseye + 1` ($B18AE). Shot damage therefore depends on how many Lightning potions you hold, and a second Bullseye does nothing extra.
- **Confirmed bug, poison:** `PoisonRemovePower` ($B1252) loops over power slots 1–6 but compares the slot number with 11–16, so no branch ever matches. Poison clears the first owned power's flag and HUD icon, but the stat stays. The dead code would also have set shot power from shot speed, the same mix‑up as the Bullseye bug.
- **Saving and loading** (File menu: Load Game `seg7_022B6`, Save Game `seg7_028D6`):
  - Save asks "Save Game As:", creates a file of type `GNSG`, creator `IRON` (the application's signature), and writes 29 blocks of global memory back to back. There is no header, version or checksum; Load reads the same blocks in the same order. Total 13,923 bytes (B&W build). The block order and sizes are exact; the descriptions of the small blocks are best guesses from how the code uses them:

    | Bytes | A5 offset / address | Contents |
    |---|---|---|
    | 1024 | map | the 32×32 cell map |
    | 9216 | collision grid | the 96×96 object grid (monsters, items, generators) |
    | 3136 | $1FB0F8 | monster table |
    | 76 | $1FA4FA | the two 38‑byte player records |
    | 192 | $1FB038 | shots |
    | 240 | $1FFE42 | further object state |
    | 4, 1, 1 | $1FAC02, $1FAC01, $1FAC00 | scroll position and view flags |
    | 4 | $1FABFC | frame counter |
    | 1, 2, 2, 2 | $1FA30D, $1FA30A, $1FA308, $1FA306 | treasure‑room flag and counters |
    | 1 × 4 | $1FA305..$1FA302 | per‑player flags |
    | 1, 1 | $1FA1E6, $1FA1E5 | the two players' control schemes (0 mouse, 1 keypad, 2 left‑hand keys, 3 right‑hand keys, 4 = nobody) |
    | 2, 2 | $1FA2FE, $1FA2FC | current and next level number |
    | 2, 2 | $1FA2FA, $1FA2F8 | level counters |
    | 2, 2 | invisibility timers | players 1 and 2 |
    | 2, 1, 1 | $1FA2F2, $1FA2F1, $1FA2F0 | idle timer and its flags |

  - The shuffled level order **is** saved: the 240‑byte block at $1FFE42 (A5−446) is the level‑order table, so a loaded game keeps its own order. (Found while recreating CODE 7's source; earlier versions of this file said the opposite.)
  - **Resurrect** (File menu, `seg7_01FFC`): brings back whichever player is missing. If player 1 is gone it re‑creates player 1 (its class unchanged; if its control scheme is 4, none, it gets `(other scheme + 1) mod 4`), with fresh stats from `InitPlayerClass`, beside player 2 and facing the same way; otherwise it does the same for player 2.
- **Unused dialogs:** DLOG 2000 ("insert Gaunt Data") and 6000 ("insert Gauntlet Disk Two") are never referenced. They are left over from an earlier multi‑disk layout.

## 6. Monster AI (CODE 10, traced in Ghidra)

**Monster record:** up to 193 monsters, 14 bytes each, at A5−$4F16 (`g_Monsters14b`). The slot number (32–224) is also what the monster writes into the 96×96 collision grid.

| Offset | Field |
|---|---|
| +0 | type (`mType`; 0 = free slot) |
| +1 | animation frame (`mFrame`): 0–3 walk cycle, 4 special‑action pose, 5 melee pose |
| +2 | strength (word; Death: 200 HP) |
| +4, +6 | position |
| +8 | facing direction |
| +9 | action (`mAction`): 1 walking, 2 special action (lobber throws, demon fires, sorcerer invisible), 3 melee blow |
| +$0A | frame counter at spawn (long, `mStamp`; written, never read) |

**Monster types:**

| Type | Monster | Map codes | Generator object types |
|---|---|---|---|
| 1 | Ghost | 64–66 | 17–19 |
| 2 | Grunt | 72–74 | 20–22 |
| 3 | Sorcerer | 96–98 | 23–25 |
| 4 | Lobber | 88–90 | 26–28 |
| 5 | Demon | 80–82 | 29–31 |
| 6 | Death | 104 | none |

**Update scheduling** (`UpdateMonsters` $A0820, called once per frame):
- **Off‑screen monsters do nothing.** Only monsters inside the visible window are updated, and the rest are frozen until the screen scrolls to them.
- **Load balancing:** if fewer than 15 monsters were on screen last frame, all of them update every frame. Below 30, each updates every 2nd frame; otherwise every 4th frame (slot number vs. frame counter).

**Movement:**
- **Chasing:** `ChooseDirToNearestPlayer` targets the nearer player by Manhattan distance and ignores an invisible player. If both are invisible there is no target and the monster keeps its last direction.
  - The result is the up/down/left/right bits pointing straight at the target, so monsters move diagonally and greedily, with no pathfinding. That is why monsters pile up behind walls.
- **Stepping** (`MonsterStepChase` $A01B0): a diagonal move drops whichever axis is blocked by a wall, so monsters slide along walls. The three probe units at the leading edge are then checked: if free the monster moves, and if a player is there it attacks (below).
- **Fleeing:** lobbers use `MonsterStepFlee` ($A0558). It turns the chosen direction 180° through the `g_DirRotations` table, so lobbers run straight away from the nearest player and never melee.

**Per‑type behaviour** (Random & 7 each update while walking):

| Monster | 1–6 (75%) | 0 (12.5%) | 7 (12.5%) |
|---|---|---|---|
| Ghost, Grunt, Death | chase | chase | random sub‑direction |
| Sorcerer | chase | vanish: removed from the collision grid (so shots pass through), action state 2; reappears with chance 1/4 once its area is free | random sub‑direction |
| Demon | chase | wind up, then fire a fireball (projectile kind 5) from two units (16 px) ahead in its facing direction | random sub‑direction |
| Lobber | flee | wind up, then lob a rock (kind 6) at the nearer visible player's position (sound "Lobber") | random sub‑direction |

A sorcerer reappears only when the 2×2 area under it is free, and then with a 1‑in‑4 chance per update.

**Contact with a player:**
- **Ghost:** deals strength × 10 damage, dies, and gives the player +10 score (sound "Ghost").
- **Grunt, Demon, Sorcerer:** switch to a melee state. On the next update they hit for strength × 5 (sound "Hit").
- **Death:** drains 8 health per contact and loses 8 of its own 200 HP, so it dissolves after draining 200. Only magic kills it outright (+1000).

**Generators:**
- Each frame the game loop draws the visible cells. A generator in a visible cell has a 1‑in‑12 chance to call `GeneratorSpawn` ($C024C).
- `GeneratorSpawn` picks a random direction out of 8. If that neighbouring 2×2 area is free, it spawns that generator's monster type at strength (type − 14) mod 3 + 1. If the spot is blocked, nothing spawns that turn.
- At about 10 fps, a visible generator therefore spawns roughly once every 1.2 s, as long as there is room. Off‑screen generators never spawn.
- Up to 193 monsters can exist at once; spawning stops when every slot is full.

## 7. Folder contents

- **`src/`, `src_color/`:** the recreated source (§2, "Source recreation"). [docs/SOURCE.md](docs/SOURCE.md) describes it: segments, start-up, the main loop and `gState`, one frame, the globals, every procedure segment by segment, the assembler routines in `asm/` and `tools/asm2inc.py`, and the Color differences. `tools/srcindex.py` generates its call graph and global-use lines from the source.
- **`disk_images/`:** the original flux captures `Gauntlet - Disk 1.a2r` and `Gauntlet - Disk 2.a2r`, and `disk1.dsk`, `disk2.dsk` decoded from them (raw 819,200‑byte images) plus `.tags` (12‑byte sector tags).
- **`macbinary/`:** each file as MacBinary II (`tools/extract_disks.py` writes it and `resources/` from `disk_images/`).
- **`resources/`:** every resource dumped raw (`TYPE_ID.bin`).
- **`images/`:** (every sprite and tile sheet is in `src/rsrc/` and `src_color/rsrc/` as PNG)
  - `sprites_comparison.png`: the B&W and Color character sprites side by side; `level_010_bw_vs_color.png`: level 10 in both graphics sets.
- **`sounds/`:** all GSND sounds as WAV.
- **`data/`:** the other files of the disks: `Gauntlet.snds.r` (the sound file, compiled by `tools/rez.py` from `sounds/*.wav`), `levels.txt` (the levels, compiled by `tools/levels.py`), and `disk1.json`/`disk2.json` (volume, Finder information, leftover memory). `tools/mkdisk.py` builds both floppies from them and the built applications, and compares every file with the original disks; `build_gauntlet.sh` runs it last.
- **`sound.html`:** the sound player (built by `tools/build_sounds.py` from `tools/sounds_template.html`): every sound grouped by use, with waveform, slot, priority, where the game plays it, and a sentence maker for the two-part speech.
- **`map_viewer.html`:** the interactive level viewer (also kept as a private Claude artifact).
- **`level_editor.html`:** the level editor (see §4).
- **`sprites.html`:** the sprite browser (built by `tools/build_sprites.py` from `tools/sprites_template.html`, also a private Claude artifact): every hero, monster, shot and object frame in both builds, animated in the 8 directions. Frame order, from CODE 2: one frame per direction mask in the order 1, 2, 3, 4, 6, 8, 9, 12 (up, left, up‑left, down, down‑left, right, up‑right, down‑right); heroes have 4 rows (walk cycle f0 f1 f2 f1; f3 only while going down an exit), monsters 3, shots 7 types × 8. A readable article on the analysis and the reconstruction is a Claude doc, "Gauntlet for the Macintosh: taking it apart and putting it back together".
- **`images/levels/`:** the level renders (`level_NNN.png` here and in `images/levels_color/`) are made by the two render scripts and not kept in git.
- **Ghidra project** (`Gauntlet.gpr`, `Gauntlet.rep/`): `Gauntlet_BW_Mac.bin` and `Gauntlet_Color_Mac.bin`, both analysed with the `68000:BE:32:Macintosh` language and named from the source. They are flat 68000 images of the builds: each CODE segment at n·$10000, A5 = $200000, and the jump table patched to its loaded form. `tools/build_flat.py resources/d1_Gauntlet <out.bin>` recreates an image, plus its jump‑table symbol list, for a fresh import; `tools/ghidra/SetupMacApp.java` sets it up. The first pass's function exports and B&W→Color name matches (`bw_funcs.tsv`, `color_funcs.tsv`, `*_calls.tsv`, `color_names.tsv`) are in `research/recreation/colormap/`; `tools/colormap.py` reads them to regenerate `docs/COLOR_MAP.md`.
- **`tools/`:**
  - `a2r2dsk.py`: A2R flux → GCR → .dsk, with a PLL.
  - `extract_disks.py`: .dsk → `macbinary/` and `resources/` (both reproduced byte for byte).
  - `rsrc.py`: MacBinary and resource‑fork parser.
  - The level renderers, `render_color.py` (reads `CLUT 1000`) and `gsnd2wav.py`.
  - `levels.py`: `Level Data` ↔ `data/levels.txt` (see §4); `levels.js` is its map compiler for the level editor, and `test_levels_js.py`, `test_levels_maps.py` and `test_mkdisk_levels.py` test them.
  - `build_editor.py` + `editor_template.html`: the level editor.
  - `art.py`: `maps` and PICT resources ↔ PNG (see §3); `rez.py derez` uses it to write `rsrc/`.
  - `rmaker_src.py`: the resources as RMaker sources (`rmaker/`, see §2), with the check against RMaker itself; the check needs `unicorn` and the analysis of RMaker beside the Turbo Pascal 1.1 disk images.
  - `sources.py`: the resources and `Level Data` as the build makes them from `src*/` and `data/levels.txt`; the sprite browser, the level viewer and both level renderers read the game's data through it, so they show edits. Built from the unchanged sources, all their output is byte‑identical to what the original disks gave.
  - `disasm/`: the disassembler scripts. `dis.py <dir of CODE_n.bin> <out dir>` writes annotated objdump listings (trap names and jump‑table calls resolved; needs `m68k-elf-objdump`). The listings are no longer kept: the Ghidra project and the source replace them.
  - `build_flat.py`, `render_levels.py`, `render_levels_color.py`, `build_viewer.py` + `viewer_template.html`, and `ghidra/` (setup and naming scripts for the Ghidra project; `ExportFuncs.java` + `match_builds.py` + `ApplyColorNames.java` carry names from B&W to Color; `pair_by_calls.py` + `NameColorDrawing.java` name the rewritten Color drawing routines). Since the source recreation, `tools/ghidra_names.py` + `ghidra/GauntletSyncNames.java` copy the source into both programs. This covers:
    - every procedure's name, with its Pascal header, comment and source offset as the plate comment (the B&W build has 159 procedures, the Color build 162);
    - every global's name and type at its A5 offset;
    - the record types `PlayerRec`, `MonsterRec`, `ShotRec`, `DirProbe` and `SpriteSet`, plus the Toolbox records used (`Point`, `Rect`, `BitMap`, `VBLTask`);
    - the named constants of `Gauntlet.pas` as enums (`GameState`, `PlayerState`, `MonsterType`, `MonsterAction`, `ShotKind`, `GridId`, `MapTile`, `ControlScheme`, `SoundSlot`, `CharacterClass`, `Direction`), applied to `gState`, the record fields, `gCollision`, `gMap`, `gP1Controls`, `gP2Controls`, `gCurSound`, the `gSpeech` globals, `gNextDir` and `g_DirRotations`. `sDir` stays a number, because for a rock or a hit spark it is a picture number. An enum holds one name per value, so the second names `idGenGhost`, `idPlayer0` and `tileFirstDoor` are left out;
    - the sound and speech names as equates on the constants pushed for `PlaySound`, `QueueSpeech` and `LoadSoundSlot`.

    Run the sync with the project closed in Ghidra, using `analyzeHeadless <project dir> Gauntlet -process <program> -noanalysis -scriptPath tools/ghidra -postScript GauntletSyncNames.java <json>`, one program after the other.

    Rerun the two after any source change: `python3 tools/ghidra_names.py src build/ghidra/bw.json`, then run the script with that file as its argument; add `dry` as a second argument to only report. Names that an earlier Ghidra pass gave and the source replaced stay as secondary labels.

    Turbo addresses an array `[1..n]` from where element 0 would be, which lies inside the variable below it, so a label `<name>_0` marks that address (`gMonsters_0`, `gPlayers_0`, …). The listing shows the right array; the decompiler's C still names the neighbour (`gShots[14].sDir` for a monster's type).

Ghidra names added for this batch (B&W): `LoadGame` $722B6, `SaveGame` $728D6, `Resurrect` $71FFC, `StepOnSpecialCell` $B20CA, `TrapRemovesWalls` $B0452, `OpenDoorWithKey` $B0194, `IdleOpenDoors` $B0264, `IdleWallsToExits` $B0370, `SetFloorShadow` $815D6, `LoadSoundSlot` $2124E.

**Open questions:** none left from the code analysis. Not checked in an emulator: the save-file contents and the idle-timer behaviour in play.
