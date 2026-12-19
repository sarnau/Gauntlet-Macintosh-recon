# Gauntlet for the Macintosh: source guide

This guide describes the recreated source of both builds: `src/` (B&W, disk 1) and `src_color/`
(Color, disk 2). It is written from the code; where it repeats a finding of
[ANALYSIS.md](../ANALYSIS.md) that finding was checked against the code again. How Turbo Pascal 1.1
turns this source into the original bytes is in [TURBO_RULES.md](TURBO_RULES.md); the names given
to former placeholders are in [NAMES.md](NAMES.md); the Color↔B&W procedure map is in
[COLOR_MAP.md](COLOR_MAP.md).

Contents:

1. [Organisation](#1-organisation): files, segments, start-up, the main loop and `gState`, one frame
2. [Coordinates and data structures](#2-coordinates-and-data-structures)
3. [Global variables](#3-global-variables)
4. [Procedures of the B&W build](#4-procedures-of-the-bw-build), segment by segment
5. [Assembler routines](#5-assembler-routines) (`asm/*.s`) and `tools/asm2inc.py`
6. [The Color build](#6-the-color-build): what differs, and its changed and new procedures

**The generated lines.** Each procedure entry in sections 4 and 6 ends with lines produced by
`tools/srcindex.py` from the token stream of the source (comments removed):

- **Called by / Calls:** procedures of the program, nested ones as `Parent.Child`. A call counts
  once however often it is made. `Takes the address of` is `@Proc`, which the program uses for
  `UnloadSeg(@Proc)` (it unloads the segment that holds `Proc`).
- **Assigns:** globals that are the target of `:=` (after any index, field or `^`), that a
  `with` statement assigns a field of, that are passed to a `var` parameter (of a procedure of
  the program or a Toolbox routine such as `SetPt`), or whose address `@g` is handed to
  `StuffHex`, `BlockMove` (as destination) or `ReadSaveBlock`. **Reads:** the other globals it
  uses (a global it assigns is listed only under Assigns, even if it is also read).
- **Toolbox and runtime:** routines the procedure calls that the program does not define
  (Toolbox traps and glue, and Turbo runtime routines such as `StuffHex`, `ResrvMem`, `BitTst`).

Regenerate the index after a source change with
`.venv/bin/python tools/srcindex.py src` (or `src_color`; `--json` for the raw data, and
`tools/srcindex.py src src_color --compare` for the Color/B&W comparison of section 6).

## 1. Organisation

### 1.1 Files

| File | Contents |
|---|---|
| `Gauntlet.pas` | Compiler directives, the record types, every global at its original A5 offset, the `{$I}` of each segment file, and the main program |
| `segNN.inc` | One CODE segment each (`{$S SegNN}`): forward declarations that fix the segment's jump-table order, then the procedures in their original order. The comment above each procedure gives its segment offset, jump-table index, size and frame size |
| `asm/*.s` | 68000 assembler for the INLINE procedures (blitters, tile copies, row shifters, glyph movers) and for the two VBL tasks that CODE 2 builds with `StuffHex` |
| `Gauntlet.r`, `rsrc/` | The non-CODE resources (compiled by `tools/rez.py` into `Gauntlet.Rsrc`, which `{$R Gauntlet.Rsrc}` copies into the application). The same resources as sources for RMaker are in `rmaker/` |
| `Gauntlet.stamp` | Leftover memory of the original build machine, put back by `tools/appfile.py` |

`Gauntlet.pas` switches off range checking (`{$R-}`) and the standard units' automatic `uses`
(`{$U-}`), sets the bundle bit and the file type `APPL`/`IRON` (`{$B+} {$T APPLIRON}`), and uses
`MemTypes, QuickDraw, OSIntf, ToolIntf, PackIntf`. There are no typed constants in Turbo 1.1, so
every constant table is filled at run time, by loops or by `StuffHex` with a hex string.

Each segment file starts with `{$D+}` or `{$D-}`. `{$D+}` appends the 8‑character MacsBug name after
each procedure: the B&W drawing segments CODE 3–6 have it (hence the upper-case names `DRAWBLOC`,
`DRAWSPRI`, `SCROLL`, `COPYTOSC`, …), every other segment and the whole Color build do not. The
upper-case procedure names of the source are these MacsBug names; mixed-case names were given
during the recreation.

### 1.2 Segments

The B&W program has 160 procedures (145 at the top level, 14 nested, plus the main program) and
32 INLINE procedures, which are not code of their own but are expanded at each call. CODE 1 holds
Turbo's runtime and Toolbox glue and the main program.

| B&W | Size | Procedures | Holds | Color |
|---|---:|---|---|---|
| CODE 1 | 8,864 | main program | Turbo runtime and glue; the main program (`Gauntlet.pas`) | CODE 1 |
| CODE 2 | 13,190 | 22 + 1 nested, 1 INLINE | Start-up: Toolbox, window, offscreen buffer, graphics (`maps`) and sounds (`GSND`) into memory, constant tables, the sound and mouse VBL tasks, title screen, shut-down | CODE 2 |
| CODE 3 | 4,910 | 2, 9 INLINE | `DRAWBLOC`: one 24×24 tile into the offscreen buffer, clipped to the playfield | CODE 3 |
| CODE 4 | 26,654 | 2, 16 INLINE | `DRAWSPRI`: one masked 32×32 sprite into the offscreen buffer, clipped | CODE 4 |
| CODE 5 | 2,120 | 2, 3 INLINE | `SCROLL`: shift the playfield and draw the newly exposed tiles | (none) |
| CODE 6 | 10,912 | 27, 3 INLINE | Screen and status panel: offscreen ↔ window copies, floor and wall loaders, redraw of the playfield, score and inventory, intro and treasure-room screens, splash | CODE 5 |
| CODE 7 | 12,726 | 31 + 4 nested | Menus, events, dialogs, new / load / save game, resurrect | CODE 6 |
| CODE 8 | 6,798 | 20 | Collision grid, moving actors, damage, death, shots fired, monster spawning and killing, sound and speech requests | CODE 7 |
| CODE 9 | 8,646 | 11 + 7 nested | Level loader: `Level Data` record, wall and object streams, auto-tiling, mirroring, the treasure room | CODE 8 |
| CODE 10 | 4,062 | 5 | Monster AI | CODE 9 |
| CODE 11 | 11,536 | 15 + 2 nested | Player input and movement, pick-ups, potions, doors, exits, transporters, traps, the idle timer's effects | CODE 10 |
| CODE 12 | 8,064 | 8 | Segment preloader, scrolling to the players, generators, shots in flight, music, the game loop | CODE 11 |

The Color build has 163 procedures (149 + 13 nested + main program) and 25 INLINE procedures in
CODE 1–11: B&W CODE 5 and 6 became one segment, CODE 5, and everything after it moved down by one.
Section 6 lists what else changed.

Each drawing and game segment begins with an empty procedure (`LOADBLOC`, `LOADSPRI`, `LOADSCRO`,
`LOADSCRE`, `LoadObjectSeg`, `LoadLevelSeg`, `LoadMonsterSeg`, `LoadPlayerSeg`; `LoadStartupSeg` in
CODE 2, where it sits at the end). Calling one makes the Segment Loader read its segment:
`PreloadSegments` calls those of the drawing and game segments before play so that no segment is loaded from disk in the middle of a frame, and
`LoadMenuSegments` brings CODE 2 back for the menus.

### 1.3 Start-up

The main program (`Gauntlet.pas`) calls `LoadMenuSegments` (which loads CODE 2), `StartUpGame`
and `PlayTitleScreen`. `StartUpGame` (CODE 2) does, in this order:

| Step | Procedure | What happens |
|---|---|---|
| 1 | `InitGraf` … `InitCursor` | Toolbox managers |
| 2 | `AllocOffscreen` | `gScreenBase` := low-memory `ScreenBase`; `gOffscreen` := `NewPtr(21888)` (342 rows × 64 bytes) |
| 3 | `OpenGameWindow` | a 512×342 `dBoxProc` window centred on the screen, its left edge on a multiple of 8 pixels; `gDirectScreen` := 1 if it sits at (0,0) on a screen with 64 bytes per row (a 512×342 Mac), so that later copies can use `BlockMove` on the screen; `gOffBits` describes the offscreen buffer |
| 4 | `OpenResFile('Gauntlet')`, `GetVol` | `gResRef`, `gVRefNum` |
| 5 | `SetUpMenus` | menu bar 1000, desk accessories in the Apple menu |
| 6 | `InitGlobalsAndTileTable` | `ResrvMem`, then one `NewPtr` per graphics bank; fills the frame address tables (`g_TilePtrByCell`, `gHeroPic`, `gMonPic`, `gObjPic`, `gShotPic`, `gPointerPic` and their masks) with addresses inside those banks. Three `SysBeep`s and `ExitToShell` if memory runs out |
| 7 | `LoadMaps` | the `maps` resources into the banks. It opens `Gauntlet.maps`, but no such file ships: the open fails and the resources are found in the application's own resource file (a leftover of development; Color names `M2Gauntlet.maps` the same way) |
| 8 | `randSeed := TickCount`; `InitConstTables` | direction tables (`StuffHex`) and the cell/unit conversion tables |
| 9 | `LoadSounds` | the `GSND` resources of `Gauntlet.snds` into slots 1–28; slot 0 = 746 bytes of silence |
| 10 | `GetSoundVol`, `InstallSoundTask`, `MakeMouseTask` | build the two VBL tasks (not installed yet) |
| 11 | defaults | `gState` := `stMenu`, one player; player 1 class 0 (Elf) on control scheme 0 (mouse), player 2 class 4 and scheme 4 (none chosen yet), pointer shown, both `pState` 0, `gSaveName` := 'Gaunt Save' |

`PlayTitleScreen` (CODE 7) shows the title picture and plays the theme until a click.

### 1.4 The main loop and `gState`

`gState` (a `SignedByte`) is the program's state. The main program and the two loops it calls
dispatch on it. The `st…` names are constants of the recreated source, declared at the top of
`Gauntlet.pas`; Turbo Pascal compiles a constant like the number it stands for, so nothing in the
program shows whether the original had names for the states:

```pascal
gState := stMenu;
repeat
  if gState in [stPaused, stMenu] then begin                   { menus }
    LoadMenuSegments; MenuEventLoop;                           { runs while gState is 1 or 2 }
    UnloadSeg(@MenuEventLoop); UnloadSeg(@StartUpGame);
  end;
  if gState in [stNewGame, stResume, stResurrect] then begin   { play }
    StartSoundTask; UnloadSeg(@StartUpGame); PreloadSegments;
    GameLoop;                                                  { runs while gState is 0, 3, 4, 5 or 6 }
    UnloadSeg(...) for CODE 12, 10, 11, 9, 8, 6, 3, 4, 5;  StopSoundTask;
  end;
until gState = stQuit;
ShutDownGame;
```

| `gState` | Name | Meaning | Set by |
|---|---|---|---|
| 0 | `stNewGame` | New game: start at level 1 | `InitNewGame` (File ▸ New) |
| 1 | `stMenu` | Menus, no game to resume | `StartUpGame`; `PlayerDies` when both players are dead |
| 2 | `stPaused` | Menus, game paused (File ▸ Resume continues it) | `MovePlayers` on Esc or `` ` `` |
| 3 | `stPlaying` | Playing: the frame loop of `GameLoop` runs | `GameLoop` |
| 4 | `stLevelOver` | Level over: every player in play has left by an exit (`UpdatePlayer`, `PlayerDies` when the last player still in the level dies), or the treasure-room clock ran out | those, and `GameLoop` |
| 5 | `stResume` | Resume the level as it is | File ▸ Resume (`DoMenuCommand`), `LoadGame` |
| 6 | `stResurrect` | Resume after File ▸ Resurrect (the missing player joins) | `Resurrect` |
| 7 | `stQuit` | Quit | File ▸ Quit (`DoMenuCommand`) |

`MenuEventLoop` (CODE 7) runs while `gState` is 1 or 2; menu commands change it to 0, 5, 6 or 7.
`GameLoop` (CODE 12) runs while `gState` is 4, 0, 5 or 6 and handles each once:

- **4:** after a level, either the treasure room (when `gCurLevel = gNextTreasureLevel`: `Tlintro`,
  `LoadTreasureRoom`, a 30‑second clock) or the next level (`INTROSCR`, `PickNextLevel`). After
  level 8 (from level 9 in the normal order) it also draws the next level's modifiers: a hidden potion (1 in 4) and shots that hurt
  or stun the other player (1 in 4 each).
- **0:** a new game: level 1, first treasure room at level 11–14.
- **not 5:** players still alive are put back into play (`pState` 1, facing down).
- Then the whole screen is rebuilt (`COPYFROM`, `DRAWSCRE`, `REFRESHS`, `COPYTOSC`); in states 0
  and 6 the "Welcome, <class>" speech is played for each player who has just joined.
- `gState` := `stPlaying` and the frame loop runs until something sets it to 4, 1 or 2. After it the
  screen is redrawn once more; leaving the treasure room adds 100 points per treasure to each player who reached the exit.

When the frame loop ends with 1 or 2, `GameLoop` returns, the main program unloads the game
segments and stops the sound task, and the menus run again.

### 1.5 One frame (B&W)

A frame takes 6 ticks (`frameEnd := TickCount + 6`, then a busy wait), about 10 frames per
second. The screen itself is the store of the previous frame: the B&W build never keeps a clean
copy of the playfield. Each pass of the frame loop of `GameLoop` does this:

1. **Every 12th frame**, each player in play loses 1 health (`DamagePlayer(p, 1, 0)`); below 100
   health the CountDown sound (slot 14) plays.
2. **`ScrollToPlayers`** finds the point to follow (the player in play, or the midpoint of
   both), and picks a step of −2..2 units on each axis when that point is near an edge of the
   view. It calls **`Scroll(dx, dy)`**, which copies the playfield from the screen into the
   offscreen buffer shifted by that step (`ShiftRows40/41/42` when `gDirectScreen`, else
   `CopyBits`), and draws the newly exposed tile columns and rows with `DRAWBLOC`. With a step of
   (0,0) this is a plain copy of the playfield from the screen into the buffer.
3. **`PlayerDies`** for a player in play whose health reached 0.
4. **`UpdateMonsters`** (CODE 10), **`MoveShots`** (CODE 12), **`MovePlayers`** (CODE 11) move
   every actor. Whatever moves or disappears first erases itself from the buffer by redrawing
   the 2×2 tiles under its old position (`ERASESPR`, called from `MovePlayers`, `MarkPlayerCell`,
   `RemoveObject`, `KillMonster` and others; monsters and shots with four direct `DRAWBLOC` calls
   in `UpdateMonsters` and `MoveShots`), then updates the collision grid.
5. **Sprites:** `HIDEPOIN` erases the mouse pointer sprite. Then, for each of the 15×15 cells in
   view (rows top to bottom, columns right to left), the collision id at the cell's top left
   unit decides what to draw with `DRAWSPRI`: objects 1–31 (treasure cycles through ids 1–3 as
   animation; generators 17–31 also spawn a monster with chance 1/12), monsters
   32–224, players 254/255 (a player whose invisibility timer is odd is skipped, so invisibility
   blinks); for id 251 (exit, trap or transporter) whose map tile is 60–62 or 8–10 the tile
   itself cycles through its three frames and is redrawn with `DRAWBLOC`. Then the 16 shots are drawn, and `SHOWPOIN` draws the pointer.
6. **Clocks:** the treasure-room clock counts down once a second (HeartBeat, slot 15) and ends the
   room at 0; outside the treasure room the idle timer counts down from 384 and at 192 opens
   every door and removes the loose keys (`IdleOpenDoors`), at 0 turns walls into exits (`IdleWallsToExits`).
   Monster hits and shots that hit reset it. The invisibility timers count down.
7. **`DRAWSCOR`** draws the score panel into the buffer, the loop waits for the end of the 6 ticks,
   **`REQUESTS`** copies the whole 512×342 buffer to the window (`COPYTOSC`: one `BlockMove` of
   21,888 bytes when `gDirectScreen`, else `CopyBits`), and `PlayQueuedSpeech` starts the second
   half of a queued speech once the first has ended.

Sound runs beside all this: `PlaySound(slot)` only records the slot in `gCurSound`; the sound
VBL task (section 5.6) starts it on its next run and chains silence after it.

The Color build draws differently: it has no `Scroll` and no `ERASESPR`. Each frame `GameLoop`
calls `DRAWSCRE`, which redraws every visible tile into the 4‑bit offscreen pixmap, then draws
the sprites, and `COPYTOSC` copies the pixmap to the window with `CopyBits`. See section 6.

## 2. Coordinates and data structures

**Cells and units.** The map is 32×32 cells of 24×24 pixels and wraps at the edges. Positions are
kept in **units** of 8 pixels: a cell is 3 units, the map 96×96 units. The tables built by
`InitConstTables` convert between them:

| Table | Maps | Contents |
|---|---|---|
| `g_CellToPixel[0..43]` | cell → unit | `i * 3` (the name is historical: the result is a unit, not a pixel) |
| `gPixelToCell[0..95]` | unit → cell | `i div 3` |
| `gColTable[-96..192]` | unit → unit mod 96 | wraps a unit coordinate onto the map; used everywhere a position is stepped |

The playfield on screen is 336×336 pixels = 42×42 units = 14 cells; 15×15 cells are drawn so that
a partly visible row and column are covered. `gScroll` (units) is the top left corner of the
view; it runs 0..95. `ScrollToPlayers` always keeps `v` in 0..57 (`LoadLevel` always sets
`gTopWall`), and keeps `h` in 0..57 too when `gLeftWall` says the map does not wrap sideways.

**Directions** are 4‑bit masks: 1 `dirUp`, 2 `dirLeft`, 4 `dirDown`, 8 `dirRight`, and the diagonals 3 `dirUpLeft`,
6 `dirDownLeft`, 9 `dirUpRight`, 12 `dirDownRight`; 0 is `dirNone`. `and` with 5 `dirVertical` or 10 `dirHorizontal`
keeps one axis of a diagonal. Direction tables are indexed by the mask: `g_DirVectors` (the unit step), `gDirProbes`
(three units to probe ahead of a 3×3‑unit actor), `g_DirRotations[dir, k]` (dir turned by k×90° anticlockwise for k = 0..3; entries 4..7 are 0),
`gNextDir` (the next of the eight directions turning anticlockwise, up → up-left → left → … ; used to search around a cell and to spin a player in an exit). Sprite frames are stored
for those eight masks in the order 1, 2, 3, 4, 6, 8, 9, 12.

**`gMap[x, y]`** (`SignedByte`) holds the tile number of each cell, x first (the map is stored
column by column): 0–21 come from the level's floor set (floor with its shadow variants 0–7, trap
tiles 8–10, door pieces 11–21), 22–40 from its wall set (40 the breakable wall), 41–56 are the same
wall graphics again for trap walls, 57–62 further tiles of `MazeMaps` (57 the exit,
58 and 59 the exits to levels 4 and 8, 60–62 the animated transporter). `g_TilePtrByCell[n]` is the address of tile n's bitmap.

| Tile | Name | Meaning |
|---|---|---|
| 0–7 | `tileFloor`..`tileLastFloor` | floor; the number is the shadow mask that `SetFloorShadow` computes |
| 8–10 | `tileTrap`..`tileLastTrap` | trap tile, animated |
| 11–21 | `tileFirstDoor`..`tileLastDoor` | door pieces, named after the sides that join: `tileDoorUL` (11), `tileDoorV` (12), `tileDoorDL` (13), `tileDoorUDL` (14), `tileDoorUR` (15), `tileDoorH` (16), `tileDoorULR` (17), `tileDoorDR` (18), `tileDoorUDR` (19), `tileDoorDLR` (20); `AutoTileDoors` never produces 21 |
| 22–37 | `tileWall`..`tileLastWall` | wall, plus a mask of the neighbours that are walls |
| 38, 39, 40 | `tileBreak2`, `tileBreak1`, `tileBreakable` | breakable wall after two hits, after one, intact |
| 41–56 | `tileTrapWall`..`tileLastTrapWall` | trap wall, with the same mask |
| 57, 58, 59 | `tileExit`, `tileExit4`, `tileExit8` | exit, exit to level 4, exit to level 8 |
| 60–62 | `tileTransporter`..`tileLastTransporter` | transporter, animated |
| 63, 64 | `tileDigits`, `tileSymbols` | never in `gMap`: the entries of `g_TilePtrByCell` for the panel's digits and symbols |

**Doors and trap walls.** The cells 11–21 are the doors that a key opens (`OpenDoorWithKey`
clears the whole connected door; `AutoTileDoors`, `IdleOpenDoors`, `gDoorsOpened`). The cells 41–56
are trap walls: drawn as walls, removed by `TrapRemovesWalls` when a player steps on a trap tile.
(Earlier versions of this source called the doors *connectors* and the trap walls *doors*.) **`gCollision[x, y]`** (96×96 bytes, one per unit) holds what
occupies each unit; an actor or object fills the 3×3 units of its cell:

| Id | Name | Occupant |
|---|---|---|
| 0 | `idFree` | free |
| 1–3 | `idTreasure`..`idLastTreasure` | treasure, its three animation frames |
| 4, 5 | `idFood`, `idFood2` | food; 5 has a picture, but nothing places it |
| 6 | `idAmulet` | amulet |
| 7 | `idKey` | key |
| 8, 9 | `idCider`, `idPoison` | cider (worth the same as food, and it can be shot), poisoned cider |
| 10 | `idPotion` | magic potion |
| 11–16 | `idPowShield`, `idPowMagic`, `idPowShotSpeed`, `idPowShotPower`, `idPowMelee`, `idPowCapacity` | power potions |
| 17–31 | `idFirstGen`..`idLastGen` | a generator, three strengths each from `idGenGhost` (17), `idGenGrunt` (20), `idGenSorcerer` (23), `idGenLobber` (26), `idGenDemon` (29). `idBones` (19) is what a dead player leaves |
| 32–224 | `idFirstMon`..`idLastMon` | a monster: its index in `gMonsters` (193 slots) |
| 250 | `idDoor` | door piece (map cells 11–21): a key opens the whole door |
| 251 | `idSpecial` | special floor: exit, trap tile or transporter (`gMap` tells which) |
| 252 | `idBreakable` | breakable wall |
| 253 | `idWall` | wall: plain walls, trap walls (map cells 41–56, removed by stepping on a trap) and the border |
| 254, 255 | `idPlayer1`, `idPlayer2` | player 1, player 2; the source computes player p's id as p + `idPlayer0` (253) |

Shots are not in the grid. The full table, with what writes each value, is under
`IsArea2x2Free` in section 4 (CODE 8).

**Named constants.** Besides the ids above and the `gState` values (section 1.4), `Gauntlet.pas` names
these. All of these names were added in the recreation; the procedure entries in section 4 often give
the plain numbers.

| Field | Constants |
|---|---|
| `pClass` | 0 `clElf`, 1 `clValkyrie`, 2 `clWarrior`, 3 `clWizard`, 4 `clNobody` (no second player) |
| `pDir`, `mDir`, `sDir` | the `dir…` names under *Directions* above. For a rock or a hit spark `sDir` is a picture number instead, so the source keeps those as plain numbers |
| `pState` | 0 `psOut`, 1 `psWalking`, 2 `psFiring`, 3 `psMelee`, 4 `psLeaving` |
| `mType` | 0 `mtNone`, 1 `mtGhost`, 2 `mtGrunt`, 3 `mtSorcerer`, 4 `mtLobber`, 5 `mtDemon`, 6 `mtDeath` |
| `mAction` | 1 `maWalking`, 2 `maSpecial`, 3 `maMelee` |
| `sKind` | 0 `skNone`, 1 `skElf`, 2 `skValkyrie`, 3 `skWarrior`, 4 `skWizard`, 5 `skFireball`, 6 `skRock`, 7 `skHitSpark` |
| `gP1Controls`, `gP2Controls` | 0 `ctlMouse`, 1 `ctlKeypad`, 2 `ctlLeftKeys`, 3 `ctlRightKeys`, 4 `ctlNone` |
| `gMap` | the `tile…` names in the table above |
| sound slots | the `snd…` names under `LoadSounds` in section 4 (CODE 2) |
| `QueueSpeech`, parameter `k` | 1 `sayWelcome`, 2 `sayNeedsFood`, 3 `sayAboutToDie`, 4 `sayLifeForce`, 5 `sayShotFood` |

The record types of `Gauntlet.pas`:

| Type | Size | Fields |
|---|---:|---|
| `PlayerRec` | 38 | `pClass` (0 Elf, 1 Valkyrie, 2 Warrior, 3 Wizard), `pFrame`, `pDir`, `pState` (0 out of the game, 1 walking, 2 firing, 3 melee, 4 leaving by an exit), `pPowers[1..6]` (power-ups owned), `pShield`, `pMagic`, `pShotSpeed`, `pShotPower`, `pMelee`, `pCapacity`, `pKeys`, `pPotions`, then `y, x` (units; also `pPos: Point`), `pHealth`, `pScore` |
| `MonsterRec` | 14 | `mType` (0 free, 1 ghost, 2 grunt, 3 sorcerer, 4 lobber, 5 demon, 6 death), `mFrame` (0–3 walk, 4 special, 5 melee), `mStrength`, `mY, mX` (also `mPos`), `mDir`, `mAction` (1 walk, 2 special, 3 melee), `mStamp` (frame counter at spawn) |
| `ShotRec` | 12 | `sKind` (0 free, 1–4 hero shots by class, 5 fireball, 6 rock, 7 hit spark), `sTarget`, `sPos`, `sDir`, `sStep` |
| `SpriteSet` | 364 | `array[0..12, 0..6] of longint`: frame address by direction mask and animation frame |
| `DirProbe` | 4 | `dy, dx` |

## 3. Global variables

Every global of `Gauntlet.pas` sits at the A5 offset it has in the original program: Turbo
allocates globals downwards from A5−206 in declaration order, so the order and sizes of the
declarations must not change (TURBO_RULES §2.6). The `A5` column gives each variable's offset
(for an array `[1..n]`, Turbo addresses element 0, which lies inside the variable below it). The
names `xNNNN` are bytes the code never references, kept for the layout.

*Assigned by* and *Read by* come from `tools/srcindex.py` (see the top of this guide); a procedure
that both reads and assigns a global is listed only under *Assigned by*.

The B&W build has 80 globals (23,946 bytes, A5−24152 to A5−207). The Color build keeps the same names but at other
offsets and adds its colour ports; see section 6.1.

### Map, level and collision grid

| Global | A5 | Type | Purpose | Assigned by | Read by |
|---|---:|---|---|---|---|
| `gMap` | -1474 | `array [0..31, 0..31] of SignedByte` | Tile number of every map cell (32×32, wraps). Written by the level loader, by doors, idle-timer changes and animated cells | `LoadGame`, `SetFloorShadow`, `DecodeWallStream.WallStream_Step`, `DecodeWallStream.WallStream_Goto`, `DecodeObjectStream.PlaceObjectCode`, `AutoTileWalls`, `AutoTileDoors`, `MirrorMapA`, `MirrorMapB`, `LoadLevel`, `OpenDoorWithKey`, `IdleWallsToExits`, `TrapRemovesWalls`, `MoveShots`, `GameLoop` | `Scroll`, `ERASESPR`, `DRAWSCRE`, `SaveGame`, `AutoTileWalls.IsWallCell`, `AutoTileDoors.IsDoorCell`, `UpdateMonsters`, `OpenDoorWithKey.OpenDoorCell`, `IdleOpenDoors`, `UseTransporter`, `StepOnSpecialCell` |
| `gCollision` | -10690 | `packed array [0..95, 0..95] of 0..255` | Occupant of every unit (96×96; ids in section 2). The game logic tests this, never the sprites | `PlaceCollisionWrapped`, `LoadGame`, `PlaceCollisionObject`, `MoveActor`, `MirrorMapA`, `MirrorMapB`, `LoadLevel` | `REFRESHS`, `CollisionSpotFree`, `SnapPlayerToCell`, `PlaceBesidePartner`, `SaveGame`, `IsArea2x2Free`, `MarkPlayerCell`, `ProbeAhead`, `HitGenerator`, `MonsterStepChase`, `MonsterStepFlee`, `UpdateMonsters`, `IdleOpenDoors`, `MagicBlast`, `ProbeForTarget`, `PickupItem`, `UseTransporter`, `UpdatePlayer`, `MoveShots`, `GameLoop` |
| `gStartCell` | -21498 | `Point` | Cell of the players' start (object code 63 of the level record), mirrored with the map | `DecodeObjectStream.PlaceObjectCode`, `MirrorMapA`, `MirrorMapB` | `PickNextLevel`, `LoadTreasureRoom` |
| `gTopWall` | -21503 | `boolean` | The level does not wrap vertically: the view stops at the map edges | `LoadGame`, `LoadLevel` | `SaveGame`, `PickNextLevel`, `LoadTreasureRoom` |
| `gLeftWall` | -21504 | `boolean` | The level does not wrap horizontally | `LoadGame`, `LoadLevel` | `SaveGame`, `PickNextLevel`, `LoadTreasureRoom`, `ScrollToPlayers` |
| `gScroll` | -21502 | `Point` | Top left of the view in units (h, v) | `LoadGame`, `PickNextLevel`, `LoadTreasureRoom`, `ScrollToPlayers` | `DRAWBLOC`, `DRAWSPRI`, `Scroll`, `DRAWSCRE`, `REFRESHS`, `SaveGame`, `IsOnScreen`, `ChooseDirToNearestPlayer`, `UpdateMonsters`, `MagicBlast`, `ReadControls`, `UseTransporter`, `GameLoop` |
| `gCurLevel` | -23810 | `integer` | Number of the level being played (1..) | `LoadGame`, `GameLoop` | `SPLASHSC`, `SaveGame` |
| `gNextLevel` | -23812 | `integer` | Level that follows: current + 1, or 4 / 8 when a player takes the special exits (tiles 58, 59) | `LoadGame`, `StepOnSpecialCell`, `GameLoop` | `SaveGame` |
| `gLevelOrder` | -446 | `array [1..120] of integer` | Level record to load for levels 8 and on: a shuffle of 8..117 made by `InitNewGame` | `SwapLevelOrder`, `InitNewGame`, `LoadGame` | `SaveGame`, `PickNextLevel` |
| `gInTreasureRoom` | -23795 | `SignedByte` | 1 while the level is a treasure room | `LoadGame`, `GameLoop` | `SPLASHSC`, `SaveGame`, `PickupItem` |
| `gNextTreasureLevel` | -23798 | `integer` | Level after which the next treasure room comes (11..14, then current + 4..7) | `LoadGame`, `GameLoop` | `SaveGame` |
| `gTreasureClock` | -24104 | `integer` | Seconds left in the treasure room (from 30) | `GameLoop` | — |
| `gP1Treasure` | -23800 | `integer` | Treasures player 1 picked up in this treasure room (100 points each) | `LoadGame`, `PickupItem`, `GameLoop` | `Tlafter`, `SaveGame` |
| `gP2Treasure` | -23802 | `integer` | The same for player 2 | `LoadGame`, `PickupItem`, `GameLoop` | `Tlafter`, `SaveGame` |
| `gIdleTimer` | -23822 | `integer` | Frames until the level opens up: at 192 all doors open and loose keys vanish, at 0 walls become exits; reset to 384 whenever a player hits or is hit (256 when a demon fireball hits a player) | `LoadGame`, `MonsterStepChase`, `UpdateMonsters`, `MagicBlast`, `UpdatePlayer`, `MoveShots`, `GameLoop` | `SaveGame` |
| `gDoorsOpened` | -23823 | `SignedByte` | 1 once the idle timer has opened the doors (`IdleOpenDoors`) | `LoadGame`, `GameLoop` | `SaveGame` |
| `gHiddenPotion` | -23824 | `SignedByte` | Level modifier: a potion is hidden (rolled 1 in 4 at the end of level 8 or later, so first seen on level 9) | `LoadGame`, `GameLoop` | `INTROSCR`, `Tlintro`, `SaveGame`, `LoadLevel` |
| `gShotsHurt` | -23803 | `SignedByte` | Level modifier: shots hurt the other player | `LoadGame`, `GameLoop` | `INTROSCR`, `Tlintro`, `SaveGame`, `MoveShots` |
| `gShotsStun` | -23804 | `SignedByte` | Level modifier: shots stun the other player | `LoadGame`, `GameLoop` | `INTROSCR`, `Tlintro`, `SaveGame`, `MoveShots` |

### Constant tables (filled by `InitConstTables` and never changed)

| Global | A5 | Type | Purpose | Assigned by | Read by |
|---|---:|---|---|---|---|
| `g_DirVectors` | -20476 | `array [0..12] of Point` | Unit step per direction mask (`Point`: v, h) | `InitConstTables` | `PlaceBesidePartner`, `MoveActor`, `DecodeWallStream.WallStream_Step`, `PickNextLevel`, `LoadTreasureRoom`, `UpdateMonsters`, `UseTransporter`, `UpdatePlayer`, `GeneratorSpawn`, `MoveShots` |
| `gDirProbes` | -20632 | `array [0..12, 1..3] of DirProbe` | Per direction mask, the three units to test ahead of a 3×3-unit actor | `InitConstTables` | `ProbeAhead`, `MonsterStepChase`, `MonsterStepFlee`, `UpdateMonsters`, `ProbeForTarget`, `UpdatePlayer` |
| `gNextDir` | -16992 | `array [0..13] of SignedByte` | Next of the eight directions, turning anticlockwise | `InitConstTables` | `PlaceBesidePartner`, `PickNextLevel`, `LoadTreasureRoom`, `UseTransporter`, `UpdatePlayer` |
| `g_DirRotations` | -17096 | `array [0..12, 0..7] of SignedByte` | [dir, k]: dir turned by k×90° (k = 0..3) | `InitConstTables` | `MonsterStepFlee`, `GameLoop` |
| `g_CellToPixel` | -20724 | `array [0..43] of integer` | Cell → unit (`i * 3`). Declared 0..43, but `InitConstTables` fills 0..45 and `DRAWSCRE` reads up to 45: entries 44 and 45 are the 4 unreferenced bytes `x509C` below it | `InitConstTables` | `Scroll`, `ERASESPR`, `DRAWSCRE`, `REFRESHS`, `SnapPlayerToCell`, `MarkPlayerCell`, `DamagePlayer`, `SetFloorShadow`, `HitGenerator`, `DecodeWallStream.WallStream_Step`, `DecodeWallStream.WallStream_Goto`, `DecodeObjectStream.PlaceObjectCode`, `LoadLevel`, `PickNextLevel`, `LoadTreasureRoom`, `UpdateMonsters`, `OpenDoorWithKey.OpenDoorCell`, `IdleOpenDoors`, `IdleWallsToExits`, `TrapRemovesWalls`, `MagicBlast`, `PickupItem`, `UseTransporter`, `StepOnSpecialCell`, `GeneratorSpawn`, `MoveShots`, `GameLoop` |
| `gPixelToCell` | -20916 | `array [0..95] of integer` | Unit → cell (`i div 3`) | `InitConstTables` | `Scroll`, `ERASESPR`, `DRAWSCRE`, `REFRESHS`, `SnapPlayerToCell`, `MarkPlayerCell`, `HitGenerator`, `UpdateMonsters`, `MagicBlast`, `PickupItem`, `UseTransporter`, `StepOnSpecialCell`, `UpdatePlayer`, `GeneratorSpawn`, `MoveShots`, `GameLoop` |
| `gColTable` | -21494 | `array [- 96..192] of integer` | Unit → unit mod 96 for −96..192: wraps coordinates | `InitConstTables` | `DRAWBLOC`, `DRAWSPRI`, `Scroll`, `ERASESPR`, `PlaceCollisionWrapped`, `SnapPlayerToCell`, `PlaceBesidePartner`, `PlaceCollisionObject`, `MoveActor`, `MarkPlayerCell`, `IsOnScreen`, `ProbeAhead`, `MirrorMapA`, `MirrorMapB`, `ChooseDirToNearestPlayer`, `MonsterStepChase`, `MonsterStepFlee`, `UpdateMonsters`, `ProbeForTarget`, `ReadControls`, `UseTransporter`, `UpdatePlayer`, `ScrollToPlayers`, `MoveShots` |

### Players

| Global | A5 | Type | Purpose | Assigned by | Read by |
|---|---:|---|---|---|---|
| `gPlayers` | -23302 | `array [1..2] of PlayerRec` | The two `PlayerRec`s | `StartUpGame`, `CharactersDialog`, `InitPlayerClass`, `SnapPlayerToCell`, `PlaceBesidePartner`, `Resurrect`, `InitNewGame`, `LoadGame`, `MarkPlayerCell`, `PlayerDies`, `DamagePlayer`, `MonsterStepChase`, `OpenDoorWithKey`, `MagicBlast`, `UseMagicPotion`, `PickupItem`, `PickupItem.PoisonRemovePower`, `TelefragMonster`, `UseTransporter`, `StepOnSpecialCell`, `UpdatePlayer`, `MovePlayers`, `GameLoop` | `SHOWPOIN`, `REFRESHS`, `DRAWSCOR`, `Tlafter`, `SPLASHSC`, `CharactersDialog.ShowCharacterChoices`, `SaveGame`, `PickNextLevel`, `LoadTreasureRoom`, `ChooseDirToNearestPlayer`, `UpdateMonsters`, `ReadControls`, `ScrollToPlayers`, `MoveShots` |
| `gP1InPlay` | -23805 | `boolean` | Player 1 is in the current level (false once dead or gone by an exit) | `Resurrect`, `InitNewGame`, `LoadGame`, `PlayerDies`, `UpdatePlayer`, `GameLoop` | `Tlafter`, `SaveGame`, `MovePlayers`, `ScrollToPlayers` |
| `gP2InPlay` | -23806 | `boolean` | The same for player 2 | `Resurrect`, `InitNewGame`, `LoadGame`, `PlayerDies`, `UpdatePlayer`, `GameLoop` | `Tlafter`, `SaveGame`, `MovePlayers`, `ScrollToPlayers` |
| `gTwoPlayers` | -23827 | `SignedByte` | A two-player game was chosen (Characters dialog, Resurrect) | `StartUpGame`, `CharactersDialog`, `Resurrect` | `INTROSCR`, `Tlintro`, `ControlsDialog`, `ControlsDialog.ShowControlChoices`, `CharactersDialog.ShowCharacterChoices`, `InitNewGame`, `LoadGame` |
| `gP1Controls` | -24090 | `SignedByte` | Control scheme of player 1: 0 mouse, 1 keypad, 2 left-hand keys, 3 right-hand keys, 4 none | `StartUpGame`, `ControlsDialog`, `Resurrect`, `LoadGame` | `SHOWPOIN`, `ControlsDialog.ShowControlChoices`, `InitPlayerClass`, `InitNewGame`, `SaveGame`, `PlayerDies`, `MovePlayers` |
| `gP2Controls` | -24091 | `SignedByte` | The same for player 2 | `StartUpGame`, `ControlsDialog`, `InitPlayerClass`, `LoadGame` | `ControlsDialog.ShowControlChoices`, `Resurrect`, `InitNewGame`, `SaveGame`, `PlayerDies`, `MovePlayers` |
| `gP1Greet` | -23807 | `SignedByte` | 1 when player 1 has just joined: `GameLoop` plays "Welcome, <class>" | `InitPlayerClass`, `LoadGame`, `GameLoop` | — |
| `gP2Greet` | -23808 | `SignedByte` | The same for player 2 | `InitPlayerClass`, `InitNewGame`, `LoadGame`, `GameLoop` | — |
| `gP1StunTimer` | -23814 | `integer` | Frames player 1 stays stunned | `InitPlayerClass`, `LoadGame`, `UseTransporter`, `MovePlayers`, `StunPlayer` | `SaveGame` |
| `gP2StunTimer` | -23816 | `integer` | The same for player 2 | `InitPlayerClass`, `LoadGame`, `UseTransporter`, `MovePlayers`, `StunPlayer` | `SaveGame` |
| `g_P1InvisTimer` | -23818 | `integer` | Frames of invisibility left for player 1 (odd values are not drawn: the sprite blinks); −1 = dead or gone by an exit | `InitPlayerClass`, `LoadGame`, `PlayerDies`, `PickupItem`, `UpdatePlayer`, `GameLoop` | `SaveGame`, `ChooseDirToNearestPlayer`, `UpdateMonsters` |
| `g_P2InvisTimer` | -23820 | `integer` | The same for player 2 | `InitPlayerClass`, `InitNewGame`, `LoadGame`, `PlayerDies`, `PickupItem`, `UpdatePlayer`, `GameLoop` | `SaveGame`, `ChooseDirToNearestPlayer`, `UpdateMonsters` |
| `gShowPointer` | -24092 | `SignedByte` | 1 when a player in play uses the mouse: the pointer sprite is drawn | `StartUpGame`, `InitPlayerClass`, `Resurrect`, `InitNewGame`, `LoadGame`, `PlayerDies` | `GameLoop` |
| `gMousePt` | -24088 | `Point` | Where `SHOWPOIN` drew the pointer (units), for `HIDEPOIN` and `ReadControls` | `StartUpGame`, `SHOWPOIN` | `HIDEPOIN`, `ReadControls` |
| `gMouseDir` | -24089 | `SignedByte` | Unused in B&W (the Color build keeps the mouse direction here) | — | — |

### Monsters and shots

| Global | A5 | Type | Purpose | Assigned by | Read by |
|---|---:|---|---|---|---|
| `gMonsters` | -20232 | `array [1..224] of MonsterRec` | Monster table, index = collision id 32..224 (entries below 32 are never used) | `RemoveMonster`, `LoadGame`, `KillMonster`, `MeleeHitMonster`, `SpawnMonster`, `MirrorMapA`, `MirrorMapB`, `LoadLevel`, `MonsterStepChase`, `MonsterStepFlee`, `UpdateMonsters`, `MoveShots` | `REFRESHS`, `SaveGame`, `MagicBlast`, `TelefragMonster`, `UpdatePlayer`, `GameLoop` |
| `g_OnScreenMonsterCount` | -23826 | `integer` | Monsters in view counted by `UpdateMonsters`: below 15 every monster moves each frame, below 30 every other frame, else every fourth | `StartUpGame`, `UpdateMonsters` | — |
| `gShots` | -20424 | `array [1..16] of ShotRec` | The 16 shots in flight | `LoadGame`, `LaunchProjectile`, `PickNextLevel`, `LoadTreasureRoom`, `UpdatePlayer`, `MoveShots` | `SaveGame`, `GameLoop` |

### Graphics banks and frame addresses (filled by `InitGlobalsAndTileTable`)

| Global | A5 | Type | Purpose | Assigned by | Read by |
|---|---:|---|---|---|---|
| `g_TilePtrByCell` | -21770 | `array [0..64] of longint` | Address of tile bitmap n (0..62, 72 bytes each); 63 the digit glyphs (`NumberMaps`), 64 the status symbols (`SymbolMaps`) | `InitGlobalsAndTileTable` | `LoadMaps`, `SelectFloorSet`, `SelectWallSet`, `Scroll`, `LOADFLOO`, `LOADWALL`, `ERASESPR`, `DRAWSCRE`, `DRAW2DIG`, `DRAW4DIG`, `DRAW6DIG`, `DRAWITEM`, `SetFloorShadow`, `UpdateMonsters`, `IdleWallsToExits`, `TrapRemovesWalls`, `MoveShots`, `GameLoop` |
| `gHeroPic` | -22498 | `array [1..2] of SpriteSet` | Hero frames of each player [dir, frame] (128 bytes each) | `InitGlobalsAndTileTable` | `LoadPlayerClass`, `REFRESHS`, `GameLoop` |
| `gHeroShd` | -23226 | `array [1..2] of SpriteSet` | Their masks | `InitGlobalsAndTileTable` | `LoadPlayerClass`, `REFRESHS`, `GameLoop` |
| `gMonPic` | -14174 | `array [0..6] of SpriteSet` | Monster frames by kind 1..6 [dir, frame] | `InitGlobalsAndTileTable` | `LoadMaps`, `REFRESHS`, `GameLoop` |
| `gMonShd` | -16722 | `array [0..6] of SpriteSet` | Their masks | `InitGlobalsAndTileTable` | `LoadMaps`, `REFRESHS`, `GameLoop` |
| `gObjPic` | -16850 | `array [0..31] of longint` | Object frames by collision id 1..31 | `InitGlobalsAndTileTable` | `LoadMaps`, `REFRESHS`, `GameLoop` |
| `gObjShd` | -16978 | `array [0..31] of longint` | Their masks | `InitGlobalsAndTileTable` | `LoadMaps`, `REFRESHS`, `GameLoop` |
| `gShotPic` | -11210 | `array [0..7, 0..12] of longint` | Shot frames [kind 1..7, dir] | `InitGlobalsAndTileTable` | `LoadMaps`, `GameLoop` |
| `gShotShd` | -11626 | `array [0..7, 0..12] of longint` | Their masks | `InitGlobalsAndTileTable` | `LoadMaps`, `GameLoop` |
| `gPointerPic` | -10742 | `array [0..12] of longint` | Mouse pointer frames by direction (only [0] is drawn) | `InitGlobalsAndTileTable` | `LoadMaps`, `SHOWPOIN` |
| `gPointerShd` | -10794 | `array [0..12] of longint` | Their masks | `InitGlobalsAndTileTable` | `LoadMaps`, `SHOWPOIN` |

### Sound

| Global | A5 | Type | Purpose | Assigned by | Read by |
|---|---:|---|---|---|---|
| `gSoundBufs` | -23428 | `array [0..30] of Ptr` | Sample buffer per slot 0..30 (`FFSynthRec` + samples + 370 bytes of silence); slot 0 = 746 bytes of silence | `LoadSoundSlot`, `LoadSounds`, `ShowAboutBox`, `PlayTitleScreen`, `PlayBriefMusic` | `InstallSoundTask`, `StartSoundTask`, `PlaySound` |
| `gSoundPrio` | -23552 | `array [0..30] of longint` | Priority per slot | `LoadSoundSlot`, `LoadSounds`, `ShowAboutBox`, `PlayTitleScreen`, `PlayBriefMusic` | `InstallSoundTask`, `PlaySound` |
| `gSoundLen` | -23676 | `array [0..30] of longint` | Buffer size per slot | `LoadSoundSlot`, `LoadSounds`, `ShowAboutBox`, `PlayTitleScreen`, `PlayBriefMusic` | `InstallSoundTask` |
| `gCurSound` | -23680 | `longint` | Slot requested by `PlaySound`; the VBL task starts it and clears this to 0 | `InstallSoundTask`, `StopSoundTask`, `ShowAboutBox`, `PlayTitleScreen`, `PlaySound`, `PlayBriefMusic` | — |
| `gCurPrio` | -23684 | `longint` | Priority of the sound playing; 0 once silence is playing again | `LoadSounds`, `InstallSoundTask`, `StopSoundTask` | `ShowAboutBox`, `PlayTitleScreen`, `PlaySound`, `PlayQueuedSpeech`, `PlayBriefMusic`, `GameLoop` |
| `gSpeechFirst` | -24150 | `integer` | First half of queued speech (slot), played by `PlayQueuedSpeech` | `StartUpGame`, `QueueSpeech`, `PlayQueuedSpeech` | — |
| `gSpeechNext` | -24152 | `integer` | Second half, played when nothing of priority 150 plays any more | `StartUpGame`, `QueueSpeech`, `PlayQueuedSpeech` | `GameLoop` |
| `gSoundPB` | -23766 | `ParamBlockRec` | The Sound Driver `_Write` request that the VBL task keeps patching | `StartSoundTask` | `InstallSoundTask` |
| `gSoundVBL` | -23780 | `VBLTask` | The sound VBL task record | `InstallSoundTask` | `StartSoundTask`, `StopSoundTask`, `ShutDownGame` |
| `gOldSoundVol` | -23686 | `integer` | Sound volume at start-up, put back on quit | `StartUpGame` | `ShutDownGame` |

### Screen, window, files and program state

| Global | A5 | Type | Purpose | Assigned by | Read by |
|---|---:|---|---|---|---|
| `gState` | -21509 | `SignedByte` | Program state (section 1.4) | `StartUpGame`, `Resurrect`, `InitNewGame`, `LoadGame`, `DoMenuCommand`, `PlayerDies`, `UpdatePlayer`, `MovePlayers`, `GameLoop`, `(main program)` | `CharactersDialog`, `MenuEventLoop` |
| `gFrameCount` | -21508 | `longint` | Frames since the level started; drives animation, the 12-frame health drain and monster timing | `LoadGame`, `GameLoop` | `SaveGame`, `SpawnMonster`, `UpdateMonsters` |
| `gWindow` | -24110 | `WindowPtr` | The game window | `OpenGameWindow` | `SaveWindowImage`, `RestoreWindowImage`, `DrawTitleScreen`, `Scroll`, `COPYFROM`, `COPYTOSC`, `CloseDeskAccessories`, `ShowAboutBox`, `PlayTitleScreen`, `MonstersDialog`, `ControlsDialog`, `CharactersDialog`, `DiskFullDialog`, `DoUpdate`, `DoActivate`, `MenuEventLoop` |
| `gOffscreen` | -24114 | `longint` | Address of the 21,888-byte offscreen buffer (512×342, 64 bytes per row) | `AllocOffscreen` | `OpenGameWindow`, `DrawTitleScreen`, `DRAWBLOC`, `DRAWSPRI`, `Scroll`, `COPYFROM`, `COPYTOSC`, `DRAW4DIG`, `DRAW6DIG`, `DRAWCLOC`, `ERASECLO`, `INTROSCR`, `DRAWITEM`, `ERASEITE`, `SPLASHSC` |
| `gScreenBase` | -24118 | `longint` | Address of the screen bitmap (low-memory `ScreenBase`) | `AllocOffscreen` | `Scroll`, `COPYFROM`, `COPYTOSC` |
| `gOffBits` | -24132 | `BitMap` | BitMap of the offscreen buffer | `OpenGameWindow` | `SaveWindowImage`, `RestoreWindowImage`, `Scroll`, `PlayTitleScreen`, `DoUpdate` |
| `gScreenBits` | -24146 | `BitMap` | Copy of the window's `portBits`; only `OpenGameWindow` uses it | `OpenGameWindow` | — |
| `gDirectScreen` | -24147 | `SignedByte` | 1 when the window is at (0,0) on a 64-byte-per-row screen: copies use `BlockMove` and the row shifters | `OpenGameWindow` | `Scroll`, `COPYFROM`, `COPYTOSC` |
| `gMouseVBL` | -23794 | `VBLTask` | The VBL task that centres the mouse once each time it is installed | `MakeMouseTask`, `RestartMouseVBL` | — |
| `gResRef` | -23304 | `integer` | Reference number of the application's resource file | `StartUpGame` | `ShutDownGame` |
| `gVRefNum` | -24106 | `integer` | Volume the program started from (for `Level Data` and saved games) | `StartUpGame` | `SaveGame`, `LoadLevel` |
| `gSaveName` | -24084 | `Str255` | Default name for saved games, "Gaunt Save"; the last name used | `StartUpGame`, `LoadGame`, `SaveGame` | — |

### Never referenced

| Global | A5 | Type | Purpose | Assigned by | Read by |
|---|---:|---|---|---|---|
| `x01C2` | -450 | `array [0..3] of SignedByte` | Padding kept for the A5 layout (gone in Color) | — | — |
| `x509C` | -20636 | `array [0..3] of SignedByte` | Where `gDirProbes[0, 0]` would start; really `g_CellToPixel[44..45]` | — | — |
| `x5E26` | -24102 | `array [0..9] of SignedByte` | Padding (gone in Color) | — | — |

## 4. Procedures of the B&W build

The segments follow in order, each procedure in its source order. Each entry gives the
declaration (parameters as the forward declaration has them), the jump-table index of procedures
called from other segments, and a link to the line; then what it does; then the generated lines
(see the top of this guide). INLINE families share one entry; their machine code is described in
section 5. The comment above each procedure in the source also gives its segment offset, size and
frame size.

### Main program (`Gauntlet.pas`, CODE 1)

The main program is the only code of `Gauntlet.pas`; Turbo places it in CODE 1 after its runtime and glue.

#### `(main program)`

The main program loads the menu segments, starts the game, shows the title screen and then switches between menu mode and play until the user quits.

**Start-up.** It first calls `LoadMenuSegments` (CODE 7), which calls `LoadStartupSeg`, so CODE 7 and CODE 2 are both loaded before anything else. It then calls:
1. `StartUpGame` (CODE 2).
2. `PlayTitleScreen` (title music and picture until a click).
3. `FlushEvents(everyEvent, 0)`.

It then sets `gState` to 1. `StartUpGame` already did this, so the assignment is redundant.

**Main loop.** It repeats until `gState = stQuit`. Each pass tests two groups of states in order, so a single pass can go from the menu straight into play.

| gState | name | meaning | set by |
|---|---|---|---|
| 0 | `stNewGame` | new game | File > New Game (`InitNewGame`) |
| 1 | `stMenu` | no game running (start-up, all players dead) | `StartUpGame`, main, `PlayerDies` |
| 2 | `stPaused` | game paused | Esc or ` during play (`MovePlayers`) |
| 3 | `stPlaying` | playing | `GameLoop` only |
| 4 | `stLevelOver` | level finished | `GameLoop` (treasure clock), `PlayerDies`, `UpdatePlayer` (all living players left by an exit) |
| 5 | `stResume` | resume a paused or loaded game | File > Resume, `LoadGame` |
| 6 | `stResurrect` | resurrect the missing player | File > Resurrect |
| 7 | `stQuit` | quit | File > Quit |

States 3 and 4 only occur inside `GameLoop`, which loops while `gState` is 4, 0, 5 or 6. It returns only with 1 or 2, because Quit is reachable only from the menu.

**`gState` in [1, 2]: menu mode.**
1. Calls `LoadMenuSegments` to reload CODE 7 and CODE 2.
2. Runs `MenuEventLoop` until a menu command sets another state.
3. Calls `UnloadSeg(@MenuEventLoop)` and `UnloadSeg(@StartUpGame)`, which makes CODE 7 and CODE 2 purgeable.

**`gState` in [0, 5, 6]: play.**
1. `StartSoundTask` installs the sound VBL and starts the driver. Calling it reloads CODE 2 if it was purged.
2. `UnloadSeg(@StartUpGame)` marks CODE 2 purgeable again for the game.
3. `PreloadSegments` (CODE 12) loads the drawing and game segments: CODE 4, 3, 5, 6, 8, 10, 9 and 11.
4. `GameLoop` runs.
5. Afterwards the main program unloads, in order, CODE 12 (`GameLoop`), 10 (`UpdateMonsters`), 11 (`MovePlayers`), 9 (`PickNextLevel`), 8 (`PlayerDies`), 6 (`DRAWSCRE`), 3 (`DRAWBLOC`), 4 (`DRAWSPRI`) and 5 (`Scroll`).
6. `StopSoundTask` removes the sound VBL. This brings CODE 2 back in, and it stays loaded until the next menu pass unloads it.

**Exit.** When the loop ends, `ShutDownGame` closes the resource file, removes the sound task and restores the volume.

- *Calls:* `LoadMenuSegments`, `StartUpGame`, `PlayTitleScreen`, `MenuEventLoop`, `StartSoundTask`, `PreloadSegments`, `GameLoop`, `StopSoundTask`, `ShutDownGame`
- *Assigns:* `gState`
- *Takes the address of:* `MenuEventLoop`, `StartUpGame`, `GameLoop`, `UpdateMonsters`, `MovePlayers`, `PickNextLevel`, `PlayerDies`, `DRAWSCRE`, `DRAWBLOC`, `DRAWSPRI`, `Scroll`
- *Toolbox and runtime:* `FlushEvents`, `UnloadSeg`

### CODE 2: start-up (`seg02.inc`)

Start-up and shut-down, the graphics and sound loaders, the constant tables, the two VBL tasks, the title screen. Compiled `{$D-}`. CODE 2 is loaded for the menus (`LoadMenuSegments`) and unloaded before play; `SelectFloorSet`, `SelectWallSet` and `LoadPlayerClass` are also called from CODE 7 (`LoadGame`, `InitPlayerClass`).

#### `GetScreenBase`

`INLINE function GetScreenBase: longint` · [seg02.inc:29](../src/seg02.inc#L29)

INLINE function that returns the low-memory global ScreenBase ($0824), the address of the main screen bitmap. It is a single `move.l (ScreenBase).w,(sp)` that writes straight into the function result slot.

- *Called by:* `AllocOffscreen`

#### `InitGlobalsAndTileTable`

`procedure InitGlobalsAndTileTable` · [seg02.inc:41](../src/seg02.inc#L41)

Reserves 79544 bytes low in the heap (`ResrvMem`) and then allocates every graphics buffer with `NewPtr`: 320 bytes each for SymbolMaps (`g_TilePtrByCell[64]`) and NumberMaps (`g_TilePtrByCell[63]`), 1152 each for the pointer picture and shadow (`gPointerPic[0]`, `gPointerShd[0]`), 3384 for the 47 maze tiles (`g_TilePtrByCell[0]`), 4096 each for the picture and shadow of both heroes, 7168 each for the shot picture and shadow, 3072 each for the six monster kinds' picture and shadow, and 2816 each for the object picture and shadow. If `MemError` is non-zero afterwards it beeps three times and calls `ExitToShell`. `MemError` only reflects the last `NewPtr` (the object shadow), so an earlier failure goes unnoticed.

Then it fills the address tables by slicing those blocks:
- Tiles (72 bytes, 24x24 at 1 bit): `g_TilePtrByCell[0..40]` are consecutive tiles of MazeMaps (0..21 floor, 22..40 walls). Entries 41..56 are aliases of tiles 22..37. Entries 57..62 point at MazeMaps tiles 41..46, the six tiles after the wall set. The arithmetic is `(tile-56)*72 + g_TilePtrByCell[40]`.
- Objects (128 bytes, 32x32): `gObjPic`/`gObjShd[1..22]` are consecutive. 23..31 cycle through objects 20, 21, 22 (`(obj-23) mod 3`).
- Shots: 7 shot kinds times the 8 valid direction masks 1, 2, 3, 4, 6, 8, 9, 12, 128 bytes each, filled into `gShotPic`/`gShotShd[shot, dir]`. Invalid masks are left unset.
- Pointer: nine 128-byte frames for directions 0, 1, 2, 3, 4, 6, 8, 9, 12 in `gPointerPic`/`gPointerShd`.
- Heroes (per player): the block holds 4 frames of 1024 bytes (8 directions x 128). Animation index 0 = frame 0, 1 = frame 1, 2 = frame 2, 3 = frame 1, 4 = frame 0, 5 = frame 2 and 6 = frame 3 (the picture used going down an exit).
- Monsters (per kind 1..6): the same layout with 3 frames. Indices 0..5 map to frames 0, 1, 2, 1, 0, 2. Index 6 is not set.

The locals `unused`, `spare`, `spare2` are never used.

- *Called by:* `StartUpGame`
- *Assigns:* `gHeroPic`, `gHeroShd`, `gMonPic`, `gMonShd`, `gObjPic`, `gObjShd`, `gPointerPic`, `gPointerShd`, `gShotPic`, `gShotShd`, `g_TilePtrByCell`
- *Toolbox and runtime:* `ExitToShell`, `NewPtr`, `ResrvMem`, `SysBeep`

#### `LoadMaps`

`procedure LoadMaps` · [seg02.inc:168](../src/seg02.inc#L168)

Opens `Gauntlet.maps` and copies each shared graphic set into the buffers that `InitGlobalsAndTileTable` allocated, using `LoadMap`: MazeMaps (3384 bytes), object picture/shadow (2816), shot picture/shadow (7168), PointerMaps/PointerShdw (1152), SymbolMaps and NumberMaps (320 each), and the picture/shadow sets for the six monster kinds (3072 each). The kinds are mapped as 1 Ghost, 2 Grunt, 3 Sorcerer, 4 Lobber, 5 Demon, 6 Death. It then closes the file. Hero graphics are not loaded here; `LoadPlayerClass` loads them.

- *Called by:* `StartUpGame`
- *Calls:* `LoadMaps.LoadMap`
- *Reads:* `gMonPic`, `gMonShd`, `gObjPic`, `gObjShd`, `gPointerPic`, `gPointerShd`, `gShotPic`, `gShotShd`, `g_TilePtrByCell`
- *Toolbox and runtime:* `CloseResFile`, `OpenResFile`

#### `LoadMaps.LoadMap`

`procedure LoadMap(name: Str255; dest: longint; size: longint)` · [seg02.inc:174](../src/seg02.inc#L174)

Fetches the 'maps' resource called `name`, locks it, `BlockMove`s `size` bytes to address `dest`, and releases the resource. There is no nil check and no size check. PointerMaps and PointerShdw are one 32x32 sprite (128 bytes), but 1152 bytes are copied, so the bytes after the resource end up in the other eight pointer frames.

- *Called by:* `LoadMaps`
- *Toolbox and runtime:* `BlockMove`, `GetNamedResource`, `HLock`, `ReleaseResource`

#### `LoadSoundSlot`

`procedure LoadSoundSlot(slot: integer; priority: integer; name: Str255)` · [seg02.inc:211](../src/seg02.inc#L211)

Loads the GSND resource `name` into sound slot `slot` with priority `priority`. It disposes any buffer already in `gSoundBufs[slot]`, which matters when `LoadPlayerClass` reloads the class sounds. It then allocates the resource size plus 370 bytes, copies the resource (header included) and fills the 370 extra bytes with 128 (silence). `gSoundPrio[slot]` gets the priority and `gSoundLen[slot]` the full buffer size. The 370-byte tail matches the threshold in the sound VBL task, which switches to the next sound when the driver is within 370 bytes of the end. So a sound never plays any of its padding.

- *Called by:* `LoadSounds`, `LoadPlayerClass`
- *Assigns:* `gSoundBufs`, `gSoundLen`, `gSoundPrio`
- *Toolbox and runtime:* `BlockMove`, `DisposPtr`, `GetHandleSize`, `GetNamedResource`, `GetPtrSize`, `HLock`, `NewPtr`, `ReleaseResource`

#### `LoadSounds`

`procedure LoadSounds` · [seg02.inc:234](../src/seg02.inc#L234)

Clears `gSoundBufs[0..30]`, opens `Gauntlet.snds` and loads the fixed sounds. Slot 0 is a silent buffer built by hand. `gCurPrio` is set to 0 and the file is closed.

| slot | name | prio | GSND |
|---|---|---|---|
| 1 | `sndExit` | 100 | Exit |
| 2 | `sndMagic` | 70 | Magic |
| 3 | `sndHit` | 40 | Hit |
| 4 | `sndGhost` | 40 | Ghost |
| 6 | `sndDoor` | 60 | Door |
| 7 | `sndKey` | 50 | Key |
| 8 | `sndChest` | 20 | Chest |
| 9 | `sndFood` | 50 | Food |
| 10 | `sndLobber` | 40 | Lobber |
| 11 | `sndDeath` | 60 | Death |
| 12 | `sndScream` | 100 | Scream |
| 13 | `sndTransporter` | 60 | Transporter |
| 14 | `sndCountDown` | 30 | CountDown |
| 15 | `sndHeartBeat` | 60 | HeartBeat |
| 24 | `sndWelcome` | 150 | Welcome |
| 25 | `sndNeedsFood` | 150 | Needs Food Badly |
| 26 | `sndAboutToDie` | 150 | Is About to Die |
| 27 | `sndLifeForce` | 150 | Your Life Force is Running Out |
| 28 | `sndShotFood` | 150 | Shot the Food |

Besides these, `sndSilence` is slot 0, and `sndStop` (29) and `sndMusic` (30) are filled while music plays. Player p's class sounds are p + `sndWeapon0` (the shot), p * 3 + `sndHurtA0` and `sndHurtB0` (the two cries) and p * 3 + `sndClass0` (the spoken class name); `LoadPlayerClass` loads them.

Slot 0 is 746 bytes of 128 (silence) with priority 0. Its first 6 bytes are overwritten with a Sound Driver free-form header: mode 0 and rate $00005500, a Fixed value of about 0.33, roughly 7.4 kHz. Slot 5 stays empty. Slots 16..23 are filled by `LoadPlayerClass`. Slots 29 and 30 are used by the music code in CODE 7 and CODE 12.

- *Called by:* `StartUpGame`
- *Calls:* `LoadSoundSlot`
- *Assigns:* `gCurPrio`, `gSoundBufs`, `gSoundLen`, `gSoundPrio`
- *Toolbox and runtime:* `CloseResFile`, `GetPtrSize`, `NewPtr`, `OpenResFile`, `StuffHex`

#### `InitConstTables`

`procedure InitConstTables` · [seg02.inc:274](../src/seg02.inc#L274)

Fills the direction tables with `StuffHex` and computes three lookup tables. Direction masks are 1 up, 2 left, 4 down and 8 right, with diagonals as their sums.
- `g_DirVectors[0..12]` (Point v,h) holds the one-unit step for each mask: 1 (-1,0), 2 (0,-1), 3 (-1,-1), 4 (1,0), 6 (1,-1), 8 (0,1), 9 (-1,1), 12 (1,1). The others are (0,0).
- `gDirProbes[dir, 1..3]` (dy, dx) holds the three units to test in front of a 3x3-unit object moving in direction `dir`. Up tests (-1,0), (-1,1), (-1,2). Left tests (0,-1), (1,-1), (2,-1). Down tests (3,0..2). Right tests (0..2,3). A diagonal tests the two side units plus the corner, e.g. up-left (1,-1), (-1,-1), (-1,1). The first string covers dirs 0..9 and the second covers dir 12. Rows 10 and 11 stay zero.
- `gNextDir` turns a direction 45 degrees counterclockwise: 1→3→2→6→4→12→8→9→1. Invalid masks map to 0.
- `g_DirRotations[dir, k]` gives `dir` turned k times 90 degrees counterclockwise for k = 0..3, e.g. row 1 = 1, 2, 4, 8 and row 3 = 3, 6, 12, 9. Entries k = 4..7 and the rows of invalid masks are 0.
- `g_CellToPixel[i] := i*3` for i = 0..45 and `gPixelToCell[i] := i div 3` for i = 0..95. Both are in 8-pixel cell units: the first maps tile index to its first cell, and the second maps cell to tile. `g_CellToPixel` is declared `[0..43]`, so the loop writes two entries past its end, into the unreferenced `x509C` (range checks are off).
- `gColTable[i] := (i + 96) mod 96` for i = -96..192. This wraps any relative unit coordinate onto the 96-unit (32-cell) map.

- *Called by:* `StartUpGame`
- *Assigns:* `gColTable`, `gDirProbes`, `gNextDir`, `gPixelToCell`, `g_CellToPixel`, `g_DirRotations`, `g_DirVectors`
- *Toolbox and runtime:* `StuffHex`

#### `LoadPlayerClass`

`procedure LoadPlayerClass(player: integer; cls: SignedByte)` · JT[41] · [seg02.inc:308](../src/seg02.inc#L308)

Loads hero graphics and class sounds for `player` (1 or 2) and class `cls` (0 Elf, 1 Valkyrie, 2 Warrior, 3 Wizard). From `Gauntlet.maps` it copies 4096 bytes of `<Elf|Val|War|Wiz>PicMaps` into `gHeroPic[player][1,0]`, and likewise the `...ShdMaps` into `gHeroShd`. From `Gauntlet.snds` it loads four slots:
- `player+15` (slot 16 or 17) is the weapon sound at priority 20: arrow, sword, axe or fireball.
- `player*3+15` and `player*3+16` (18/19 or 21/22) are the two pain sounds at priority 50: `Eooh`/`Eow`, `Vooh`/`Vow`, `Wooh`/`Wow` or `Zooh`/`Zow`.
- `player*3+17` (20 or 23) is the spoken class name at priority 150.

Any other `cls` value, such as 4 for "nobody", leaves `h` uninitialised before `HLock`/`BlockMove`, so callers must not pass one.

- *Called by:* `InitPlayerClass`, `LoadGame`
- *Calls:* `LoadSoundSlot`
- *Reads:* `gHeroPic`, `gHeroShd`
- *Toolbox and runtime:* `BlockMove`, `CloseResFile`, `GetNamedResource`, `HLock`, `OpenResFile`, `ReleaseResource`

#### `SelectFloorSet`

`procedure SelectFloorSet(n: integer)` · JT[42] · [seg02.inc:365](../src/seg02.inc#L365)

Copies 'maps' resource `Floor0`..`Floor7` (selected by `n`) from `Gauntlet.maps` over the first 1584 bytes of the tile block, which are the 22 floor tiles 0..21. Any `n` outside 0..7 leaves the handle uninitialised.

- *Called by:* `LoadGame`
- *Reads:* `g_TilePtrByCell`
- *Toolbox and runtime:* `BlockMove`, `CloseResFile`, `GetNamedResource`, `HLock`, `OpenResFile`, `ReleaseResource`

#### `SelectWallSet`

`procedure SelectWallSet(n: integer)` · JT[43] · [seg02.inc:390](../src/seg02.inc#L390)

Copies 'maps' resource `Wall0`..`Wall5` (selected by `n`) from `Gauntlet.maps` over 1368 bytes starting at tile 22, which are the 19 wall tiles 22..40. The aliases 41..56 see the new walls automatically. Any `n` outside 0..5 leaves the handle uninitialised.

- *Called by:* `LoadGame`
- *Reads:* `g_TilePtrByCell`
- *Toolbox and runtime:* `BlockMove`, `CloseResFile`, `GetNamedResource`, `HLock`, `OpenResFile`, `ReleaseResource`

#### `BuildSoundTask`

`function BuildSoundTask(table: longint): ProcPtr` · [seg02.inc:412](../src/seg02.inc#L412)

Allocates 256 bytes, writes the sound VBL task's machine code into it with two `StuffHex` calls (the second at offset 62), and patches the 32-bit operand at offset 2 (`movea.l #table,a0`) with `table`. It returns the block as the task's `ProcPtr`.

What the task does, every time it runs:
1. It sets its own `vblCount` back to 2, so it runs every 2 ticks.
2. If `ioReqCount - 370 <= ioActCount` in `gSoundPB`, the driver is within 370 bytes of the end of the current buffer. The task then switches to slot `gCurSound`, or to slot 0 (silence) if none is queued.
3. Otherwise, if a sound is queued, it switches only when `gSoundPrio[gCurSound] <= ioReqCount - 370`. That compares a priority with a byte count, so it is true in practice and a queued sound starts at once. Callers already compare the priority with `gCurPrio` before queueing (e.g. CODE 8).

"Switching" means writing `gCurPrio` := the slot's priority, `ioReqCount` := `gSoundLen[slot]` and `ioBuffer` := `gSoundBufs[slot]`, then clearing `ioActCount` and `gCurSound`. The task rewrites the Sound Driver's running asynchronous write instead of issuing a new one.

When nothing is queued and the buffer is not near its end, the `beq` jumps into the middle of an instruction (marked sic). The words run as `ori.b #$BC,(a0)+; ori.b #0,d0; rts`, which ORs $BC into the top byte of the table's first entry, the address of `gSoundVBL`. On a 24-bit-addressing Mac the top byte is ignored, so this is harmless. With 32-bit addressing the task would fault on its next run.

- *Called by:* `InstallSoundTask`
- *Toolbox and runtime:* `NewPtr`, `StuffHex`

#### `InstallSoundTask`

`procedure InstallSoundTask` · [seg02.inc:453](../src/seg02.inc#L453)

Allocates a 28-byte table of seven addresses for the sound task: `gSoundVBL`, `gSoundPB`, `gCurPrio`, `gSoundBufs`, `gSoundPrio`, `gSoundLen` and `gCurSound`, at offsets 0..24. It fills `gSoundVBL` with qType vType, vblAddr from `BuildSoundTask(table)`, vblCount 1 and phase 0, and zeroes `gCurPrio` and `gCurSound`. It does not install the task; `StartSoundTask` does.

- *Called by:* `StartUpGame`
- *Calls:* `BuildSoundTask`
- *Assigns:* `gCurPrio`, `gCurSound`, `gSoundVBL`
- *Reads:* `gSoundBufs`, `gSoundLen`, `gSoundPB`, `gSoundPrio`
- *Toolbox and runtime:* `NewPtr`

#### `StartSoundTask`

`procedure StartSoundTask` · JT[47] · [seg02.inc:485](../src/seg02.inc#L485)

Installs `gSoundVBL` with `VInstall`. It then starts an asynchronous `PBWrite` to the Sound Driver (refNum -4) of slot 0's 746-byte silent buffer, with no completion routine. The VBL task keeps that single write alive by swapping in sound buffers and resetting `ioActCount`. Errors are ignored.

- *Called by:* `ShowAboutBox`, `PlayTitleScreen`, `(main program)`
- *Assigns:* `gSoundPB`
- *Reads:* `gSoundBufs`, `gSoundVBL`
- *Toolbox and runtime:* `PBWrite`, `VInstall`

#### `StopSoundTask`

`procedure StopSoundTask` · JT[48] · [seg02.inc:500](../src/seg02.inc#L500)

Removes the sound VBL task (`VRemove`) and zeroes `gCurSound` and `gCurPrio`. The pending Sound Driver write is not killed; it simply plays out its current buffer.

- *Called by:* `ShowAboutBox`, `PlayTitleScreen`, `(main program)`
- *Assigns:* `gCurPrio`, `gCurSound`
- *Reads:* `gSoundVBL`
- *Toolbox and runtime:* `VRemove`

#### `MakeMouseTask`

`procedure MakeMouseTask` · [seg02.inc:512](../src/seg02.inc#L512)

Allocates 32 bytes and writes a small VBL routine into them. The routine stores the point (v 171, h 256) into the low-memory MTemp, RawMouse and Mouse. `gMouseVBL` is filled in with vblCount 1 and phase 0 but not installed; `RestartMouseVBL` (CODE 12) installs it at the start of each play phase. The routine does not reset its `vblCount`, so after one run it stays dormant in the VBL queue: it centres the mouse once per `RestartMouseVBL`, not every tick.

- *Called by:* `StartUpGame`
- *Assigns:* `gMouseVBL`
- *Toolbox and runtime:* `NewPtr`, `StuffHex`

#### `SaveWindowImage`

`procedure SaveWindowImage` · JT[45] · [seg02.inc:533](../src/seg02.inc#L533)

Copies the game window's bits into the offscreen bitmap `gOffBits` (`CopyBits`, srcCopy) so a dialog can later be erased by `RestoreWindowImage`.

- *Called by:* `PlayTitleScreen`
- *Reads:* `gOffBits`, `gWindow`
- *Toolbox and runtime:* `CopyBits`

#### `RestoreWindowImage`

`procedure RestoreWindowImage` · JT[46] · [seg02.inc:540](../src/seg02.inc#L540)

Copies `gOffBits` back into the game window, clipped to the window's `visRgn`.

- *Called by:* `RedrawWindowAndMenus`, `PlayTitleScreen`
- *Reads:* `gOffBits`, `gWindow`
- *Toolbox and runtime:* `CopyBits`

#### `OpenGameWindow`

`procedure OpenGameWindow` · [seg02.inc:548](../src/seg02.inc#L548)

Centres a 512x342 window on the current port's rectangle (the full screen at start-up). The left edge is rounded down to a multiple of 8 so window rows start on a byte boundary; the top is not rounded. It creates a visible, frontmost `dBoxProc` window titled "Gauntlet" with no close box. The window's `visRgn` is forced to its whole `portRect`, so drawing is not clipped by the menu bar when the window sits at (0,0). The window becomes the current port and its `portBits` are copied into `gScreenBits`. `gDirectScreen` is 1 only when the window is at (0,0) and the screen rows are 64 bytes (a 512-pixel classic screen); `Scroll` then reads the screen memory directly. Finally `gOffBits` is set to a 512x342, 64-byte-row bitmap at `gOffscreen`.

- *Called by:* `StartUpGame`
- *Assigns:* `gDirectScreen`, `gOffBits`, `gScreenBits`, `gWindow`
- *Reads:* `gOffscreen`
- *Toolbox and runtime:* `NewWindow`, `OffsetRect`, `RectRgn`, `SetPort`, `SetRect`

#### `AllocOffscreen`

`procedure AllocOffscreen` · [seg02.inc:577](../src/seg02.inc#L577)

Saves the screen's base address in `gScreenBase` and allocates the 21888-byte (342 rows x 64 bytes) offscreen buffer `gOffscreen`.

- *Called by:* `StartUpGame`
- *Calls:* `GetScreenBase`
- *Assigns:* `gOffscreen`, `gScreenBase`
- *Toolbox and runtime:* `NewPtr`

#### `DrawTitleScreen`

`procedure DrawTitleScreen` · JT[44] · [seg02.inc:586](../src/seg02.inc#L586)

Copies the 'maps' resource `Title` (a raw 512x342 1-bit image, 21888 bytes) straight into the offscreen buffer. It then brings the game window to the front, resets its `visRgn` to the whole port, fills it white and draws PICT 12000 into it. The title image stays in the offscreen buffer for `PlayTitleScreen` to reveal.

- *Called by:* `PlayTitleScreen`
- *Reads:* `gOffscreen`, `gWindow`
- *Toolbox and runtime:* `BlockMove`, `DrawPicture`, `FillRect`, `GetNamedResource`, `GetResource`, `HLock`, `RectRgn`, `ReleaseResource`, `SelectWindow`

#### `SetUpMenus`

`procedure SetUpMenus` · [seg02.inc:605](../src/seg02.inc#L605)

Initialises the Menu Manager, installs menu bar 1000 (Apple, File, Options), adds the desk accessories ('DRVR') to the Apple menu (menu 1) and draws the bar.

- *Called by:* `StartUpGame`
- *Toolbox and runtime:* `AddResMenu`, `DrawMenuBar`, `GetMHandle`, `GetNewMBar`, `InitMenus`, `SetMenuBar`

#### `StartUpGame`

`procedure StartUpGame` · JT[38] · [seg02.inc:615](../src/seg02.inc#L615)

Runs the whole start-up in this order:
1. Initialises QuickDraw, the Window Manager, TextEdit, dialogs and the cursor.
2. Calls `AllocOffscreen` and `OpenGameWindow`.
3. Opens the application's resource file 'Gauntlet' into `gResRef` and records the default volume in `gVRefNum` (`GetVol` into a 268-byte name buffer).
4. Calls `SetUpMenus`, `InitGlobalsAndTileTable` and `LoadMaps`.
5. Seeds `randSeed` from `TickCount` and calls `InitConstTables` and `LoadSounds`.
6. Saves the sound volume in `gOldSoundVol`.
7. Calls `InstallSoundTask` and `MakeMouseTask`.

It then sets the game defaults:
- `gState` := `stMenu` (no game).
- One player (`gTwoPlayers` 0). Player 1 is an Elf (`pClass` 0) on mouse controls (`gP1Controls` 0). Player 2 has class 4 and controls 4, meaning nobody.
- The pointer is shown (`gShowPointer` 1) and `gMousePt` is (0,0).
- The default save name is 'Gaunt Save'.
- There are no monsters on screen, both players' `pState` is 0 (not in the game), and the speech queue (`gSpeechFirst`, `gSpeechNext`) is empty.

- *Called by:* `(main program)`
- *Calls:* `AllocOffscreen`, `OpenGameWindow`, `SetUpMenus`, `InitGlobalsAndTileTable`, `LoadMaps`, `InitConstTables`, `LoadSounds`, `InstallSoundTask`, `MakeMouseTask`
- *Assigns:* `gMousePt`, `gOldSoundVol`, `gP1Controls`, `gP2Controls`, `gPlayers`, `gResRef`, `gSaveName`, `gShowPointer`, `gSpeechFirst`, `gSpeechNext`, `gState`, `gTwoPlayers`, `gVRefNum`, `g_OnScreenMonsterCount`
- *Toolbox and runtime:* `GetSoundVol`, `GetVol`, `InitCursor`, `InitDialogs`, `InitGraf`, `InitWindows`, `OpenResFile`, `SetPort`, `SetPt`, `TEInit`, `TickCount`

#### `ShutDownGame`

`procedure ShutDownGame` · JT[39] · [seg02.inc:657](../src/seg02.inc#L657)

Closes the application resource file, removes the sound VBL task and restores the sound volume saved at start-up. The `VRemove` usually fails silently, because `StopSoundTask` has already removed the task (or play never started). The mouse VBL task, which `RestartMouseVBL` left dormant in the VBL queue, is not removed.

- *Called by:* `(main program)`
- *Reads:* `gOldSoundVol`, `gResRef`, `gSoundVBL`
- *Toolbox and runtime:* `CloseResFile`, `SetSoundVol`, `VRemove`

#### `LoadStartupSeg`

`procedure LoadStartupSeg` · JT[40] · [seg02.inc:667](../src/seg02.inc#L667)

Empty procedure: calling it makes the Segment Loader load CODE 2. It is used by `LoadMenuSegments` (CODE 7).

- *Called by:* `LoadMenuSegments`

### CODE 3: tile blitter (`seg03.inc`)

`DRAWBLOC` and its nine INLINE tile copies (section 5.2). Compiled `{$D+}`.

#### `CopyTile3x24`, `CopyTile3x8`, `CopyTile3x16`, `CopyTile1x24`, `CopyTile1x8`, `CopyTile1x16`, `CopyTile2x24`, `CopyTile2x8`, `CopyTile2x16`

INLINE `CopyTile3x24(dst: longint; src: longint)` and its siblings · [seg03.inc:18](../src/seg03.inc#L18)–221

INLINE tile copiers: `CopyTileWxH(dst, src)` copies W bytes (1, 2 or 3) of each of H rows (8, 16 or 24) from a 3-byte-per-row tile at `src` to the 64-byte-per-row offscreen buffer at `dst`. 3x24 is a whole 24x24 tile; the others are the parts left when a tile is cut by the playfield edges.

- *Expanded in:* `DRAWBLOC`

#### `LOADBLOC`

`procedure LOADBLOC` · [seg03.inc:251](../src/seg03.inc#L251)

Empty procedure: calling it loads CODE 3. `PreloadSegments` (CODE 12) uses it.

- *Called by:* `PreloadSegments`

#### `DRAWBLOC`

`procedure DRAWBLOC(x: integer; y: integer; tile: longint)` · JT[61] · [seg03.inc:260](../src/seg03.inc#L260)

Draws the tile whose 72-byte bitmap is at `tile` at map position (`x`, `y`) into the offscreen buffer. The position is in 8-pixel units and is the tile's top-left unit. The screen unit is `gColTable[x - gScroll.h]` (same for y), which wraps to 0..95. The 336x336 playfield is 42 units wide (byte columns 0..41) and 42 rows of 8 lines (512 bytes per unit row). A screen unit of 0..39 means the whole tile fits. 94 and 95 mean the tile starts 2 or 1 units before the left/top edge, so only its last third or two thirds show. 40 and 41 mean only the first two thirds or first third fit before the right/bottom edge. Every other value (42..93) is off screen and nothing is drawn.

The 5x5 combinations select one copier:

| cx \ cy | 0..39 | 94 | 95 | 40 | 41 |
|---|---|---|---|---|---|
| 0..39 | 3x24 | 3x8 (src+48) | 3x16 (src+24) | 3x16 | 3x8 |
| 94 | 1x24 (src+2) | 1x8 (+50) | 1x16 (+26) | 1x16 (+2) | 1x8 (+2) |
| 95 | 2x24 (src+1) | 2x8 (+49) | 2x16 (+25) | 2x16 (+1) | 2x8 (+1) |
| 40 | 2x24 | 2x8 (+48) | 2x16 (+24) | 2x16 | 2x8 |
| 41 | 1x24 | 1x8 (+48) | 1x16 (+24) | 1x16 | 1x8 |

A source offset skips the hidden left bytes or top rows. Rows clipped at the top are written at buffer row 0, and rows clipped at the bottom start at unit row 40 (offset 20480) or 41 (20992).

- *Called by:* `Scroll`, `ERASESPR`, `DRAWSCRE`, `SetFloorShadow`, `UpdateMonsters`, `IdleWallsToExits`, `TrapRemovesWalls`, `MoveShots`, `GameLoop`
- *Calls:* `CopyTile3x24`, `CopyTile3x8`, `CopyTile3x16`, `CopyTile1x24`, `CopyTile1x8`, `CopyTile1x16`, `CopyTile2x24`, `CopyTile2x8`, `CopyTile2x16`
- *Reads:* `gColTable`, `gOffscreen`, `gScroll`

### CODE 4: sprite blitter (`seg04.inc`)

`DRAWSPRI` and its sixteen INLINE masked blitters (section 5.3). Compiled `{$D+}`; the 49 expansions make this the largest segment.

#### `LOADSPRI`

`procedure LOADSPRI` · [seg04.inc:13](../src/seg04.inc#L13)

Empty procedure. Its only job is to exist: the segment preloader in CODE 12 calls it so that CODE 4 (the sprite blitter, 26 KB) is loaded before play starts.

- *Called by:* `PreloadSegments`

#### `SprBlit4x32`, `SprBlit4x8`, `SprBlit4x16`, `SprBlit4x24`, `SprBlit3x32`, `SprBlit3x8`, `SprBlit3x16`, `SprBlit3x24`, `SprBlit2x32`, `SprBlit2x8`, `SprBlit2x16`, `SprBlit2x24`, `SprBlit1x32`, `SprBlit1x8`, `SprBlit1x16`, `SprBlit1x24`

INLINE `SprBlit4x32(dest: longint; image: longint; mask: longint)` and its siblings · [seg04.inc:21](../src/seg04.inc#L21)–1228

Sixteen fully unrolled INLINE masked blitters, one for each clipped size of a 32x32 sprite: `SprBlitWxH` draws W bytes (W*8 pixels, W = 4, 3, 2, 1) by H lines (H = 32, 24, 16, 8) into the offscreen buffer with `dest := dest and mask or image`, byte by byte. `dest` is an absolute offscreen address (64 bytes per line); `image` and `mask` point into 4-byte-per-line sprite data, already advanced by `DRAWSPRI` past any clipped lines and columns. The narrower versions skip the 4-W unused source bytes after each line. Each pops its own 12 bytes of arguments.

- *Expanded in:* `DRAWSPRI`

#### `DRAWSPRI`

`procedure DRAWSPRI(col: integer; row: integer; image: longint; mask: longint)` · JT[63] · [seg04.inc:1292](../src/seg04.inc#L1292)

Draws one 32x32 masked sprite (`image` and `mask` each 4 bytes x 32 lines = 128 bytes) into the offscreen buffer `gOffscreen`, clipped to the 42 x 42-unit playfield (336 x 336 pixels; one unit = one byte column = 8 pixels across, or one 8-line band = 512 bytes down). `col` and `row` are absolute map units.

First both are made relative to the scroll position and wrapped into 0..95 through `gColTable` (indexed with `+ 96` so the index never goes below the table's -96 lower bound). After that, values near 96 mean "just off the left or top edge" (95 = -1, 94 = -2, 93 = -3). The horizontal value is used directly as the byte column. The vertical value is one-based: the sprite's top band is `row - 1`. A sprite therefore starts 8 lines above the tile at the same unit (`DRAWBLOC` uses `cy` itself), which is why `ERASESPR` redraws from `v - 1`.

The procedure is a case on `col` with a case on `row` nested in each arm. The column choice sets the width and the start byte:

| `col` | width | dest column | image/mask offset |
|---|---|---|---|
| 0..38 | 4 bytes | `col` | +0 |
| 39 | 3 | 39 | +0 (right byte clipped) |
| 40 | 2 | 40 | +0 |
| 41 | 1 | 41 | +0 |
| 95 | 3 | 0 | +1 (left byte clipped) |
| 94 | 2 | 0 | +2 |
| 93 | 1 | 0 | +3 |

The row choice sets the height, the start band and how many lines of source to skip (32 bytes per clipped 8-line band):

| `row` | lines | dest band (offset) | source skip |
|---|---|---|---|
| 1..39 | 32 | `row - 1` (`(row-1)*512`) | 0 |
| 0 | 24 | 0 | +32 |
| 95 | 16 | 0 | +64 |
| 94 | 8 | 0 | +96 |
| 40 | 24 | 39 (19968) | 0 |
| 41 | 16 | 40 (20480) | 0 |
| 42 | 8 | 41 (20992) | 0 |

The blitter `SprBlit<width>x<lines>` is then called with `gOffscreen + band offset + column`, `image + skip + colOffset`, `mask + skip + colOffset`. Any other value (col 42..92, row 43..93) is fully off screen and nothing is drawn. All 49 combinations are written out explicitly, one call per case.

Bug (marked `sic`): in the `col = 93` arm the cases `row = 41` and `row = 42` pass the absolute addresses 20480 and 20992 without adding `gOffscreen`. A sprite sticking 3 units out of the bottom-left corner is not drawn into the frame. Instead 1 byte x 16 (or 8) lines of low memory at $5000/$5200 are ANDed and ORed with sprite data.

- *Called by:* `SHOWPOIN`, `REFRESHS`, `GameLoop`
- *Calls:* `SprBlit4x32`, `SprBlit4x8`, `SprBlit4x16`, `SprBlit4x24`, `SprBlit1x32`, `SprBlit1x8`, `SprBlit1x16`, `SprBlit1x24`, `SprBlit2x32`, `SprBlit2x8`, `SprBlit2x16`, `SprBlit2x24`, `SprBlit3x32`, `SprBlit3x8`, `SprBlit3x16`, `SprBlit3x24`
- *Reads:* `gColTable`, `gOffscreen`, `gScroll`

### CODE 5: scroller (`seg05.inc`)

`Scroll` and its three INLINE row shifters (section 5.4). Compiled `{$D+}`.

#### `ShiftRows42`, `ShiftRows41`, `ShiftRows40`

INLINE `ShiftRows42(src: longint; dst: longint; rows: longint)` and its siblings · [seg05.inc:14](../src/seg05.inc#L14)–43

INLINE row movers: `ShiftRowsN(src, dst, rows)` copies N bytes (42, 41 or 40) of each of `rows` rows from `src` to `dst`, both with 64-byte rows. They move longs plus a word, bytes, or words respectively. `Scroll` uses them for a horizontal shift of 0, 1 or 2 units.

- *Expanded in:* `Scroll`

#### `LOADSCRO`

`procedure LOADSCRO` · [seg05.inc:57](../src/seg05.inc#L57)

Empty procedure: calling it loads CODE 5. `PreloadSegments` (CODE 12) uses it.

- *Called by:* `PreloadSegments`

#### `Scroll`

`procedure Scroll(dx: integer; dy: integer)` · JT[65] · [seg05.inc:65](../src/seg05.inc#L65)

Builds the next frame's playfield background in the offscreen buffer after the view moved by (`dx`, `dy`) units (each -2..2). The caller, `ScrollToPlayers`, has already updated `gScroll`. `Scroll` runs every frame, and with (0,0) it simply copies the playfield unchanged.

Step 1 copies the still-visible part of the 336x336 playfield from the window into the offscreen buffer, shifted by the scroll amount:
- **Fast path** (`gDirectScreen` <> 0): the source is screen memory (`gScreenBase`). A negative dx/dy offsets the destination (by -dx bytes, -dy*512 bytes), and a positive one offsets the source. 336 - 8*|dy| rows are moved with `ShiftRows42`, `ShiftRows41` or `ShiftRows40` for |dx| = 0, 1 or 2.
- **Slow path**: `CopyBits` from the window's `portBits` to `gOffBits`. The source and destination rectangles are trimmed by 8*dx and 8*dy on the appropriate sides.

Step 2 redraws the uncovered strips with `DRAWBLOC`, each as 15 tiles. Map rows and columns wrap with `and 31`, and each tile comes from `g_TilePtrByCell[gMap[col,row]]`. A strip is 15 tiles = 45 units, enough for the 42 visible.
- dx < 0: redraw the tile column containing the left edge (`gPixelToCell[gScroll.h]`). When `gScroll.h mod 3 = 2`, also redraw the next column, because that tile shows only one cell and a 2-cell scroll uncovered part of the next tile too.
- dx > 0: when `gScroll.h mod 3 < 2`, redraw the column containing map cell `gScroll.h+39`. When `gScroll.h mod 3 > 0`, redraw the column containing `gScroll.h+42`, the tile cut by the right edge.
- dy < 0 and dy > 0: the same rules for rows, using `gScroll.v`.

The rows of a column strip start at the tile containing `gScroll.v`, and the columns of a row strip start at the tile containing `gScroll.h`.

- *Called by:* `ScrollToPlayers`
- *Calls:* `ShiftRows42`, `ShiftRows41`, `ShiftRows40`, `DRAWBLOC`
- *Reads:* `gColTable`, `gDirectScreen`, `gMap`, `gOffBits`, `gOffscreen`, `gPixelToCell`, `gScreenBase`, `gScroll`, `gWindow`, `g_CellToPixel`, `g_TilePtrByCell`
- *Toolbox and runtime:* `CopyBits`, `SetRect`

### CODE 6: screen and status panel (`seg06.inc`)

Copies between offscreen buffer and window, the floor and wall loaders used during play, redrawing the playfield, the mouse pointer, the score panel and inventory, the intro, treasure-room and splash screens. Compiled `{$D+}`, with three INLINE glyph movers (section 5.5).

#### `LOADSCRE`

`procedure LOADSCRE` · JT[84] · [seg06.inc:32](../src/seg06.inc#L32)

Empty procedure called by the segment preloader in CODE 12 to load CODE 6 into memory.

- *Called by:* `PreloadSegments`

#### `COPYFROM`

`procedure COPYFROM` · JT[85] · [seg06.inc:39](../src/seg06.inc#L39)

Copies the window's current contents into the offscreen buffer. When `gDirectScreen` is set (the window sits at (0,0) on a 512-pixel-wide screen, so screen and buffer share the 64-byte row layout) it is a single `BlockMove` of 21888 bytes (342 lines x 64) from `gScreenBase`. Otherwise it builds a temporary BitMap (bounds 0,0,512,342, rowBytes 64, base `gOffscreen`) and uses `CopyBits` srcCopy from the window's portBits/portRect. The intro and status-panel routines use it after drawing with QuickDraw directly into the window, so the offscreen frame picks those drawings up.

- *Called by:* `INTROSCR`, `Tlintro`, `Tlafter`, `SPLASHSC`, `GameLoop`
- *Reads:* `gDirectScreen`, `gOffscreen`, `gScreenBase`, `gWindow`
- *Toolbox and runtime:* `BlockMove`, `CopyBits`, `SetRect`

#### `COPYTOSC`

`procedure COPYTOSC` · JT[86] · [seg06.inc:55](../src/seg06.inc#L55)

The reverse of `COPYFROM`: puts the finished offscreen frame on screen, either one 21888-byte `BlockMove` to `gScreenBase` (direct screen) or `CopyBits` srcCopy from a 512x342 BitMap over `gOffscreen` into the window's portRect.

- *Called by:* `INTROSCR`, `SPLASHSC`, `REQUESTS`, `GameLoop`
- *Reads:* `gDirectScreen`, `gOffscreen`, `gScreenBase`, `gWindow`
- *Toolbox and runtime:* `BlockMove`, `CopyBits`, `SetRect`

#### `LOADFLOO`

`procedure LOADFLOO(floorSet: integer)` · JT[68] · [seg06.inc:72](../src/seg06.inc#L72)

Loads floor set `floorSet` (0..7, named resources 'maps' "Floor0".."Floor7") into the start of the tile bank: 1584 bytes = 22 tiles of 72 bytes (24x24 pixels, 3 bytes x 24 lines), copied to the address in `g_TilePtrByCell[0]`. `PickNextLevel` calls it with `(lvl - 1) mod 8`. It is the same as `SelectFloorSet` in CODE 2 but does not open or close Gauntlet.maps. No such file ships: the `maps` resources are in the application's own resource file, which is always in the chain, so this works (and so do the CODE 2 loaders, whose `OpenResFile('Gauntlet.maps')` simply fails). There is no `else` arm, so an out-of-range set would lock and copy from an uninitialised handle.

- *Called by:* `PickNextLevel`
- *Reads:* `g_TilePtrByCell`
- *Toolbox and runtime:* `BlockMove`, `GetNamedResource`, `HLock`, `ReleaseResource`

#### `LOADWALL`

`procedure LOADWALL(wallSet: integer)` · JT[67] · [seg06.inc:93](../src/seg06.inc#L93)

Loads wall set `wallSet` (0..5, "Wall0".."Wall5"): 1368 bytes = 19 tiles of 72 bytes, copied to `g_TilePtrByCell[22]`, i.e. tiles 22..40 right after the floors. `PickNextLevel` calls it with `(lvl - 1) div 4 mod 6`. Like `SelectWallSet` in CODE 2, but without opening Gauntlet.maps.

- *Called by:* `PickNextLevel`
- *Reads:* `g_TilePtrByCell`
- *Toolbox and runtime:* `BlockMove`, `GetNamedResource`, `HLock`, `ReleaseResource`

#### `ERASESPR`

`procedure ERASESPR(h: integer; v: integer)` · JT[69] · [seg06.inc:111](../src/seg06.inc#L111)

Removes a sprite drawn with `DRAWSPRI(h, v, ...)` by repainting the background tiles under it. A sprite covers units h..h+3 across and v-1..v+2 down (see `DRAWSPRI`). The procedure finds the map cell (3 units per cell) holding unit (h, v-1): `cx := gPixelToCell[gColTable[h]]`, `cy := gPixelToCell[gColTable[v - 1]]`. It then redraws the 2 x 2 cells (cx..cx+1, cy..cy+1) with `DRAWBLOC`, taking each tile from `gMap` (wrapped with `and 31`) through `g_TilePtrByCell`. Two cells are 6 units, and the sprite's 4 units start 0..2 units into the first cell, so they always cover it. Objects and monsters are not redrawn; callers that need them redraw them afterwards.

- *Called by:* `HIDEPOIN`, `MarkPlayerCell`, `RemoveObject`, `KillMonster`, `PickupItem`, `MovePlayers`, `MoveShots`
- *Calls:* `DRAWBLOC`
- *Reads:* `gColTable`, `gMap`, `gPixelToCell`, `g_CellToPixel`, `g_TilePtrByCell`

#### `SHOWPOIN`

`procedure SHOWPOIN` · JT[70] · [seg06.inc:129](../src/seg06.inc#L129)

Draws the mouse steering pointer for the player who uses mouse control. It reads the mouse with `GetMouse` (window coordinates), scales h over 512 pixels and v over 342 pixels to 0..6 with `* 7 div`, and subtracts 3. The result is an offset of -3..+3 units from player 1's (x, y) if `gP1Controls = 0` (mouse), otherwise from player 2's. This unit position is stored back into `gMousePt`. `ReadControls` uses it as the steering target for control scheme 0, and `HIDEPOIN` uses it to erase. The pointer is drawn with `DRAWSPRI` using frame `gPointerPic[0]`/`gPointerShd[0]`. The other direction frames set up in CODE 2 are never used here. `GameLoop` calls it only when `gState = stPlaying` and `gShowPointer` is set.

- *Called by:* `GameLoop`
- *Calls:* `DRAWSPRI`
- *Assigns:* `gMousePt`
- *Reads:* `gP1Controls`, `gPlayers`, `gPointerPic`, `gPointerShd`
- *Toolbox and runtime:* `GetMouse`, `SetPt`

#### `HIDEPOIN`

`procedure HIDEPOIN` · JT[71] · [seg06.inc:146](../src/seg06.inc#L146)

Erases the pointer drawn by `SHOWPOIN` with `ERASESPR(gMousePt.h, gMousePt.v)`, using the unit position `SHOWPOIN` stored there.

- *Called by:* `GameLoop`
- *Calls:* `ERASESPR`
- *Reads:* `gMousePt`

#### `DRAWSCRE`

`procedure DRAWSCRE` · JT[72] · [seg06.inc:153](../src/seg06.inc#L153)

Redraws the whole background: the 15 x 15 map cells starting at the cell holding the scroll position (`x0 = gPixelToCell[gScroll.h]`, same for y). Fifteen cells (45 units) cover the 42-unit playfield including partly visible cells at both edges. Rows go top to bottom and, within a row, cells go right to left. Each cell is drawn with `DRAWBLOC(g_CellToPixel[x], g_CellToPixel[y], tile)`, where the tile comes from `gMap[x and 31, y and 31]`. The map wraps, but the unit coordinate passed is not wrapped: x and y reach x0 + 14 = 45, so `g_CellToPixel` is indexed up to 45. `DRAWBLOC` wraps the coordinate again through `gColTable`.

- *Called by:* `MagicBlast`, `GameLoop`
- *Calls:* `DRAWBLOC`
- *Reads:* `gMap`, `gPixelToCell`, `gScroll`, `g_CellToPixel`, `g_TilePtrByCell`

#### `REFRESHS`

`procedure REFRESHS` · JT[73] · [seg06.inc:167](../src/seg06.inc#L167)

Redraws every object, monster and player on the visible 15 x 15 cells, in the same order as `DRAWSCRE` (rows top to bottom, cells right to left). For each cell it reads `gCollision` at the cell's top-left unit (`g_CellToPixel[x and 31]`, `g_CellToPixel[y and 31]`):

| id | drawn |
|---|---|
| 1..31 | object `obj` at the cell's unit position, `gObjPic[obj]` / `gObjShd[obj]` |
| 32..224 | monster `gMonsters[obj]` at its own (mX, mY) with frame `gMonPic[mType][mDir, mFrame]` |
| 254 | player 1 at (x, y), `gHeroPic[1][pDir, pFrame]` |
| 255 | player 2 likewise |

Monsters and players occupy a 3 x 3 block of collision units at any unit position. Any three consecutive units include exactly one multiple of 3 on each axis, so each actor is hit exactly once by this top-left-of-cell sampling, while only 1/9 of the grid is read. Other ids (0, 225..253) are ignored.

- *Called by:* `GameLoop`
- *Calls:* `DRAWSPRI`
- *Reads:* `gCollision`, `gHeroPic`, `gHeroShd`, `gMonPic`, `gMonShd`, `gMonsters`, `gObjPic`, `gObjShd`, `gPixelToCell`, `gPlayers`, `gScroll`, `g_CellToPixel`

#### `Showpic`

`procedure Showpic(picID: integer; h: integer; v: integer)` · [seg06.inc:194](../src/seg06.inc#L194)

Loads PICT `picID` and draws it into the current port with its frame's top-left corner moved to (h, v) (`OffsetRect` by `h - left`, `v - top`), then releases the resource. The handle is not checked for nil.

- *Called by:* `INTROSCR`, `SPLASHSC`
- *Toolbox and runtime:* `DrawPicture`, `GetResource`, `OffsetRect`, `ReleaseResource`

#### `CopyDigit`

`INLINE procedure CopyDigit(dst: longint; src: longint)` · [seg06.inc:206](../src/seg06.inc#L206)

INLINE: plain copy of a 16 x 16 glyph (2 bytes x 16 lines, 32 bytes, contiguous) from `src` to `dst` in the offscreen (64-byte rows). It overwrites, with no mask. Pops its own arguments.

- *Called by:* `DRAW2DIG`, `DRAW4DIG`, `DRAW6DIG`

#### `DRAW2DIG`

`procedure DRAW2DIG(value: longint; dst: longint)` · [seg06.inc:232](../src/seg06.inc#L232)

Draws `value` as two digits: the ones digit at `dst + 2` and `value div 10` at `dst`. Each digit is the 32-byte glyph `digit * 32` past `g_TilePtrByCell[63]` (the digit glyph bank), copied with `CopyDigit`. `dst` is an absolute address (callers add `gOffscreen`). The tens digit is not reduced mod 10, so a value of 100 or more would pick a glyph past '9'.

- *Called by:* `DRAWCLOC`, `INTROSCR`, `SPLASHSC`
- *Calls:* `CopyDigit`
- *Reads:* `g_TilePtrByCell`

#### `DRAW4DIG`

`procedure DRAW4DIG(value: longint; offset: longint)` · [seg06.inc:240](../src/seg06.inc#L240)

Draws `value` as four digits with leading zeros at byte offset `offset` in the offscreen buffer (it adds `gOffscreen` itself). Starting with the ones digit at `offset + 6`, it peels off one decimal digit at a time with `mod 10` / `div 10` and steps left 2 bytes (16 pixels) per digit.

- *Called by:* `DRAWSCOR`, `INTROSCR`, `SPLASHSC`
- *Calls:* `CopyDigit`
- *Reads:* `gOffscreen`, `g_TilePtrByCell`

#### `DRAW6DIG`

`procedure DRAW6DIG(value: longint; offset: longint)` · [seg06.inc:254](../src/seg06.inc#L254)

Same as `DRAW4DIG` for six digits, at `offset + 10` down to `offset`.

- *Called by:* `DRAWSCOR`, `DRAWCODE`
- *Calls:* `CopyDigit`
- *Reads:* `gOffscreen`, `g_TilePtrByCell`

#### `DRAWSCOR`

`procedure DRAWSCOR` · JT[74] · [seg06.inc:273](../src/seg06.inc#L273)

Updates the status-panel numbers of every active player (`pState <> 0`): the 6-digit score `pScore` and the 4-digit `pHealth`. Player 1's score is at offset 8244 (line 128, bytes 52..63 = pixels 416..511) and health at 9848 (line 153, pixels 448..511). Player 2's are at 16244 and 17848 (lines 253 and 278, same columns).

- *Called by:* `PlayerDies`, `GameLoop`
- *Calls:* `DRAW6DIG`, `DRAW4DIG`
- *Reads:* `gPlayers`

#### `DRAWCLOC`

`procedure DRAWCLOC(seconds: integer)` · JT[75] · [seg06.inc:287](../src/seg06.inc#L287)

Draws the treasure-room countdown `seconds` as two digits at the top of the status panel: `gOffscreen + 51`, line 0, pixels 408..439.

- *Called by:* `GameLoop`
- *Calls:* `DRAW2DIG`
- *Reads:* `gOffscreen`

#### `OrGlyph`

`INLINE procedure OrGlyph(dst: longint; pattern: integer)` · [seg06.inc:294](../src/seg06.inc#L294)

INLINE: ORs the 16-bit `pattern` into each of the 16 lines of a 2-byte-wide cell at `dst` in the offscreen. The pattern's high byte goes to the left byte and its low byte to the right byte (the code rotates a copy by 8 bits to get the high byte). On the B&W screen set bits are black, so this blackens the pattern's pixels. Pops its own arguments.

- *Called by:* `ERASECLO`, `ERASEITE`

#### `ERASECLO`

`procedure ERASECLO` · JT[76] · [seg06.inc:320](../src/seg06.inc#L320)

Blanks the treasure-room clock: `OrGlyph` with pattern -1 ($FFFF) on both digit cells drawn by `DRAWCLOC` (`gOffscreen + 53` and `+ 51`), turning them solid black.

- *Called by:* `GameLoop`
- *Calls:* `OrGlyph`
- *Reads:* `gOffscreen`

#### `DRAWCODE`

`procedure DRAWCODE(x: integer; y: integer; code: integer)` · [seg06.inc:328](../src/seg06.inc#L328)

Dead code: there is no jump-table entry and nothing calls it. Draws `code` as six digits with `DRAW6DIG` at offscreen offset `y * 64 + x div 8 + 16`, i.e. line y, starting at pixel x + 128.

- *Calls:* `DRAW6DIG`

#### `INTROSCR`

`procedure INTROSCR(level: integer)` · JT[77] · [seg06.inc:337](../src/seg06.inc#L337)

The "Level n" screen shown before a level. It draws with QuickDraw into the current port (the window):
1. Fill the playfield (0,0)-(336,336) white. Select the font "London" at size 36 and draw "Level " plus the number at (80, 120).
2. At size 18: if `gHiddenPotion`, draw "Find the Hidden Potion" at (60, 180). In a two-player game (`gTwoPlayers`), draw "Shots Now Hurt Other Players" if `gShotsHurt` and "Shots Now Stun Other Players" if `gShotsStun`. Each goes at (20, 210) when the potion line is present, otherwise at (20, 180). If both flags were set the two lines would overprint each other.
3. Restore the system font at size 12. Fill the panel's bottom strip (336,320)-(512,342) black and draw PICT 9108 (the level label) at (384, 320).
4. `COPYFROM` brings this into the offscreen. The level number is drawn there at `gOffscreen + 20792` (line 324, pixel 448) with `DRAW2DIG`, or with `DRAW4DIG` for levels of 100 and up. Then `COPYTOSC`.

Bug (marked `sic`): the `DRAW4DIG` call already passes `gOffscreen + 20792`, and `DRAW4DIG` adds `gOffscreen` again, so for level >= 100 the digits are written to a wrong address.

- *Called by:* `GameLoop`
- *Calls:* `Showpic`, `COPYFROM`, `DRAW2DIG`, `DRAW4DIG`, `COPYTOSC`
- *Reads:* `gHiddenPotion`, `gOffscreen`, `gShotsHurt`, `gShotsStun`, `gTwoPlayers`
- *Toolbox and runtime:* `DrawString`, `FillRect`, `GetFNum`, `MoveTo`, `NumToString`, `SetRect`, `TextFont`, `TextSize`

#### `Tlintro`

`procedure Tlintro` · JT[78] · [seg06.inc:387](../src/seg06.inc#L387)

The treasure-room intro, laid out like `INTROSCR`: playfield filled white, "Treasure" at (80, 100) and "Level" at (120, 160) in London 36. The same three optional rule lines follow in size 18, one line lower: (60, 220) for the potion; (20, 250) or (20, 220) for the shots lines. Then the system font is restored and the bottom panel strip (336,320)-(512,342) is blacked out with no level picture or number. It ends with `COPYFROM` only: the frame reaches the offscreen but is not copied back to the screen here (it is already on screen, since it was drawn into the window).

- *Called by:* `GameLoop`
- *Calls:* `COPYFROM`
- *Reads:* `gHiddenPotion`, `gShotsHurt`, `gShotsStun`, `gTwoPlayers`
- *Toolbox and runtime:* `DrawString`, `FillRect`, `GetFNum`, `MoveTo`, `SetRect`, `TextFont`, `TextSize`

#### `Tlafter`

`procedure Tlafter` · JT[79] · [seg06.inc:433](../src/seg06.inc#L433)

The treasure-room result screen. It fills the playfield white and uses London 18. For each active player (`pState <> 0`): if he is no longer in play (`gP1InPlay`/`gP2InPlay` false, which happens when he has gone down the exit), it shows "Player One Bonus: n x100=total" (literally `n + 'x100=' + total`, with total = `gP1Treasure * 100`, integer arithmetic). Otherwise it shows "Player One - No Bonus". Player 1's line is at (20, 100) and player 2's ("Player Two ...") at (20, 160). Then the system font is restored and the top panel strip (336,0)-(512,20) is filled black, which erases the countdown clock. It ends with `COPYFROM`.

- *Called by:* `GameLoop`
- *Calls:* `COPYFROM`
- *Reads:* `gP1InPlay`, `gP1Treasure`, `gP2InPlay`, `gP2Treasure`, `gPlayers`
- *Toolbox and runtime:* `DrawString`, `FillRect`, `GetFNum`, `MoveTo`, `NumToString`, `SetRect`, `TextFont`, `TextSize`

#### `AndGlyph`

`INLINE procedure AndGlyph(dst: longint; src: longint)` · [seg06.inc:470](../src/seg06.inc#L470)

INLINE: ANDs a 16 x 16 glyph (2 bytes x 16 lines, 32 contiguous bytes) from `src` into the cell at `dst` in the offscreen. White (0) glyph bits clear pixels, and set bits leave the black panel background unchanged. Pops its own arguments.

- *Called by:* `DRAWITEM`

#### `DRAWITEM`

`procedure DRAWITEM(kind: SignedByte; n: integer; player: integer)` · JT[80] · [seg06.inc:512](../src/seg06.inc#L512)

Draws one inventory mark into a player's status panel in the offscreen with `AndGlyph`, using the item glyph bank at `g_TilePtrByCell[64]`. The base line is 100 for player 1 and 225 for player 2.

| kind | position | glyph (offset into bank) |
|---|---|---|
| 7 (key n) | line base+75, byte `42 + (n-1)*3 div 2` | +0 if n odd, +32 if n even |
| 10 (potion n) | line base+75, byte `62 - (n-1)*3 div 2` | +96 if n odd, +64 if n even |
| 11..16 (power-up kind-10) | `(base+10)*64 - (kind-10)*4 + 2` | `(kind-7)*32` (glyphs 4..9) |

Keys and potions are 12-pixel marks packed two per 3 bytes. Odd and even glyphs draw the left or right 12 pixels of the 16-pixel cell, so the keys run left to right from pixel 336 and the potions right to left from pixel 511, on line 175 (or 300). The power-up offset subtracts from the start of line base+10, which lands on line base+9 (109 or 234) at bytes 62, 58, 54, 50, 46, 42 for kinds 11..16: six slots 32 pixels apart, right to left. `n` is not range-checked.

- *Called by:* `SPLASHSC`, `PickupItem`
- *Calls:* `AndGlyph`
- *Reads:* `gOffscreen`, `g_TilePtrByCell`

#### `ERASEITE`

`procedure ERASEITE(kind: SignedByte; n: integer; player: integer)` · JT[81] · [seg06.inc:538](../src/seg06.inc#L538)

Removes a mark drawn by `DRAWITEM` from the same cell by ORing black back with `OrGlyph`. For keys, odd n uses pattern $FFF0 (left 12 pixels) and even n uses $0FFF (right 12 pixels). Potions are mirrored: odd $0FFF, even $FFF0. Power-ups use -1 (the whole 16 x 16 cell).

- *Called by:* `OpenDoorWithKey`, `UseMagicPotion`, `PickupItem.PoisonRemovePower`
- *Calls:* `OrGlyph`
- *Reads:* `gOffscreen`

#### `SPLASHSC`

`procedure SPLASHSC` · [seg06.inc:564](../src/seg06.inc#L564)

Redraws the whole status panel:
1. PICT 9104 (panel header) at (336, 20).
2. For each active player (`pState <> 0`): the class picture `9100 + pClass` at (352, 85) for player 1 or (352, 210) for player 2, then PICTs 9106 and 9107 at (336, 125)/(336, 150) or (336, 250)/(336, 275). These are drawn in the window. `COPYFROM` takes them into the offscreen, the inventory is drawn there with `DRAWITEM` (keys 1..`pKeys`, potions 1..`pPotions`, and kind `i + 10` for every set `pPowers[i]`, i = 1..6), and `COPYTOSC` shows the result.
3. Fill the bottom strip (336,320)-(512,342) black. Unless `gInTreasureRoom`, draw PICT 9108 at (384, 320), `COPYFROM`, the level number `gCurLevel` at `gOffscreen + 20792` with the same `DRAW2DIG`/`DRAW4DIG` split and the same double-`gOffscreen` bug for levels >= 100 as `INTROSCR`, then `COPYTOSC`.
4. A final `COPYFROM` so the offscreen matches the window.

- *Called by:* `ACTIVEEN`
- *Calls:* `Showpic`, `COPYFROM`, `DRAWITEM`, `COPYTOSC`, `DRAW2DIG`, `DRAW4DIG`
- *Reads:* `gCurLevel`, `gInTreasureRoom`, `gOffscreen`, `gPlayers`
- *Toolbox and runtime:* `FillRect`, `SetRect`

#### `ACTIVEEN`

`procedure ACTIVEEN` · JT[82] · [seg06.inc:614](../src/seg06.inc#L614)

Prepares for play: hides the cursor and sets the event mask to 138 ($8A: mouse-down, key-down and disk-inserted events). It then flushes all pending events and draws the status panel with `SPLASHSC`.

- *Called by:* `GameLoop`
- *Calls:* `SPLASHSC`
- *Toolbox and runtime:* `FlushEvents`, `HideCursor`, `SetEventMask`

#### `ACTIVEEX`

`procedure ACTIVEEX` · JT[83] · [seg06.inc:626](../src/seg06.inc#L626)

Leaves play: `ShowCursor`, event mask -1 (all events), system font, `DrawMenuBar`. It then calls `ShowCursor` repeatedly while the low-memory cursor level at $8D0 (CrsrState) is negative, undoing any extra `HideCursor` calls. The test reads a longint at $8D0 although CrsrState is a word. That still works, because the word is the high half of the longint and decides its sign.

- *Called by:* `GameLoop`
- *Toolbox and runtime:* `DrawMenuBar`, `SetEventMask`, `ShowCursor`, `TextFont`

#### `REQUESTS`

`procedure REQUESTS` · JT[87] · [seg06.inc:641](../src/seg06.inc#L641)

Puts the finished frame on screen; it just calls `COPYTOSC`.

- *Called by:* `GameLoop`
- *Calls:* `COPYTOSC`

### CODE 7: menus, dialogs and games (`seg07.inc`)

The event loop and menu commands, the help dialogs (Characters, Controls, Monsters, Treasure), the About box and title screen, new game, resurrect, and the saved-game file.

#### `RedrawWindowAndMenus`

`procedure RedrawWindowAndMenus` · [seg07.inc:14](../src/seg07.inc#L14)

Puts the game screen back after a help dialog closes: with the cursor hidden it copies the offscreen bitmap `gOffBits` back into the game window (`RestoreWindowImage`), redraws the menu bar and shows the cursor again. `MonstersDialog` and `ControlsDialog` call it when the player leaves the help chain with Done. `TreasureDialog` and `CharactersDialog` do not call it; there the window is redrawn by the update event that `DoUpdate` handles once the dialog is gone.

- *Called by:* `MonstersDialog`, `ControlsDialog`
- *Calls:* `RestoreWindowImage`
- *Toolbox and runtime:* `DrawMenuBar`, `HideCursor`, `ShowCursor`

#### `CloseDeskAccessories`

`procedure CloseDeskAccessories` · [seg07.inc:24](../src/seg07.inc#L24)

Closes every open desk accessory. It first sends the game window `gWindow` behind all other windows (`SendBehind(gWindow, nil)`), so any DA window is in front, then repeatedly takes `FrontWindow` and calls `CloseDeskAcc` with its `windowKind` (a DA's negative driver refNum) until the game window is frontmost. It assumes every other window is a DA: a non-DA window in front would never close, and the loop would not end. It is called on leaving menu mode and before Resurrect, New Game and Load Game.

- *Called by:* `Resurrect`, `InitNewGame`, `LoadGame`, `MenuEventLoop`
- *Reads:* `gWindow`
- *Toolbox and runtime:* `CloseDeskAcc`, `FrontWindow`, `SendBehind`, `WindowPeek`

#### `SetNthCtlValue`

`procedure SetNthCtlValue(c: ControlHandle; n: integer; value: integer)` · [seg07.inc:38](../src/seg07.inc#L38)

Walks `n - 1` steps along a window's control list from `c` (following `nextControl`) and sets that control's value to `value`. If the list is empty or ends before the n-th control it does nothing. The dialogs use it to set radio buttons on (1) and off (0).

- *Called by:* `ControlsDialog.ShowControlChoices`, `CharactersDialog.ShowCharacterChoices`
- *Toolbox and runtime:* `SetCtlValue`

#### `HiliteNthCtl`

`procedure HiliteNthCtl(c: ControlHandle; n: integer; hilite: integer)` · [seg07.inc:51](../src/seg07.inc#L51)

Same walk as `SetNthCtlValue`, but calls `HiliteControl(c, hilite)` on the n-th control: 1 shows a button pressed, 0 shows it normally, 255 dims it (inactive, so `FindControl` no longer reports it).

- *Called by:* `MonstersDialog`, `ControlsDialog`, `ControlsDialog.ShowControlChoices`, `CharactersDialog`, `CharactersDialog.ShowCharacterChoices`
- *Toolbox and runtime:* `HiliteControl`

#### `NumberControls`

`procedure NumberControls(c: ControlHandle)` · [seg07.inc:64](../src/seg07.inc#L64)

Stores 1, 2, 3, ... in the reference constants (`SetCRefCon`) of the controls in list order, so a click can be turned into a button number with `GetCRefCon`. The Control Manager puts each new control at the front of the list, so the numbers run backwards through the dialog's DITL: the last control item in the DITL is 1. All button numbers in the three help dialogs below follow this reversed order.

- *Called by:* `MonstersDialog`, `ControlsDialog`, `CharactersDialog`
- *Toolbox and runtime:* `SetCRefCon`

#### `ShowAboutBox`

`procedure ShowAboutBox` · [seg07.inc:78](../src/seg07.inc#L78)

Apple menu "About Gauntlet". Opens dialog 1001 (a 249x145 picture box), loads PICT 5003 (`pic1`) and PICT 5004 (`pic2`), starts the sound task and opens `Gauntlet.snds`. If the `GSND` resource "Apprentice" exists it is locked and put into sound slot 30 (length from `GetHandleSize`, priority 100); setting `gCurSound := 30` asks the sound task to play it, and the code busy-waits until `gCurSound` falls back to 0 (the task has taken the request).

It then draws `pic2` and, until the mouse button is pressed, makes the picture blink: when `TickCount` passes `nextTick`, it shows `pic1` for 20 ticks, then `pic2` again for a random 0–255 ticks (`Random and 255`). On the click, if a tune is still playing (`gCurPrio > 0`) it plays the silent buffer of slot 0 through slot 29 at priority 110 to cut the tune off, waits until the request is taken and until `gCurPrio` reaches 0. Finally it stops the sound task, releases the tune and both pictures, closes the sound file, sets the port back to `gWindow` and disposes of the dialog. The click itself is not consumed here; `DoMenuCommand` flushes the event queue afterwards.

- *Called by:* `DoMenuCommand`
- *Calls:* `StartSoundTask`, `StopSoundTask`
- *Assigns:* `gCurSound`, `gSoundBufs`, `gSoundLen`, `gSoundPrio`
- *Reads:* `gCurPrio`, `gWindow`
- *Toolbox and runtime:* `CloseResFile`, `DisposDialog`, `DrawPicture`, `GetHandleSize`, `GetNamedResource`, `GetNewDialog`, `GetResource`, `HLock`, `OpenResFile`, `ReleaseResource`, `SetPort`, `TickCount`

#### `PlayTitleScreen`

`procedure PlayTitleScreen` · JT[94] · [seg07.inc:137](../src/seg07.inc#L137)

The title sequence, shown at start-up by the main program and again by Apple menu "Title Screen". `DrawTitleScreen` puts the title image ('maps' "Title") into the offscreen buffer and draws PICT 12000 into the window. Then it starts the sound task, opens `Gauntlet.snds` and plays the `GSND` "Music" (or "Brief Music" if "Music" is missing) through slot 30 at priority 100, waiting until the sound task has taken it.

With the cursor hidden it "sparkles" the offscreen image onto the window: a 4x4 rectangle starts at (0,0) and is moved by (172, 104) pixels each step, wrapping by 512 horizontally when its left edge passes 511 and by 348 vertically when its bottom passes 347; each step copies that square from `gOffBits` to the window with `srcCopy`. This runs until the mouse button is pressed, even after the whole picture has appeared. Then, if the music is still playing (`gCurPrio > 0`), it plays slot 0's silent buffer through slot 29 at priority 110 to stop it and waits for silence, stops the sound task, releases the tune, closes the sound file, copies the full offscreen image to the window (`RestoreWindowImage`, so the title is complete), redraws the menu bar, saves the window back into the offscreen buffer (`SaveWindowImage`) and shows the cursor.

- *Called by:* `DoMenuCommand`, `(main program)`
- *Calls:* `DrawTitleScreen`, `StartSoundTask`, `StopSoundTask`, `RestoreWindowImage`, `SaveWindowImage`
- *Assigns:* `gCurSound`, `gSoundBufs`, `gSoundLen`, `gSoundPrio`
- *Reads:* `gCurPrio`, `gOffBits`, `gWindow`
- *Toolbox and runtime:* `CloseResFile`, `CopyBits`, `DrawMenuBar`, `GetHandleSize`, `GetNamedResource`, `HLock`, `HideCursor`, `OffsetRect`, `OpenResFile`, `ReleaseResource`, `SetRect`, `ShowCursor`

#### `LoadMenuSegments`

`procedure LoadMenuSegments` · JT[95] · [seg07.inc:184](../src/seg07.inc#L184)

Calls the empty `LoadStartupSeg` in CODE 2 just to make the Segment Loader bring CODE 2 back into memory. The main program calls it at start-up and before every `MenuEventLoop`.

- *Called by:* `(main program)`
- *Calls:* `LoadStartupSeg`

#### `TreasureDialog`

`procedure TreasureDialog` · [seg07.inc:191](../src/seg07.inc#L191)

Options menu "Treasure" and the last page of the help chain: shows dialog 1005 ("Treasures of Gauntlet", pictures and texts for the potions, food and other items) with `ModalDialog` until item 1, the Done button, is hit, then disposes of it. Unlike the other dialogs it does not set the port back to `gWindow` or call `RedrawWindowAndMenus`.

- *Called by:* `MonstersDialog`, `DoMenuCommand`
- *Toolbox and runtime:* `DisposDialog`, `GetNewDialog`, `ModalDialog`

#### `MonstersDialog`

`procedure MonstersDialog` · [seg07.inc:204](../src/seg07.inc#L204)

Options menu "Monsters" (dialog 1004, "The Monsters of Gauntlet"). It flushes events, opens the dialog, numbers its controls (only two: 1 = Done, 2 = Next, because of the reversed order, see `NumberControls`), draws it and briefly hilites and unhilites both buttons. It then runs its own event loop with `GetNextEvent` instead of `ModalDialog`:

- mouseDown on a button: shows it pressed until the button is released (`StillDown`), then clears `choice` to 0.
- mouseUp: `choice` becomes the reference number of the control under the release point, so a button counts as clicked only if the mouse is released over it.

The loop ends when `choice` is 1 or 2. After disposing of the dialog, Done (1) calls `RedrawWindowAndMenus`; Next (2) goes on to `TreasureDialog`. On mouseUp the code does not check that a control was hit and calls `GetCRefCon` on whatever `FindControl` returned, so a release outside both buttons reads a reference constant through a nil handle (normally harmless, since the value is unlikely to be 1 or 2).

- *Called by:* `ControlsDialog`, `DoMenuCommand`
- *Calls:* `NumberControls`, `HiliteNthCtl`, `RedrawWindowAndMenus`, `TreasureDialog`
- *Reads:* `gWindow`
- *Toolbox and runtime:* `DisposDialog`, `DrawDialog`, `FindControl`, `FlushEvents`, `GetCRefCon`, `GetNewDialog`, `GetNextEvent`, `GlobalToLocal`, `SetPort`, `WindowPeek`

#### `ControlsDialog`

`procedure ControlsDialog` · [seg07.inc:256](../src/seg07.inc#L256)

Options menu "Controls" (dialog 1002, PICT 11000 with four boxes, each with a "One" and a "Two" radio button). Ten controls, numbered backwards from the DITL:

| Control | Meaning |
|---|---|
| 8, 7, 6, 5 | player 1 ("One") picks scheme 0, 1, 2, 3 |
| 4, 3, 2, 1 | player 2 ("Two") picks scheme 0, 1, 2, 3 |
| 9 | Next |
| 10 | Done |

The schemes are 0 = mouse (box at top left), 1 = numeric keypad (top right), 2 = left-hand keys Q W E / A D / Z X C (bottom left), 3 = right-hand keys U I O / J L / M , . (bottom right); 4 means "no player". `ReadControls` in CODE 11 confirms this mapping.

Before showing the choices it fixes up player 2: in a two-player game with `gP2Controls = 4` it gives player 2 the scheme `(gP1Controls + 1) mod 4`; in a one-player game it sets `gP2Controls := 4`. The event loop works like `MonstersDialog`'s. A mouseDown on a player 1 button sets `gP1Controls`, unless player 2 already uses that scheme, in which case it beeps (`SysBeep(1)`); player 2's buttons work the same way against `gP1Controls`. A mouseDown on Next or Done shows the button pressed until release and clears `choice`. After every mouseDown on a control it redraws the choices. The loop ends on a mouseUp over 9 or 10. Done calls `RedrawWindowAndMenus`; Next goes on to `MonstersDialog`. As in `MonstersDialog`, the mouseUp branch does not check for a nil control.

- *Called by:* `CharactersDialog`, `DoMenuCommand`
- *Calls:* `NumberControls`, `ControlsDialog.ShowControlChoices`, `HiliteNthCtl`, `RedrawWindowAndMenus`, `MonstersDialog`
- *Assigns:* `gP1Controls`, `gP2Controls`
- *Reads:* `gTwoPlayers`, `gWindow`
- *Toolbox and runtime:* `DisposDialog`, `DrawDialog`, `FindControl`, `FlushEvents`, `GetCRefCon`, `GetNewDialog`, `GetNextEvent`, `GlobalToLocal`, `SetPort`, `SysBeep`, `WindowPeek`

#### `ControlsDialog.ShowControlChoices`

`procedure ShowControlChoices` · [seg07.inc:265](../src/seg07.inc#L265)

Clears the values of all ten controls, then marks the current schemes. In a two-player game it enables player 2's buttons (1–4, hilite 0) and turns on button `4 - gP2Controls` and button `8 - gP1Controls`. In a one-player game it dims player 2's buttons (hilite 255, so they cannot be clicked) and turns on only `8 - gP1Controls`.

- *Called by:* `ControlsDialog`
- *Calls:* `SetNthCtlValue`, `HiliteNthCtl`
- *Reads:* `gP1Controls`, `gP2Controls`, `gTwoPlayers`

#### `DisableInGameItems`

`procedure DisableInGameItems` · [seg07.inc:338](../src/seg07.inc#L338)

Dead code (no caller, no jump-table entry): meant to disable File menu items 1, 2 and 6 (Resume, Resurrect, Save Game), but it passes the number 2 as the `MenuHandle` instead of `GetMHandle(2)`, so it would not have worked. The live code does the same three `DisableItem` calls correctly in `CharactersDialog` and CODE 8.

- *Toolbox and runtime:* `DisableItem`

#### `CharactersDialog`

`procedure CharactersDialog` · [seg07.inc:349](../src/seg07.inc#L349)

Options menu "Characters" (dialog 1003, PICT 5005 with the four heroes; the columns from left to right are Merlin, Thor, Thyra and Questor). Twelve controls, numbered backwards from the DITL:

| Control | Meaning |
|---|---|
| 1 | One Player Game |
| 2 | Two Player Game |
| 3, 4, 5, 6 | player 1 ("One") takes class 0 Elf (Questor), 1 Valkyrie (Thyra), 2 Warrior (Thor), 3 Wizard (Merlin) |
| 7, 8, 9, 10 | player 2 ("Two") takes class 0, 1, 2, 3 |
| 11 | Next |
| 12 | Done |

The event loop works like the other help dialogs (mouseUp over a button ends it). On mouseDown:

- 11/12: shows the button pressed until release, then clears `choice`.
- 1 (one player), only if `gTwoPlayers` is set: clears `gTwoPlayers`, sets player 2's class to 4 (none) and `pState` to 0, and sets `changed`.
- 2 (two players), only if `gTwoPlayers` is clear: if a game is paused (`gState = stPaused`) it enables File > Resurrect (item 2), so the new player 2 can join through `Resurrect`; then sets `gTwoPlayers := 1` and gives player 2 the class `(player 1's class + 1) mod 4`. This does not set `changed`. (The repeated `not gTwoPlayers` test in the inner `if` is redundant.)
- 3–6 / 7–10: set player 1's / player 2's `pClass`, or beep if the other player already has that class. The test uses player 2's class even in a one-player game; it is 4 then unless set otherwise.

After each mouseDown, `changed` is set if the button was 3–6 and player 1 is alive (`pState <> 0`), or 7–10 and player 2 is alive. This happens even when the click only beeped or picked the class the player already had. Then the choices are redrawn. After the dialog closes, any button other than Done (12), that is Next, goes on to `ControlsDialog`. Then, if `changed`, it disables File > Resume, Resurrect and Save Game (items 1, 2, 6), so a game in progress can no longer be resumed and a new game has to be started. The mouseDown branch, too, calls `GetCRefCon` without checking that a control was hit.

- *Called by:* `DoMenuCommand`
- *Calls:* `NumberControls`, `CharactersDialog.ShowCharacterChoices`, `HiliteNthCtl`, `ControlsDialog`
- *Assigns:* `gPlayers`, `gTwoPlayers`
- *Reads:* `gState`, `gWindow`
- *Toolbox and runtime:* `DisableItem`, `DisposDialog`, `DrawDialog`, `EnableItem`, `FindControl`, `FlushEvents`, `GetCRefCon`, `GetMHandle`, `GetNewDialog`, `GetNextEvent`, `GlobalToLocal`, `SetPort`, `SysBeep`, `WindowPeek`

#### `CharactersDialog.ShowCharacterChoices`

`procedure ShowCharacterChoices` · [seg07.inc:361](../src/seg07.inc#L361)

Clears the values of all twelve controls, then shows the current settings. In a two-player game it turns on "Two Player Game" (2), enables player 2's class buttons 7–10 and turns on buttons `gPlayers[1].pClass + 3` and `gPlayers[2].pClass + 7`. In a one-player game it turns on "One Player Game" (1), dims buttons 7–10 (hilite 255) and turns on only player 1's class button.

- *Called by:* `CharactersDialog`
- *Calls:* `SetNthCtlValue`, `HiliteNthCtl`
- *Reads:* `gPlayers`, `gTwoPlayers`

#### `SwapLevelOrder`

`procedure SwapLevelOrder(a: integer; b: integer)` · [seg07.inc:452](../src/seg07.inc#L452)

Swaps entries `a` and `b` of the level-order table `gLevelOrder`. Used by `InitNewGame` to shuffle it.

- *Called by:* `InitNewGame`
- *Assigns:* `gLevelOrder`

#### `InitPlayerClass`

`procedure InitPlayerClass(player: integer)` · [seg07.inc:463](../src/seg07.inc#L463)

Gives `player` (1 or 2) the starting state of its class `gPlayers[player].pClass`. First the per-player globals: the invisibility timer (`g_P1InvisTimer`/`g_P2InvisTimer`) and stun timer are cleared, the greeting flag `gP1Greet`/`gP2Greet` is set to 1 (the game loop then speaks the class name when play starts in state 0 or 6), and `gShowPointer` is set to 1 if the player uses the mouse (scheme 0). For player 2 only, a control scheme of 4 (none) is replaced by `(gP1Controls + 1) mod 4`. Then `LoadPlayerClass` loads that class's hero graphics and sounds.

Finally it overwrites the whole 38-byte `PlayerRec` with `StuffHex`. Every class gets `pFrame` 1, `pDir` 0, `pState` 1, no power-ups, `pCapacity` 10, no keys or potions, position (0, 0), `pHealth` 2000 and `pScore` 0. The class-specific words are:

| Class | pShield | pMagic | pShotSpeed | pShotPower | pMelee |
|---|---|---|---|---|---|
| 0 Elf | 1 | 3 | 4 | 1 | 1 |
| 1 Valkyrie | 3 | 2 | 3 | 1 | 1 |
| 2 Warrior | 2 | 1 | 3 | 2 | 1 |
| 3 Wizard | 0 | 4 | 3 | 1 | 1 |

(The column names are the `PlayerRec` field names in `Gauntlet.pas`.) A class of 4 matches no `case` branch, so the record would be left as it was. The many string temporaries of the `StuffHex` calls account for the 256-byte frame.

- *Called by:* `Resurrect`, `InitNewGame`
- *Calls:* `LoadPlayerClass`
- *Assigns:* `gP1Greet`, `gP1StunTimer`, `gP2Controls`, `gP2Greet`, `gP2StunTimer`, `gPlayers`, `gShowPointer`, `g_P1InvisTimer`, `g_P2InvisTimer`
- *Reads:* `gP1Controls`
- *Toolbox and runtime:* `StuffHex`

#### `PlaceCollisionWrapped`

`procedure PlaceCollisionWrapped(x: integer; y: integer; v: integer)` · [seg07.inc:508](../src/seg07.inc#L508)

Writes the value `v` into the 3x3 block of collision units whose top-left corner is (x, y) in the 96x96 grid `gCollision`, using `gColTable` for x+1, x+2, y+1, y+2 so the block wraps round the edges. Units are a third of a 24x24 cell, so the block is one cell-sized object. Monsters write their slot number (32–224), players 254/255, 0 clears.

- *Called by:* `RemoveMonster`, `SnapPlayerToCell`, `PlaceBesidePartner`
- *Assigns:* `gCollision`
- *Reads:* `gColTable`

#### `CollisionSpotFree`

`function CollisionSpotFree(x: integer; y: integer): boolean` · [seg07.inc:524](../src/seg07.inc#L524)

Returns true if none of the four corner units of the 3x3 block at (x, y), that is (x, y), (x+2, y), (x, y+2) and (x+2, y+2), holds one of the blocking codes 250–253 (walls and doors, as placed by the level loader). Monsters, items, players and floor do not count. Unlike the other grid routines it does not wrap x+2 and y+2 through `gColTable`, so for x or y of 94 or 95 it reads past the edge of the grid (into the next column of the packed array, or beyond).

- *Called by:* `PlaceBesidePartner`
- *Reads:* `gCollision`

#### `RemoveMonster`

`procedure RemoveMonster(m: integer)` · [seg07.inc:536](../src/seg07.inc#L536)

Removes monster `m`: clears the 3x3 collision block at its position (`mX`, `mY`) to 0 and sets its `mType` to 0 (free slot). Its sprite is not erased here.

- *Called by:* `SnapPlayerToCell`, `PlaceBesidePartner`
- *Calls:* `PlaceCollisionWrapped`
- *Assigns:* `gMonsters`

#### `SnapPlayerToCell`

`procedure SnapPlayerToCell(player: integer)` · [seg07.inc:546](../src/seg07.inc#L546)

Aligns a player to the cell grid and claims the cell. It clears the player's 3x3 collision block at its current position, rounds x and y down to the cell's first unit (`g_CellToPixel[gPixelToCell[...]]`) and stores the result in `pPos`. Every monster (code 32–224) found at one of the four corners of the new block is removed with `RemoveMonster`, and the block is marked with the player's code `player + 253` (254 or 255). Items under the block are overwritten in the collision grid. `Resurrect` uses it on the surviving partner before placing the returning player beside it.

- *Called by:* `Resurrect`
- *Calls:* `PlaceCollisionWrapped`, `RemoveMonster`
- *Assigns:* `gPlayers`
- *Reads:* `gColTable`, `gCollision`, `gPixelToCell`, `g_CellToPixel`
- *Toolbox and runtime:* `SetPt`

#### `PlaceBesidePartner`

`procedure PlaceBesidePartner(player: integer)` · [seg07.inc:563](../src/seg07.inc#L563)

Places a returning player on a cell next to the other player (`3 - player`). Starting from direction 3 it steps round the direction-rotation table `gNextDir` and tests the cell one cell away in that direction (the direction vector from `g_DirVectors` times 3 units, wrapped by `gColTable`) with `CollisionSpotFree`. It stops at the first free cell. If it comes back round to direction 3 it stops there without testing that cell, so direction 3 is both the last choice and the fallback when everything is blocked. The player's `pPos` is set to that spot, monsters at its four corners are removed, and the 3x3 block is marked with `player + 253`, as in `SnapPlayerToCell`. The position is not snapped to the cell grid itself; it inherits the partner's alignment, which `SnapPlayerToCell` has just set.

- *Called by:* `Resurrect`
- *Calls:* `CollisionSpotFree`, `RemoveMonster`, `PlaceCollisionWrapped`
- *Assigns:* `gPlayers`
- *Reads:* `gColTable`, `gCollision`, `gNextDir`, `g_DirVectors`
- *Toolbox and runtime:* `SetPt`

#### `Resurrect`

`procedure Resurrect` · [seg07.inc:587](../src/seg07.inc#L587)

File menu "Resurrect" (Cmd-Z): brings back the missing player in a two-player game. After closing the desk accessories it sets `gState := stResurrect` (leave menu mode and continue the level in "resurrect" mode) and disables the menu item again. If player 1 is dead (`pState = 0`) it rebuilds player 1, otherwise player 2:

1. If `gP1Controls` is 4 (none) it becomes `(gP2Controls + 1) mod 4`. The player-2 branch makes the same test on `gP1Controls` instead of `gP2Controls` (copy-and-paste slip). It does no harm, because `InitPlayerClass(2)` fixes a player 2 scheme of 4 itself.
2. `InitPlayerClass` gives the player fresh starting stats for its (unchanged) class: 2000 health, score 0, no keys, potions or power-ups.
3. Its in-play flag (`gP1InPlay`/`gP2InPlay`) is set, `pState` and `pFrame` become 1, and it faces the same way as its partner.
4. The partner is snapped to the cell grid (`SnapPlayerToCell`) and the player is put beside it (`PlaceBesidePartner`).

Then `gTwoPlayers := 1`, and `gShowPointer` is recomputed: on if a living player uses the mouse.

- *Called by:* `DoMenuCommand`
- *Calls:* `CloseDeskAccessories`, `InitPlayerClass`, `SnapPlayerToCell`, `PlaceBesidePartner`
- *Assigns:* `gP1Controls`, `gP1InPlay`, `gP2InPlay`, `gPlayers`, `gShowPointer`, `gState`, `gTwoPlayers`
- *Reads:* `gP2Controls`
- *Toolbox and runtime:* `DisableItem`, `GetMHandle`

#### `InitNewGame`

`procedure InitNewGame` · [seg07.inc:622](../src/seg07.inc#L622)

File menu "New Game" (Cmd-N). Closes desk accessories, sets `gState := stNewGame` (start a new game; this ends `MenuEventLoop`), clears both in-play flags and enables File > Resume and Save Game (items 1 and 6). Player 1 always gets `InitPlayerClass`. In a two-player game player 2 does too, and Resurrect is disabled. In a one-player game player 2 is only blanked: `pState`, `pScore` and `pHealth` 0, `g_P2InvisTimer := -1`, `gP2Greet := 0`. `gShowPointer` is recomputed (on if a living player uses the mouse). Finally the level order is set to 1..117 and shuffled with 1024 swaps of two random entries from 8..117 (`abs(Random) mod 110 + 8`), so levels 1–7 always come first in order. Entries 118–120 of `gLevelOrder` are left alone. Level number, treasure-room schedule and the rest of the game state are set up later by the game loop in state 0.

- *Called by:* `DoMenuCommand`
- *Calls:* `CloseDeskAccessories`, `InitPlayerClass`, `SwapLevelOrder`
- *Assigns:* `gLevelOrder`, `gP1InPlay`, `gP2Greet`, `gP2InPlay`, `gPlayers`, `gShowPointer`, `gState`, `g_P2InvisTimer`
- *Reads:* `gP1Controls`, `gP2Controls`, `gTwoPlayers`
- *Toolbox and runtime:* `DisableItem`, `EnableItem`, `GetMHandle`

#### `LoadGame`

`procedure LoadGame` · [seg07.inc:653](../src/seg07.inc#L653)

File menu "Load Game" (Cmd-L). After closing desk accessories it shows the standard Get File dialog at (50, 50), listing only files of type `GNSG`. The prompt string 'Message' is passed, but the standard Get File dialog does not show it. On Cancel it returns. Otherwise it remembers the file name in `gSaveName` (the default name for the next Save), opens the file with `FSOpen` on the reply's volume, sets the mark to 0 and reads the 29 blocks back to back with `ReadSaveBlock`, straight into the globals. The layout (big-endian, no header, version or checksum; 13,923 bytes) is the same as `SaveGame` writes:

| Offset | Bytes | Global | Contents |
|---|---|---|---|
| 0 | 1024 | `gMap` | 32x32 cell map of the level (one byte per cell) |
| 1024 | 9216 | `gCollision` | 96x96 collision grid (one byte per unit) |
| 10240 | 3136 | `gMonsters` | 224 monster records of 14 bytes |
| 13376 | 76 | `gPlayers` | 2 player records of 38 bytes |
| 13452 | 192 | `gShots` | 16 shot records of 12 bytes |
| 13644 | 240 | `gLevelOrder` | 120 integers, the shuffled level order |
| 13884 | 4 | `gScroll` | scroll position (Point: v, h) |
| 13888 | 1 | `gTopWall` | |
| 13889 | 1 | `gLeftWall` | |
| 13890 | 4 | `gFrameCount` | frame counter |
| 13894 | 1 | `gInTreasureRoom` | |
| 13895 | 2 | `gNextTreasureLevel` | |
| 13897 | 2 | `gP1Treasure` | treasures picked up in the treasure room, player 1 |
| 13899 | 2 | `gP2Treasure` | the same for player 2 |
| 13901 | 1 | `gShotsHurt` | |
| 13902 | 1 | `gShotsStun` | |
| 13903 | 1 | `gP1InPlay` | |
| 13904 | 1 | `gP2InPlay` | |
| 13905 | 1 | `gP1Controls` | control scheme 0–3, 4 = none |
| 13906 | 1 | `gP2Controls` | |
| 13907 | 2 | `gCurLevel` | |
| 13909 | 2 | `gNextLevel` | |
| 13911 | 2 | `gP1StunTimer` | |
| 13913 | 2 | `gP2StunTimer` | |
| 13915 | 2 | `g_P1InvisTimer` | |
| 13917 | 2 | `g_P2InvisTimer` | |
| 13919 | 2 | `gIdleTimer` | |
| 13921 | 1 | `gDoorsOpened` | |
| 13922 | 1 | `gHiddenPotion` | |

Not in the file: `gTwoPlayers` (the current menu setting is kept, whatever the saved game had), `gTreasureClock` (the treasure-room countdown), the greeting flags and `gShowPointer`. When a read fails, `ReadSaveBlock` closes the file and `LoadGame` simply returns. The blocks already read stay in memory; nothing is restored.

After closing the file it reloads the hero graphics and sounds of both players' classes with `LoadPlayerClass`. In a one-player save player 2's class is normally 4, for which `LoadPlayerClass` has no `case` branch and works on an uninitialized handle; whether this goes wrong depends on what is left on the stack. It then clears both greeting flags (no class-name speech), sets `gState := stResume` (resume play), enables File > Resume and Save Game, and enables Resurrect if `gTwoPlayers` is set and one of the players is dead. It picks the floor and wall graphics for the current level. The level record is `gCurLevel` for levels below 8, otherwise `gLevelOrder[(gCurLevel - 8) mod 110 + 8]`. The floor set is `(record - 1) mod 8` and the wall set is `((record - 1) div 4) mod 6`. Last it recomputes `gShowPointer`.

All error checks are written `if not err in [0]`, which compiles to `(not err) in [0]` and so only catches `err = -1`. Real File Manager errors (for example eofErr -39 on a short file, or fnfErr) are not caught, and loading carries on.

- *Called by:* `DoMenuCommand`
- *Calls:* `CloseDeskAccessories`, `LoadGame.ReadSaveBlock`, `LoadPlayerClass`, `SelectFloorSet`, `SelectWallSet`
- *Assigns:* `gCollision`, `gDoorsOpened`, `gCurLevel`, `gFrameCount`, `gHiddenPotion`, `gIdleTimer`, `gInTreasureRoom`, `gLeftWall`, `gLevelOrder`, `gMap`, `gMonsters`, `gNextLevel`, `gNextTreasureLevel`, `gP1Controls`, `gP1Greet`, `gP1InPlay`, `gP1StunTimer`, `gP1Treasure`, `gP2Controls`, `gP2Greet`, `gP2InPlay`, `gP2StunTimer`, `gP2Treasure`, `gPlayers`, `gSaveName`, `gScroll`, `gShots`, `gShotsHurt`, `gShotsStun`, `gShowPointer`, `gState`, `gTopWall`, `g_P1InvisTimer`, `g_P2InvisTimer`
- *Reads:* `gTwoPlayers`
- *Toolbox and runtime:* `EnableItem`, `FSClose`, `FSOpen`, `GetMHandle`, `SFGetFile`, `SetFPos`, `SysBeep`

#### `LoadGame.ReadSaveBlock`

`function ReadSaveBlock(size: longint; buf: Ptr): boolean` · [seg07.inc:668](../src/seg07.inc#L668)

Reads `size` bytes from the open save file (the parent's `refNum`) into `buf` with `FSRead`, storing the result in the parent's `err`. On an error it beeps, closes the file and returns false, otherwise true. Because of the `not err in [0]` precedence slip it only detects `err = -1`.

- *Called by:* `LoadGame`
- *Toolbox and runtime:* `FSClose`, `FSRead`, `SysBeep`

#### `DiskFullDialog`

`procedure DiskFullDialog` · [seg07.inc:744](../src/seg07.inc#L744)

Shows dialog 5000 ("There is insufficient space to save this game. Try again with a different disk.") until the mouse button is pressed, then sets the port back to `gWindow` and disposes of it. The click is not removed from the event queue here.

- *Called by:* `SaveGame`
- *Reads:* `gWindow`
- *Toolbox and runtime:* `DisposDialog`, `DrawDialog`, `GetNewDialog`, `SetPort`

#### `SaveGame`

`procedure SaveGame` · [seg07.inc:758](../src/seg07.inc#L758)

File menu "Save Game" (Cmd-S). Shows the standard Put File dialog at (50, 50) with the prompt "Save Game As:" and `gSaveName` as the default name, and returns on Cancel. Otherwise:

1. Stores the chosen name in `gSaveName` and makes the chosen volume the default volume (`SetVol`).
2. Gets the free space of the default volume with `GetVInfo(0, ...)`. `refNum` is used as scratch for the returned volume number. If fewer than 14,000 bytes are free (the file needs 13,923), it beeps, shows `DiskFullDialog`, sets the default volume back to the start-up volume `gVRefNum` and returns.
3. Deletes any old file of that name (`FSDelete`; the intent of the `[0, -43]` check is to accept "no error" and fnfErr), then creates a new one with creator `IRON` and type `GNSG`, opens it and sets the mark to 0. If `SetFPos` fails it closes the file.
4. Writes the 29 blocks with `WriteSaveBlock`, in the order and sizes listed under `LoadGame`.
5. Closes the file and sets the default volume back to `gVRefNum`. The error check after this applies to `SetVol`, not to `FSClose`, whose result is ignored.

On every error exit after step 2 the default volume is left on the save disk. As in `LoadGame`, every `if not err in [...]` test checks `not err`, so in practice only `err = -1` is caught.

- *Called by:* `DoMenuCommand`
- *Calls:* `DiskFullDialog`, `SaveGame.WriteSaveBlock`
- *Assigns:* `gSaveName`
- *Reads:* `gCollision`, `gDoorsOpened`, `gCurLevel`, `gFrameCount`, `gHiddenPotion`, `gIdleTimer`, `gInTreasureRoom`, `gLeftWall`, `gLevelOrder`, `gMap`, `gMonsters`, `gNextLevel`, `gNextTreasureLevel`, `gP1Controls`, `gP1InPlay`, `gP1StunTimer`, `gP1Treasure`, `gP2Controls`, `gP2InPlay`, `gP2StunTimer`, `gP2Treasure`, `gPlayers`, `gScroll`, `gShots`, `gShotsHurt`, `gShotsStun`, `gTopWall`, `gVRefNum`, `g_P1InvisTimer`, `g_P2InvisTimer`
- *Toolbox and runtime:* `Create`, `FSClose`, `FSDelete`, `FSOpen`, `GetVInfo`, `SFPutFile`, `SetFPos`, `SetVol`, `SysBeep`

#### `SaveGame.WriteSaveBlock`

`function WriteSaveBlock(size: longint; buf: Ptr): boolean` · [seg07.inc:770](../src/seg07.inc#L770)

Writes `size` bytes from `buf` to the open save file with `FSWrite` (parent's `refNum` and `err`). On an error it beeps, closes the file and returns false, otherwise true. It has the same precedence slip as `ReadSaveBlock`, so it only detects `err = -1` (a disk-full error, dskFulErr -34, would go unnoticed).

- *Called by:* `SaveGame`
- *Toolbox and runtime:* `FSClose`, `FSWrite`, `SysBeep`

#### `DoMenuCommand`

`procedure DoMenuCommand(choice: longint)` · [seg07.inc:845](../src/seg07.inc#L845)

Carries out a menu choice. `choice` is a `MenuSelect`/`MenuKey` result: menu ID in the high word, item in the low word, 0 for none. For a non-zero choice it dispatches as below and then unhilites the menu title (`HiliteMenu(0)`). In every case it ends with `FlushEvents(everyEvent, 0)`, which also throws away the mouse click that ended a title or about screen.

| Menu (ID) | Item | Text (key) | Action |
|---|---|---|---|
| Apple (1) | 1 | About Gauntlet | `ShowAboutBox` |
| Apple (1) | 2 | Title Screen | `PlayTitleScreen` |
| Apple (1) | other | desk accessories (item 3 is a disabled separator) | `GetItem` the name, `OpenDeskAcc` |
| File (2) | 1 | Resume (R) | `gState := stResume`: continue the paused or loaded game |
| File (2) | 2 | Resurrect (Z) | `Resurrect` (sets `gState := stResurrect`) |
| File (2) | 4 | New Game (N) | `InitNewGame` (sets `gState := stNewGame`) |
| File (2) | 5 | Load Game (L) | `LoadGame` (sets `gState := stResume` on success) |
| File (2) | 6 | Save Game (S) | `SaveGame` |
| File (2) | 8 | Quit (Q) | `gState := stQuit`: the main program ends |
| Options (3) | 1 | Characters | `CharactersDialog` (Next leads to Controls) |
| Options (3) | 2 | Controls | `ControlsDialog` (Next leads to Monsters) |
| Options (3) | 3 | Monsters | `MonstersDialog` (Next leads to Treasure) |
| Options (3) | 4 | Treasure | `TreasureDialog` |

File items 3 and 7 are separators. Which File items can be chosen depends on the enable flags: at start only New Game, Load Game and Quit are enabled (MENU 1001 enable mask $FFFFFF31). Any state other than 1 or 2 ends `MenuEventLoop`, so the main program goes back into the game loop (0, 5, 6) or quits (7).

- *Called by:* `DoKeyDown`, `DoMouseDown`
- *Calls:* `ShowAboutBox`, `PlayTitleScreen`, `Resurrect`, `InitNewGame`, `LoadGame`, `SaveGame`, `CharactersDialog`, `ControlsDialog`, `MonstersDialog`, `TreasureDialog`
- *Assigns:* `gState`
- *Toolbox and runtime:* `FlushEvents`, `GetItem`, `GetMHandle`, `HiWord`, `HiliteMenu`, `LoWord`, `OpenDeskAcc`

#### `DoKeyDown`

`procedure DoKeyDown(ev: EventRecord)` · [seg07.inc:885](../src/seg07.inc#L885)

Key-down in menu mode: if the Command key is held, passes the character to `MenuKey` and the result to `DoMenuCommand`. Other keys are ignored.

- *Called by:* `MenuEventLoop`
- *Calls:* `DoMenuCommand`
- *Toolbox and runtime:* `MenuKey`

#### `DoMouseDown`

`procedure DoMouseDown(ev: EventRecord)` · [seg07.inc:896](../src/seg07.inc#L896)

Mouse-down in menu mode: `FindWindow` decides what was hit. In the menu bar it runs `MenuSelect` and passes the result to `DoMenuCommand`. In a desk accessory window it calls `SystemClick`. In a drag region it calls `DragWindow`, with the current port's `portRect` as the limit rectangle rather than the screen bounds (an oddity: the limit is in the local coordinates of whatever port is current). Clicks anywhere else are ignored.

- *Called by:* `MenuEventLoop`
- *Calls:* `DoMenuCommand`
- *Toolbox and runtime:* `DragWindow`, `FindWindow`, `MenuSelect`, `SystemClick`

#### `DoUpdate`

`procedure DoUpdate(ev: EventRecord)` · [seg07.inc:913](../src/seg07.inc#L913)

Update event: only for the game window. Within `BeginUpdate`/`EndUpdate` it copies the whole offscreen bitmap `gOffBits` into the window, clipped to the window's `visRgn` (the same copy as `RestoreWindowImage`), restores the previous port and sets the arrow cursor. Updates for other windows are ignored.

- *Called by:* `MenuEventLoop`
- *Reads:* `gOffBits`, `gWindow`
- *Toolbox and runtime:* `BeginUpdate`, `CopyBits`, `EndUpdate`, `GetPort`, `SetCursor`, `SetPort`

#### `DoActivate`

`procedure DoActivate(ev: EventRecord)` · [seg07.inc:932](../src/seg07.inc#L932)

Activate event: if the event activates a window (bit 0 of `modifiers`), makes that window the current port; on deactivation it sets the port back to `gWindow`. Nothing is drawn.

- *Called by:* `MenuEventLoop`
- *Reads:* `gWindow`
- *Toolbox and runtime:* `SetPort`

#### `MenuEventLoop`

`procedure MenuEventLoop` · JT[93] · [seg07.inc:943](../src/seg07.inc#L943)

The menu-mode event loop, run by the main program while `gState` is 1 (no game: at start-up or after both players died) or 2 (game paused with Esc or `). Each pass calls `SystemTask` and, if `GetNextEvent` returns an event, dispatches mouseDown to `DoMouseDown`, keyDown to `DoKeyDown`, activateEvt to `DoActivate` and updateEvt to `DoUpdate`. Other events are dropped. The loop ends when a menu command sets another state (0 new game, 5 resume or load, 6 resurrect, 7 quit). On exit it closes all desk accessories, brings the game window to the front, makes it the port, resets its `visRgn` to the whole `portRect` (so game drawing is not clipped by where DA windows or menus used to be) and fills the window with black.

- *Called by:* `(main program)`
- *Calls:* `DoMouseDown`, `DoKeyDown`, `DoActivate`, `DoUpdate`, `CloseDeskAccessories`
- *Reads:* `gState`, `gWindow`
- *Toolbox and runtime:* `FillRect`, `GetNextEvent`, `RectRgn`, `SelectWindow`, `SetPort`, `SystemTask`

### CODE 8: objects, actors and sound requests (`seg08.inc`)

The collision grid and moving actors on it, damage and death of players, launching shots, monster spawning and death, and the requests to the sound task.

#### `LoadObjectSeg`

`procedure LoadObjectSeg` · [seg08.inc:28](../src/seg08.inc#L28)

Empty procedure. `PreloadSegments` calls it only so that the Segment Loader brings CODE 8 into memory.

- *Called by:* `PreloadSegments`

#### `IsArea2x2Free`

`function IsArea2x2Free(x: integer; y: integer): boolean` · JT[127] · [seg08.inc:34](../src/seg08.inc#L34)

Returns true when the 3×3-unit collision block whose top-left unit is (x, y) is free. It tests only the four corner units (x, y), (x+2, y), (x, y+2) and (x+2, y+2) of `gCollision`, and any non-zero value counts as occupied. That is enough to find any other 3×3 block overlapping this one: such a block lies at most two units away on each axis, so it always covers at least one corner. The corners are indexed without `gColTable`, so the test does not wrap. Most callers pass cell-aligned units (`g_CellToPixel[...]`, at most 93), where this never matters: they put player 2 next to the start cell and place a monster from a generator. `UpdateMonsters` also tests a vanished sorcerer's own position before it reappears; that position is not cell-aligned and can be up to 95, so x+2 or y+2 can read past the grid edge.

**The collision grid.** `gCollision` is a 96×96 grid of bytes, three units per map cell on each axis, and it wraps modulo 96 through `gColTable`. Every actor or object takes up a 3×3 block of units, and every unit holds the same id. The values these two segments write and test are:

| Value | Meaning | Written by |
|---|---|---|
| 0 | empty | clearing |
| 1 | treasure (`GameLoop` cycles 1–3 every frame as animation) | object code 19 |
| 4, 8 | food, cider | object codes 21, 20 |
| 6 | amulet | code 24 |
| 7 | key (also the key a dead player drops) | code 31, `PlayerDies` |
| 9 | poisoned cider | `LoadLevel`, 1 level in 4 from record 8 on |
| 10 | magic potion | codes 22, 23 |
| 11–16 | power potions (the "hidden potion") | `LoadLevel` |
| 17–31 | generators, three strengths per monster: 17–19 ghost, 20–22 grunt, 23–25 sorcerer, 26–28 lobber, 29–31 demon. Strength is (id−17) mod 3 + 1, so 17/20/23/26/29 are the weakest | codes 32–46. `PlayerDies` uses 19 for "bones" |
| 32–224 | a monster: the value is its `gMonsters` slot number | `SpawnMonster`, `MoveActor` |
| 250 | door piece, opened by a key (map cells 11–21) | wall-stream pens 2 and 4 |
| 251 | special floor: exit, trap tile or transporter (`GameLoop` reads `gMap` to tell which) | pen 1, codes 47, 48, 54–56 |
| 252 | breakable wall | code 51 |
| 253 | wall: plain walls (pen 7, tile 22), trap walls that a trap tile removes (pens 5/6, tile 41), and the border | pens 5–7, top and left borders |
| 254 / 255 | player 1 / player 2 | `PickNextLevel`, `LoadTreasureRoom`, `MarkPlayerCell` |

Shots are never written into the grid: `LaunchProjectile` only fills a `gShots` record. Nothing in these two segments writes 2, 3, 5 or 225–249.

- *Called by:* `PickNextLevel`, `LoadTreasureRoom`, `UpdateMonsters`, `GeneratorSpawn`
- *Reads:* `gCollision`

#### `PlaceCollisionObject`

`procedure PlaceCollisionObject(x: integer; y: integer; id: integer)` · JT[128] · [seg08.inc:46](../src/seg08.inc#L46)

Writes `id` into all nine units of the 3×3 block at (x, y). Pass id 0 to clear a block. The block's top-left unit (x, y) is used as given, and the +1 and +2 offsets wrap through `gColTable` (modulo 96). Nearly every placement, removal and level-building step in the game goes through it.

- *Called by:* `MarkPlayerCell`, `RemoveObject`, `HitGenerator`, `KillMonster`, `SpawnMonster`, `DecodeWallStream.WallStream_Step`, `DecodeWallStream.WallStream_Goto`, `DecodeObjectStream.PlaceObjectCode`, `LoadLevel`, `PickNextLevel`, `LoadTreasureRoom`, `UpdateMonsters`, `OpenDoorWithKey.OpenDoorCell`, `IdleOpenDoors`, `IdleWallsToExits`, `TrapRemovesWalls`, `PickupItem`, `UseTransporter`, `StepOnSpecialCell`, `UpdatePlayer`, `MoveShots`, `GameLoop`
- *Assigns:* `gCollision`
- *Reads:* `gColTable`

#### `MoveActor`

`procedure MoveActor(var x: integer; var y: integer; dir: SignedByte; id: integer)` · JT[129] · [seg08.inc:63](../src/seg08.inc#L63)

Moves a 3×3 actor (a monster or a player, given by `id`) one unit in direction `dir` and updates the collision grid incrementally. The units the block leaves are set to 0 and the units it enters are set to `id`. All coordinates wrap through `gColTable` (+95 stands for −1). After that, `x` and `y` (var parameters) are advanced by `g_DirVectors[dir]` and wrapped. The function does not check whether the target units are free. Callers must do that.

| dir | Units cleared | Units marked |
|---|---|---|
| 1 up | bottom row (y+2) | row y−1 |
| 4 down | top row y | row y+3 |
| 8 right | left column x | column x+3 |
| 2 left | right column x+2 | column x−1 |
| 9 up-right, 3 up-left, 6 down-left, 12 down-right | the 5-unit L along the two trailing edges | the 5-unit L along the two leading edges (e.g. 9: row y−1 at x+1..x+3 and column x+3 at y, y+1) |

`dir` 0 changes nothing in the grid, and its vector is (0, 0). Any other value (5, 7, 10, 11) also has no case and a zero vector, so the call does nothing.

- *Called by:* `MonsterStepChase`, `MonsterStepFlee`, `UpdatePlayer`
- *Assigns:* `gCollision`
- *Reads:* `gColTable`, `g_DirVectors`

#### `MarkPlayerCell`

`procedure MarkPlayerCell(p: integer; id: integer)` · [seg08.inc:155](../src/seg08.inc#L155)

Snaps player `p` onto the map cell under him and stamps that cell with `id`. In order:
1. Clears his current (possibly unaligned) 3×3 block.
2. Rounds his `x`/`y` down to the cell's first unit (`g_CellToPixel[gPixelToCell[...]]`).
3. Erases his sprite with `ERASESPR` and stores the aligned position in `pPos`.
4. For each of the four corner units of the new block whose value is in 32..224, calls `KillMonster` on that slot. Any monster overlapping the cell dies, and no score is given.
5. Writes `id` over the block.

`PlayerDies` is the only caller. It passes either the player's own id (to re-mark the survivor) or the object the dead player leaves behind.

- *Called by:* `PlayerDies`
- *Calls:* `PlaceCollisionObject`, `ERASESPR`, `KillMonster`
- *Assigns:* `gPlayers`
- *Reads:* `gColTable`, `gCollision`, `gPixelToCell`, `g_CellToPixel`
- *Toolbox and runtime:* `SetPt`

#### `PlayerDies`

`procedure PlayerDies(p: integer)` · JT[130] · [seg08.inc:178](../src/seg08.inc#L178)

Player `p` has died. It plays sound 12 (Scream, priority 100), sets `pHealth` to 0, redraws the score panel (`DRAWSCOR`) and sets `pState` to 0 (out of the game). It clears `gP1InPlay`/`gP2InPlay`, sets that player's invisibility timer (`g_P1InvisTimer`/`g_P2InvisTimer`) to −1, and hides the mouse pointer (`gShowPointer := 0`) if that player used mouse control (`gPxControls = 0`).

Next, if the other player is still in the game (`pState <> 0`), it snaps him to his cell with his own id (256 − p: 255 when player 1 died, 254 when player 2 died). Then the dead player's cell gets a key (id 7) if he had any keys, otherwise id 19. He drops one key however many he had. The source calls 19 "bones", but it is the strength-3 ghost generator id, and `GameLoop` treats 17..31 as generators, so the bones keep spawning ghosts. The survivor is marked first. If the two blocks overlapped, the dead player's object overwrites part of the survivor's units.

Finally:
- **Both players at `pState` 0:** sets `gState` to 1 (game over, back to menu mode) and disables File menu items 1 (Resume), 2 (Resurrect) and 6 (Save Game).
- **Otherwise:** enables Resurrect. If neither player is still in play (the survivor is already leaving by an exit), it sets `gState` to 4 so the level ends.

- *Called by:* `GameLoop`
- *Calls:* `PlaySound`, `DRAWSCOR`, `MarkPlayerCell`
- *Assigns:* `gP1InPlay`, `gP2InPlay`, `gPlayers`, `gShowPointer`, `gState`, `g_P1InvisTimer`, `g_P2InvisTimer`
- *Reads:* `gP1Controls`, `gP2Controls`
- *Toolbox and runtime:* `DisableItem`, `EnableItem`, `GetMHandle`

#### `DamagePlayer`

`procedure DamagePlayer(p: integer; dmg: integer; mult: integer)` · JT[131] · [seg08.inc:211](../src/seg08.inc#L211)

Player `p` takes `dmg` points, less his shield times `mult`. Before the shield is applied, a hit of more than 1 point has a 1-in-8 chance (`Random and 7 = 0`) of playing that player's pain sound. The slot is `3p + 15 + (0 or 1)`, so 18/19 (ooh/ow) for player 1 and 21/22 for player 2. The sound can therefore play even when the shield absorbs everything.

Then `dmg := dmg − pShield·mult`. A negative result exits without any change. Otherwise health drops by `dmg`, clamped at 0. If the new health is below 400 and `dmg + pHealth > 399`, it queues one of three warnings at random with `QueueSpeech(p, 2..4)`: needs food, about to die, or life force running out. That test is meant to fire only when health crosses 400. When the damage clamps health to 0 it compares `dmg` alone with 399, so a hit of 400 or more on a player already below 400 also triggers the speech. `DamagePlayer` does not kill the player. `GameLoop` checks for health 0.

- *Called by:* `MonsterStepChase`, `UpdateMonsters`, `PickupItem`, `UpdatePlayer`, `MoveShots`, `GameLoop`
- *Calls:* `PlaySound`, `QueueSpeech`
- *Assigns:* `gPlayers`
- *Reads:* `g_CellToPixel`

#### `LaunchProjectile`

`procedure LaunchProjectile(x: integer; y: integer; aKind: SignedByte; aDir: SignedByte; aTarget: Point)` · [seg08.inc:225](../src/seg08.inc#L225)

Starts a monster shot. It searches `gShots` slots 3..16 (slots 1 and 2 belong to the players) for the first one with `sKind = 0`, and fills it in: kind `aKind`, position (x, y) in `sPos`, direction `aDir`, `sStep` 0, and `aTarget` in `sTarget` (a lobber's rock flies to this target). If every slot is busy, the shot is silently dropped.

- *Called by:* `UpdateMonsters`, `UpdatePlayer`
- *Assigns:* `gShots`
- *Toolbox and runtime:* `SetPt`

#### `IsOnScreen`

`function IsOnScreen(x: integer; y: integer): boolean` · JT[133] · [seg08.inc:243](../src/seg08.inc#L243)

Returns true when collision unit (x, y) lies in the visible window. The test is that the wrapped offsets from `gScroll` (`gColTable[x − gScroll.h]` and `gColTable[y − gScroll.v]`) are both below 42 units, which is 14 cells.

- *Called by:* `UseTransporter`, `UpdatePlayer`, `MoveShots`
- *Reads:* `gColTable`, `gScroll`

#### `CombineHits`

`function CombineHits(a: integer; b: integer): integer` · [seg08.inc:253](../src/seg08.inc#L253)

Merges two collision values and returns the one that matters more:
1. A player id (above 253) wins, `a` before `b`.
2. Otherwise a non-zero value wins over 0.
3. If both are non-zero, the smaller wins. That ranks objects (1–31) above monsters (32–224), and monsters above walls (250–253).

`ProbeAhead`, which is never called, is its only caller.

- *Called by:* `ProbeAhead`

#### `ProbeAhead`

`function ProbeAhead(x: integer; y: integer; dir: SignedByte): integer` · [seg08.inc:265](../src/seg08.inc#L265)

Never called, and it has no jump-table entry. It would read the three collision units just ahead of a 3×3 block at (x, y) in direction `dir`, using the offsets in `gDirProbes[dir, 1..3]` (wrapped), and merge them with `CombineHits` into one "what is in front of me" value. Movement code in other segments does this check itself.

- *Calls:* `CombineHits`
- *Reads:* `gColTable`, `gCollision`, `gDirProbes`

#### `SetFloorShadow`

`procedure SetFloorShadow(x: integer; y: integer)` · JT[134] · [seg08.inc:276](../src/seg08.inc#L276)

Recomputes the drop-shadow variant of floor cell (x, y) in `gMap` and redraws it. Tile number s (0–7) is built from three neighbours, counting cells with values 22..56 (walls, breakable walls and trap walls; doors, 11..21, cast no shadow):

| Neighbour | Adds to s |
|---|---|
| (x−1, y), to the left | 1 |
| (x−1, y+1), below-left | 2 |
| (x, y+1), below | 4 |

Neighbour coordinates wrap with `and 31`. It stores s in `gMap[x, y]` and draws tile `g_TilePtrByCell[s]` at units (3x, 3y) with `DRAWBLOC`. `LoadLevel` calls it for every floor cell. Code that turns doors or trap walls into floor during play calls it as well.

- *Called by:* `LoadLevel`, `OpenDoorWithKey.OpenDoorCell`, `IdleOpenDoors`, `TrapRemovesWalls`, `MoveShots`
- *Calls:* `DRAWBLOC`
- *Assigns:* `gMap`
- *Reads:* `g_CellToPixel`, `g_TilePtrByCell`

#### `RemoveObject`

`procedure RemoveObject(x: integer; y: integer)` · JT[135] · [seg08.inc:289](../src/seg08.inc#L289)

Erases the sprite at units (x, y) with `ERASESPR` and clears the object's 3×3 block in the collision grid.

- *Called by:* `HitGenerator`
- *Calls:* `ERASESPR`, `PlaceCollisionObject`

#### `HitGenerator`

`procedure HitGenerator(x: integer; y: integer)` · JT[136] · [seg08.inc:298](../src/seg08.inc#L298)

A generator was hit at collision unit (x, y). It reads `gCollision[x, y]` and does nothing unless the value is a generator id 17..31. The block position is the unit rounded down to its cell. The weakest generator of each type (17, 20, 23, 26, 29) is removed with `RemoveObject`. Any other generator is rewritten one level weaker (id − 1) and stays on screen, since `GameLoop` redraws the right sprite every frame.

- *Called by:* `MagicBlast`, `UpdatePlayer`, `MoveShots`
- *Calls:* `RemoveObject`, `PlaceCollisionObject`
- *Reads:* `gCollision`, `gPixelToCell`, `g_CellToPixel`

#### `KillMonster`

`procedure KillMonster(m: integer)` · JT[137] · [seg08.inc:311](../src/seg08.inc#L311)

Removes monster `m`: erases its sprite at (mX, mY), clears its 3×3 collision block and frees the slot (`mType := 0`). It does not score points or play a sound. Callers do that.

- *Called by:* `MarkPlayerCell`, `MeleeHitMonster`, `MonsterStepChase`, `MagicBlast`, `TelefragMonster`, `UpdatePlayer`, `MoveShots`
- *Calls:* `ERASESPR`, `PlaceCollisionObject`
- *Assigns:* `gMonsters`

#### `MeleeHitMonster`

`procedure MeleeHitMonster(m: integer)` · JT[138] · [seg08.inc:322](../src/seg08.inc#L322)

One melee blow on monster `m`: if the slot is in use, its `mStrength` drops by 1, and at strength below 1 it is killed with `KillMonster`. A free slot is ignored.

- *Called by:* `UpdatePlayer`, `MoveShots`
- *Calls:* `KillMonster`
- *Assigns:* `gMonsters`

#### `SpawnMonster`

`procedure SpawnMonster(x: integer; y: integer; kind: SignedByte; strength: integer)` · JT[139] · [seg08.inc:333](../src/seg08.inc#L333)

Creates a monster of type `kind` (1 ghost, 2 grunt, 3 sorcerer, 4 lobber, 5 demon, 6 Death) with strength `strength` at collision unit (x, y). It takes the first `gMonsters` slot in 32..224 with `mType = 0`. That gives 193 slots, and the slot number is also the monster's collision id. It writes that id into the 3×3 block and sets:
- `mType = kind` and `mFrame` 1
- `mStrength` = `strength`, or 200 when `kind` is 6 (Death)
- `mPos` = (x, y)
- `mDir` 4 (down) and `mAction` 1 (walking)
- `mStamp` = current `gFrameCount`

It does not check that the area is free (callers do). When all slots are full, nothing happens.

- *Called by:* `DecodeObjectStream.PlaceObjectCode`, `GeneratorSpawn`
- *Calls:* `PlaceCollisionObject`
- *Assigns:* `gMonsters`
- *Reads:* `gFrameCount`
- *Toolbox and runtime:* `SetPt`

#### `PlaySound`

`procedure PlaySound(snd: integer)` · JT[140] · [seg08.inc:355](../src/seg08.inc#L355)

Requests sound slot `snd`. The request is taken only if the slot has a loaded buffer (`gSoundBufs[snd] <> nil`) and its priority `gSoundPrio[snd]` is higher than both the priority of the sound already requested (`gCurSound`) and that of the sound now playing (`gCurPrio`). If so it sets `gCurSound := snd`, and the VBL sound task starts the sound and updates `gCurPrio`. Equal priority does not interrupt.

- *Called by:* `PlayerDies`, `DamagePlayer`, `PlayQueuedSpeech`, `MonsterStepChase`, `UpdateMonsters`, `OpenDoorWithKey`, `IdleOpenDoors`, `IdleWallsToExits`, `TrapRemovesWalls`, `MagicBlast`, `PickupItem`, `UseTransporter`, `StepOnSpecialCell`, `UpdatePlayer`, `MoveShots`, `PlayBriefMusic`, `GameLoop`
- *Assigns:* `gCurSound`
- *Reads:* `gCurPrio`, `gSoundBufs`, `gSoundPrio`

#### `QueueSpeech`

`procedure QueueSpeech(p: integer; k: integer)` · JT[142] · [seg08.inc:365](../src/seg08.inc#L365)

Queues a two-part spoken message for player `p` in `gSpeechFirst` and `gSpeechNext`. Slot 3p+17 is the player's class-name sample: 20 for player 1, 23 for player 2.

| k | First part | Second part |
|---|---|---|
| 1 | slot 24 "Welcome" | class name |
| 2 | class name | 25 "needs food badly" |
| 3 | class name | 26 "is about to die" |
| 4 | class name | 27 "your life force is running out" |
| 5 | class name | 28 "shot the food" |

A new call overwrites any message still waiting.

- *Called by:* `DamagePlayer`, `MoveShots`, `GameLoop`
- *Assigns:* `gSpeechFirst`, `gSpeechNext`

#### `PlayQueuedSpeech`

`procedure PlayQueuedSpeech` · JT[141] · [seg08.inc:378](../src/seg08.inc#L378)

Called once per frame by `GameLoop`. If a first part is queued, it calls `PlaySound` for it and clears it. The clear happens even when `PlaySound` refused because of priority, so that part is lost. Otherwise, if a second part is queued and the sound playing has priority below 150 (the first speech sample has finished), it plays the second part and clears it. The 10-byte local array is never used.

- *Called by:* `GameLoop`
- *Calls:* `PlaySound`
- *Assigns:* `gSpeechFirst`, `gSpeechNext`
- *Reads:* `gCurPrio`

### CODE 9: levels (`seg09.inc`)

Reading a level record from `Level Data`, decoding its wall and object streams, auto-tiling, the mirrored level variants, the level order and the treasure room.

#### `LoadLevelSeg`

`procedure LoadLevelSeg` · [seg09.inc:16](../src/seg09.inc#L16)

Empty procedure. `PreloadSegments` calls it only so that the Segment Loader brings CODE 9 into memory.

- *Called by:* `PreloadSegments`

#### `GetLevelByte`

`function GetLevelByte(p: Ptr; n: integer): integer` · [seg09.inc:24](../src/seg09.inc#L24)

Returns byte n−1 (0-based) of the record at `p`, as an unsigned 0..255. It does this the slow way: eight `BitTst` calls on bit numbers 8n−1 down to 8n−8, adding 2^(i−1) for each bit that is set. `BitTst` counts bits from the most significant bit of byte 0. The longint `x` is unused.

- *Called by:* `DecodeWallStream`, `DecodeObjectStream`, `LoadLevel`
- *Toolbox and runtime:* `BitTst`

#### `DecodeWallStream`

`procedure DecodeWallStream(len: integer; data: Ptr)` · [seg09.inc:40](../src/seg09.inc#L40)

Draws the walls, trap walls, exits and doors of a level. They come from a "turtle graphics" byte stream that starts at byte 4 of the record and is `len` bytes long. It first fills the local `dirs` table with `StuffHex` (`01 09 08 0C 04 06 02 03`), which maps a 3-bit direction code to a direction mask: N, NE, E, SE, S, SW, W, NW. Then it loops over stream position `i`, from 4 until `i >= len + 4`, and reads the next four bytes b1..b4 each time. Bytes past the end can be read. They only influence the decision, never what is drawn.

A byte is either a step or the first byte of a goto pair (x and y). The only way to tell is to compare the top 3 bits of the next bytes (`and $E0`). The rule depends on how many bytes are left:

| Bytes left | Goto pair when | Otherwise |
|---|---|---|
| 0 | nothing; the loop ends (empty stream) | — |
| 1 | never | step |
| 2 | b1 and b2 share their top bits | step |
| 3 | b1 = b2 ≠ b3 (top bits) | step |
| 4 or more | all four agree, or b1 = b2 ≠ b3 | step; this includes b1 = b2 = b3 ≠ b4 |

The current cell (x, y) and the pen are locals shared with the two nested procedures. The pen is set by a goto and kept for the steps that follow.

- *Called by:* `LoadLevel`
- *Calls:* `GetLevelByte`, `DecodeWallStream.WallStream_Step`, `DecodeWallStream.WallStream_Goto`
- *Toolbox and runtime:* `StuffHex`

#### `DecodeWallStream.WallStream_Step`

`procedure WallStream_Step(step: integer)` · [seg09.inc:50](../src/seg09.inc#L50)

Handles a step byte. The top 3 bits pick a direction through `dirs` and `g_DirVectors`, and the low 5 bits give a run of run+1 cells. For each cell it moves first (wrapping with `and 31`) and then draws with the current pen. The cell where the step starts is not drawn again.

| Pen | `gMap` cell | Collision id |
|---|---|---|
| 1 | 57 (exit) | 251 |
| 2 | 12 (vertical door piece) | 250 |
| 4 | 16 (horizontal door piece) | 250 |
| 5, 6 | 41 (trap wall) | 253 |
| 7 | 22 (wall) | 253 |
| 0, 3 | nothing drawn | — |

It advances `i` by 1.

- *Called by:* `DecodeWallStream`
- *Calls:* `PlaceCollisionObject`
- *Assigns:* `gMap`
- *Reads:* `g_CellToPixel`, `g_DirVectors`

#### `DecodeWallStream.WallStream_Goto`

`procedure WallStream_Goto(b1: integer; b2: integer)` · [seg09.inc:87](../src/seg09.inc#L87)

Handles a goto pair. It moves the turtle to x = b1 and 31, y = b2 and 31, and sets the pen to b1 shr 5. It draws the target cell with the same pen table as `WallStream_Step`, then advances `i` by 2. The top 3 bits of b2 are ignored. They only need to match b1 so that the pair is recognised as one.

- *Called by:* `DecodeWallStream`
- *Calls:* `PlaceCollisionObject`
- *Assigns:* `gMap`
- *Reads:* `g_CellToPixel`

#### `DecodeObjectStream`

`procedure DecodeObjectStream(first: integer; last: integer; data: Ptr)` · [seg09.inc:151](../src/seg09.inc#L151)

Places the objects, monsters and special floor cells of a level. They come from a run-length-coded, row-major stream that starts at byte `first + 4` (`first` is the wall-stream length) and runs until `i >= last` (the object-end value from the header). The cell starts at (0, 0). Each pass reads `code` (byte i) and `next` (byte i+1):
- **`code` has bit 7 set:** `SkipCells`.
- **Else, `next` has bit 7 set:** a single object with `PlaceObjectCode`.
- **Else:** `PlaceRun(code, next)`.

The first test, `first - i = 1`, can never be true, because `i` is always at least `first + 4`. It looks like a guard for "one byte left", meant as `last - i = 1`. Since it never fires, the final code of a stream always looks at the byte after `last`. If that byte is below 19, the code is taken as a run. This is how records 11, 45, 47, 70, 77, 82, 94 and 114 end up with extra objects. The local `pen` is unused, and so is `dirs`, although `StuffHex` still fills it (code copied from `DecodeWallStream`).

- *Called by:* `LoadLevel`
- *Calls:* `GetLevelByte`, `DecodeObjectStream.PlaceObjectCode`, `DecodeObjectStream.SkipCells`, `DecodeObjectStream.PlaceRun`
- *Toolbox and runtime:* `StuffHex`

#### `DecodeObjectStream.SkipCells`

`procedure SkipCells(code: integer)` · [seg09.inc:161](../src/seg09.inc#L161)

Skips (code and $7F) + 1 cells. It treats the position as cell number y·32 + x, adds the skip, and takes the new x as `and 31` and the new y as `shr 5 and 31`, so the position wraps past the last row back to row 0. Advances `i` by 1.

- *Called by:* `DecodeObjectStream`

#### `DecodeObjectStream.PlaceObjectCode`

`procedure PlaceObjectCode(code: integer)` · [seg09.inc:172](../src/seg09.inc#L172)

Puts one object code on the current cell and then moves one cell to the right, wrapping to the next row (and from row 31 back to row 0). Advances `i` by 1. First it always sets `gMap[x, y]` to 0 (floor), so an object removes any wall drawn under it. The collision block is only rewritten when the code has a case below. Code 63 and the unhandled codes (e.g. 49) leave whatever the wall stream put there. Collision ids are listed under `IsArea2x2Free`.

| Code | Effect |
|---|---|
| 19 | treasure, id 1 |
| 20 / 21 | food, id 8 / 4 |
| 22, 23 | magic potion, id 10 |
| 24 | amulet, id 6 |
| 31 | key, id 7 |
| 32–34 | ghost generator, ids 17–19 |
| 35–37 | grunt generator, ids 20–22 |
| 38–40 | demon generator, ids 29–31 |
| 41–43 | lobber generator, ids 26–28 |
| 44–46 | sorcerer generator, ids 23–25 |
| 47 | trap tile: cell 8, id 251 |
| 48 | transporter: cell 60, id 251 |
| 51 | breakable wall: cell 40, id 252 |
| 54–56 | exit / exit to 4 / exit to 8: cells 57–59, id 251 |
| 63 | player start: `gStartCell` := (x, y) |
| 64–66 | ghost, strength 1–3 |
| 72–74 | grunt, strength 1–3 |
| 80–82 | demon, strength 1–3 |
| 88–90 | lobber, strength 1–3 |
| 96–98 | sorcerer, strength 1–3 |
| 104 | Death (strength 200) |
| other | cell cleared only |

Monsters are created with `SpawnMonster` at the cell's units.

- *Called by:* `DecodeObjectStream`, `DecodeObjectStream.PlaceRun`
- *Calls:* `PlaceCollisionObject`, `SpawnMonster`
- *Assigns:* `gMap`, `gStartCell`
- *Reads:* `g_CellToPixel`
- *Toolbox and runtime:* `SetPt`

#### `DecodeObjectStream.PlaceRun`

`procedure PlaceRun(code: integer; count: integer)` · [seg09.inc:220](../src/seg09.inc#L220)

Places `code` either once or as a run, depending on `count` (the byte that follows it):
- **`count` of 19 or more:** that byte is really the next object code, so `code` is placed once and only 1 byte is consumed.
- **`count` below 19:** `code` is placed count + 2 times (2–20 copies). Each `PlaceObjectCode` call advances `i`, so `i` is decremented after each one and finally advanced by 2 for the code and count bytes.

- *Called by:* `DecodeObjectStream`
- *Calls:* `DecodeObjectStream.PlaceObjectCode`

#### `AutoTileWalls`

`procedure AutoTileWalls` · [seg09.inc:250](../src/seg09.inc#L250)

Joins walls and trap walls to their neighbours. It scans all 32×32 cells, column by column. For each cell in 22..37 (wall) or 41..56 (trap wall):
- If the cell above (y−1, wrapped) is also a wall or door, it adds 1 to this cell and 4 to the one above.
- If the cell to the left (x−1, wrapped) is a wall or door, it adds 2 to this cell and 8 to the left one.

Each bit is added exactly once per pair, so a wall ends as 22 + mask and a trap wall as 41 + mask (1 up, 2 left, 4 down, 8 right). Walls and trap walls join each other. The wrap makes row 0 join row 31 and column 0 join column 31, which matches the map wrapping round. The breakable wall (40) is not part of this.

- *Called by:* `LoadLevel`
- *Calls:* `AutoTileWalls.IsWallCell`
- *Assigns:* `gMap`

#### `AutoTileWalls.IsWallCell`

`function IsWallCell(x: integer; y: integer): boolean` · [seg09.inc:255](../src/seg09.inc#L255)

Returns true when `gMap[x and 31, y and 31]` is a wall (22..37) or trap wall (41..56) cell.

- *Called by:* `AutoTileWalls`
- *Reads:* `gMap`

#### `AutoTileDoors`

`procedure AutoTileDoors` · [seg09.inc:276](../src/seg09.inc#L276)

Retiles the door cells, the pieces of the doors a key opens. For every cell in 11..21 it builds a mask of door neighbours (1 up, 2 left, 4 down, 8 right, all wrapped) and sets the cell:

| Mask | Cell |
|---|---|
| 1, 4, 5 (vertical) | 12 |
| 2, 8, 10 (horizontal) | 16 |
| 3 | 11 |
| 6 | 13 |
| 7 | 14 |
| 9 | 15 |
| 11 | 17 |
| 12 | 18 |
| 13 | 19 |
| 14 | 20 |

Mask 0 (an isolated piece) and 15 (a four-way crossing) have no case, so those cells keep the 12 or 16 the wall stream drew. Neighbours are tested after earlier cells have already been changed. This does no harm, because every result stays inside 11..21.

- *Called by:* `LoadLevel`
- *Calls:* `AutoTileDoors.IsDoorCell`
- *Assigns:* `gMap`

#### `AutoTileDoors.IsDoorCell`

`function IsDoorCell(x: integer; y: integer): boolean` · [seg09.inc:281](../src/seg09.inc#L281)

Returns true when `gMap[x and 31, y and 31]` is a door cell (11..21).

- *Called by:* `AutoTileDoors`
- *Reads:* `gMap`

#### `MirrorMapA`

`procedure MirrorMapA` · [seg09.inc:310](../src/seg09.inc#L310)

Flips the level top to bottom, leaving row 0 (the top wall) in place:
- **Map:** swaps `gMap` rows y and 32−y for y = 1..15. Row 16 stays.
- **Collision grid:** swaps units cy and 98−cy for cy = 3..48. Units 0–2 (row 0) and 49 stay. This is an exact mirror of rows 1–31: a block at units 3y..3y+2 ends at 3(32−y)..3(32−y)+2.
- **Start cell:** `gStartCell.v` becomes 32 − v.
- **Monsters:** for all slots 32..224, used or free, `mY` becomes `gColTable[96 − mY]`, which keeps them on their blocks.

- *Called by:* `LoadLevel`
- *Assigns:* `gCollision`, `gMap`, `gMonsters`, `gStartCell`
- *Reads:* `gColTable`

#### `MirrorMapB`

`procedure MirrorMapB` · [seg09.inc:332](../src/seg09.inc#L332)

The same as `MirrorMapA` for columns. It swaps `gMap` columns x and 32−x for x = 1..15 and collision units cx and 98−cx for cx = 3..48. It sets `gStartCell.h` to 32 − h and every monster's `mX` to `gColTable[96 − mX]`. Column 0 (the left border) stays in place.

- *Called by:* `LoadLevel`
- *Assigns:* `gCollision`, `gMap`, `gMonsters`, `gStartCell`
- *Reads:* `gColTable`

#### `LoadLevel`

`procedure LoadLevel(n: integer)` · [seg09.inc:358](../src/seg09.inc#L358)

Builds level record `n` (1-based) from the file 'Level Data'. Errors are not checked except on open: if `FSOpen` fails, the game quits with `ExitToShell`. Steps:

1. Opens the file, seeks to (n−1)·512, allocates a 512-byte buffer with `NewPtr` and reads the record. The buffer is never disposed, so every level load leaks 512 bytes of heap.
2. Clears `gMap`, frees monster slots 32..224 (`mType := 0`) and zeroes the whole 96×96 `gCollision`.
3. Reads the wall-stream length from byte 3 and runs `DecodeWallStream`.
4. Record 31 only: clears cell (18, 2) and its collision block again, a hard-coded patch that removes one wall-stream cell.
5. Computes the object-stream end: byte 0, plus 256 if bit 7 of byte 2 is set (`BitTst(data, 16)`). Runs `DecodeObjectStream`.
6. Sets `gTopWall` to true and draws row 0 as wall: cell 22, id 253.
7. Sets `gLeftWall` when bit 7 of byte 1 is clear. In that case it also draws column 0, rows 1–31, as wall. The borders overwrite the collision blocks of anything placed there. Objects under them are lost. A monster keeps its record, and its block is overwritten.
8. For records above 7, treasure rooms included:
   - Flips the level top to bottom (`MirrorMapA`) on an odd `Random`.
   - Independently flips it left to right (`MirrorMapB`) on another odd `Random`.
   - If `gHiddenPotion` is set, puts a power potion (id 11..16, random) on a random cell whose top-left unit is 0.
   - With chance 1 in 4 (`Random and 3 = 0`), puts poisoned cider (id 9) on another such cell.

   The players are not placed yet, so either item can land on the start cell. Player 1's id (254) then overwrites the item.
9. Runs `AutoTileWalls`, then `SetFloorShadow` on every cell with value 0..7 (this also draws each floor tile), then `AutoTileDoors`.
10. Closes the file.

- *Called by:* `PickNextLevel`, `LoadTreasureRoom`
- *Calls:* `GetLevelByte`, `DecodeWallStream`, `PlaceCollisionObject`, `DecodeObjectStream`, `MirrorMapA`, `MirrorMapB`, `AutoTileWalls`, `SetFloorShadow`, `AutoTileDoors`
- *Assigns:* `gCollision`, `gLeftWall`, `gMap`, `gMonsters`, `gTopWall`
- *Reads:* `gHiddenPotion`, `gVRefNum`, `g_CellToPixel`
- *Toolbox and runtime:* `BitTst`, `ExitToShell`, `FSClose`, `FSOpen`, `FSRead`, `NewPtr`, `SetFPos`

#### `PickNextLevel`

`procedure PickNextLevel(n: integer)` · JT[146] · [seg09.inc:435](../src/seg09.inc#L435)

Loads level number `n` of the current game and puts the players in.

**Record choice.** Levels 1–7 use record n. From level 8 on, the record is `gLevelOrder[(n−8) mod 110 + 8]`. If the record is 33, 54, 81, 99 or 115, or lies outside 1..117, it is replaced with `abs(Random) mod 113 + 5` (5..117) until it is valid. It then calls `LoadLevel`, and selects the floor set `(lvl−1) mod 8` (`LOADFLOO`) and the wall set `(lvl−1) div 4 mod 6` (`LOADWALL`).

**Scrolling.** `gScroll` is set so that the start cell is 6 cells from the left and top edges of the window. It is clamped to 0 when the start is in columns or rows 0–5, and to 57 units when it is in 26–31. The horizontal clamp applies only if the level has a left wall. The vertical clamp always applies, since `gTopWall` is always true. Then all 16 shots are cleared.

**Players.** If player 1 is in the game (`pState <> 0`), he goes on the start cell with id 254. Where player 2 goes, if he is in the game, depends on player 1:
- **Player 1 is there too:** player 2 goes on a neighbouring cell. Starting from direction 3 it walks the rotation table `gNextDir`: W, SW, S, SE, E, NE, N. It stops at the first neighbour for which `IsArea2x2Free` is true, or when it gets back to 3. The up-left neighbour (3) is never tested, so it is also the fallback when every other neighbour is blocked, even if it is a wall.
- **Player 2 alone:** he takes the start cell.

Player 2 is marked 255. The `PlaceCollisionObject(x, y, 255)` call uses the player's own `x`/`y` fields, through the `with` statement. The locals `err`, `count`, `unused1`, `unused2`, `data` and `unused3` are never used. They are left over from copying `LoadLevel`'s variable list, and they set the procedure's stack frame size.

- *Called by:* `GameLoop`
- *Calls:* `LoadLevel`, `LOADFLOO`, `LOADWALL`, `PlaceCollisionObject`, `IsArea2x2Free`
- *Assigns:* `gScroll`, `gShots`
- *Reads:* `gLeftWall`, `gLevelOrder`, `gNextDir`, `gPlayers`, `gStartCell`, `gTopWall`, `g_CellToPixel`, `g_DirVectors`
- *Toolbox and runtime:* `SetPt`

#### `LoadTreasureRoom`

`procedure LoadTreasureRoom` · JT[147] · [seg09.inc:485](../src/seg09.inc#L485)

Loads a treasure room: record `abs(Random) mod 10 + 118` (118..127), through `LoadLevel`. Treasure rooms are above 7, so they can be mirrored and can receive the hidden potion and cider. After that it does what `PickNextLevel` does: scroll position, clearing the shots, and placing player 1 (id 254) and player 2 (id 255) the same way. It does not call `LOADFLOO` or `LOADWALL`, so the room keeps the floor and wall graphics of the level before it. The unused locals are the same as in `PickNextLevel`.

- *Called by:* `GameLoop`
- *Calls:* `LoadLevel`, `PlaceCollisionObject`, `IsArea2x2Free`
- *Assigns:* `gScroll`, `gShots`
- *Reads:* `gLeftWall`, `gNextDir`, `gPlayers`, `gStartCell`, `gTopWall`, `g_CellToPixel`, `g_DirVectors`
- *Toolbox and runtime:* `SetPt`

### CODE 10: monster AI (`seg10.inc`)

One update of every monster in or near the view: chasing, fleeing, special actions (shots, rocks, vanishing), melee.

#### `LoadMonsterSeg`

`procedure LoadMonsterSeg` · [seg10.inc:12](../src/seg10.inc#L12)

Empty procedure. Calling it forces the Segment Loader to bring CODE 10 into memory; CODE 12 calls it before the game loop needs the monster code.

- *Called by:* `PreloadSegments`

#### `ChooseDirToNearestPlayer`

`function ChooseDirToNearestPlayer(col: integer; row: integer): SignedByte` · [seg10.inc:21](../src/seg10.inc#L21)

Returns a direction mask (1 up, 2 left, 4 down, 8 right) pointing from the map unit (`col`, `row`) towards the nearer player. A player whose invisibility timer (`g_P1InvisTimer` / `g_P2InvisTimer`) is non-zero is ignored. That covers both an amulet (positive count) and a player who has left the level or died (timer −1). If both timers are non-zero the result is 0, which makes the callers keep the monster's last direction. With both players visible, the nearer one is picked by |dx| + |dy|. A tie goes to player 2. dx is measured in screen-relative units wrapped through `gColTable` (`x − gScroll.h + 3`), but dy is the plain difference `y − row` with no wrapping. The result has one horizontal bit if the columns differ and one vertical bit if the rows differ, so the monster heads straight or diagonally at the target with no pathfinding.

Oddity: because the vertical distance and the vertical bits are not wrapped, a monster and a player on opposite sides of the map's top/bottom wrap seam (both on screen) compare the wrong way, and the monster walks away from the player.

- *Called by:* `UpdateMonsters`
- *Reads:* `gColTable`, `gPlayers`, `gScroll`, `g_P1InvisTimer`, `g_P2InvisTimer`

#### `MonsterStepChase`

`procedure MonsterStepChase(m: integer; dir: SignedByte)` · [seg10.inc:46](../src/seg10.inc#L46)

Moves monster `m` one collision unit (8 px) in direction `dir`, or makes it attack if a player is in the way. In code order:
1. Advances the walk frame `mFrame` (mod 4), whether or not the monster moves.
2. If `dir` ≠ 0 it becomes the new facing `mDir`. Otherwise the monster keeps going in `mDir`.
3. For a diagonal direction (3, 6, 9, 12) it checks the two side probes of `gDirProbes`. Probe 1 is the horizontal side and probe 3 the vertical side. If the horizontal probe holds anything in 1..253 (a wall, door, item, generator, exit or another monster, so anything except empty floor or a player), the horizontal bit is dropped (`and 5`). Then probe 3 of the possibly reduced direction is checked, and if blocked the vertical bit is dropped (`and 10`). The monster slides along whatever is in the way. If the first drop happened and the straight direction is blocked too, `dir` ends up 0 and the monster stays put. These two reads index `gCollision` without wrapping through `gColTable`, so at the grid's 0/95 seam they read outside the grid.
4. Reads the three probe units ahead (wrapped) and keeps the largest value `v`.
5. `v` = 0: `MoveActor` steps the monster. `v` = 254/255 (player 1/2; player 2 wins if both are present): it attacks according to `mType`, as below. Any other value: the monster is blocked and does not move.

| `mType` | On touching player `v − 253` |
|---|---|
| 1 ghost | `DamagePlayer(p, mStrength*10, mStrength)` (strength × (10 − shield)), the ghost is killed, that player gets +10 score, sound 4 (Ghost), `gIdleTimer` := 384 |
| 2 grunt, 3 sorcerer, 5 demon | `mFrame` := 5 (melee pose), `mAction` := 3. The blow lands on the next update in `UpdateMonsters` |
| 6 Death | `DamagePlayer(p, 8, 0)` (8 health, shield ignored). Death loses 8 strength and is killed at ≤ 0. Sound 11, `gIdleTimer` := 384 |
| 4 lobber | nothing (lobbers never call this routine) |

- *Called by:* `UpdateMonsters`
- *Calls:* `MoveActor`, `DamagePlayer`, `KillMonster`, `PlaySound`
- *Assigns:* `gIdleTimer`, `gMonsters`, `gPlayers`
- *Reads:* `gColTable`, `gCollision`, `gDirProbes`

#### `MonsterStepFlee`

`procedure MonsterStepFlee(m: integer; dir: SignedByte)` · [seg10.inc:92](../src/seg10.inc#L92)

The lobber's step. It turns `dir` by 180° through `g_DirRotations[dir, 2]` (0 stays 0), stores it in `mDir` (or reuses `mDir` if 0), and advances `mFrame`. It then drops blocked axes of a diagonal and probes the three units ahead, exactly as `MonsterStepChase` does, including the unwrapped diagonal pre-check. It moves only if all three are empty. It never attacks: a player in the way just blocks it.

- *Called by:* `UpdateMonsters`
- *Calls:* `MoveActor`
- *Assigns:* `gMonsters`
- *Reads:* `gColTable`, `gCollision`, `gDirProbes`, `g_DirRotations`

#### `UpdateMonsters`

`procedure UpdateMonsters` · JT[164] · [seg10.inc:118](../src/seg10.inc#L118)

Called once per frame from the game loop. It runs the AI for every live monster that is near the visible window.

- **Scheduling:** `g_OnScreenMonsterCount` still holds last frame's count. Below 15, every monster updates every frame. From 15 to 29, `mask` = 1. From 30 up, `mask` = 3. A monster in slot `i` then updates only when `i and mask = gFrameCount and mask`, so every 2nd or every 4th frame. The count is then rebuilt during this pass.
- **Which monsters:** slots 32..224 (193 slots) with `mType` 1..6, whose position relative to the scroll lies in units −3..40 horizontally (`gColTable[mX − gScroll.h + 3] < 44`) and −2..41 vertically. That is the 42-unit view plus a margin of 3 units on the left and 2 at the top. Monsters off screen are frozen.
- **Erase:** for each monster that updates, the four map cells under it are redrawn with `DRAWBLOC` from `gMap`, which wipes its sprite. The block starts at the cell of `mX` and the cell of `mY − 1` (wrapped). The row above is included, presumably because the sprite reaches above the 3×3 collision box.
- **Action** (`mAction`):
  - **2, special action**, by type:
    - Sorcerer (3), currently invisible: if `IsArea2x2Free(mX, mY)` and `Random and 3 = 0`, it is written back into the collision grid with `PlaceCollisionObject` and returns to walking (`mFrame` 1, `mAction` 1).
    - Lobber (4): picks the nearer visible player, using the same rule as `ChooseDirToNearestPlayer` but measuring without the +3 offset. It calls `LaunchProjectile(mX, mY, 6, 1, player's pPos)`, a rock aimed at that player's current position, and plays sound 10 only if there was a target. Then it returns to walking.
    - Demon (5): launches a fireball (kind 5) in `mDir`, starting 2 units (16 px) ahead of the demon (wrapped), with `mPos` as the unused target. It returns to walking. There is no sound.
  - **3, melee blow** (set by `MonsterStepChase`): probes the three units ahead in `mDir`. If a player is still there it calls `DamagePlayer(p, mStrength*5, mStrength)` (strength × (5 − shield)), plays sound 3 and sets `gIdleTimer` := 384. If the player has stepped away the blow misses. Either way the monster returns to walking.
  - **1, walking**: rolls `Random and 7`:

| Type | 0 | 1..6 | 7 |
|---|---|---|---|
| 4 lobber | wind up: `mFrame` 4, `mAction` 2 | `MonsterStepFlee` away from the nearest player | flee using a random subset (`and Random`) of that direction |
| 5 demon | wind up: `mFrame` 4, `mAction` 2 | `MonsterStepChase` toward the nearest player | chase with a random subset of the direction |
| 3 sorcerer | vanish: `mFrame` 4, `mAction` 2, removed from the collision grid (shots and players pass through it) | chase | chase, random subset |
| 1 ghost, 2 grunt, 6 Death | chase (0..6) | chase | chase, random subset |

A random subset of 0 means "keep the current direction".

- *Called by:* `GameLoop`
- *Calls:* `DRAWBLOC`, `IsArea2x2Free`, `PlaceCollisionObject`, `LaunchProjectile`, `PlaySound`, `DamagePlayer`, `MonsterStepFlee`, `ChooseDirToNearestPlayer`, `MonsterStepChase`
- *Assigns:* `gIdleTimer`, `gMonsters`, `g_OnScreenMonsterCount`
- *Reads:* `gColTable`, `gCollision`, `gDirProbes`, `gFrameCount`, `gMap`, `gPixelToCell`, `gPlayers`, `gScroll`, `g_CellToPixel`, `g_DirVectors`, `g_P1InvisTimer`, `g_P2InvisTimer`, `g_TilePtrByCell`

### CODE 11: players (`seg11.inc`)

Reading the keyboard and mouse, each player's state machine, melee and shots, magic, pick-ups, doors, traps, exits, transporters, and the two idle-timer events.

#### `LoadPlayerSeg`

`procedure LoadPlayerSeg` · [seg11.inc:15](../src/seg11.inc#L15)

Empty procedure. Calling it makes the Segment Loader load CODE 11; CODE 12 uses it.

- *Called by:* `PreloadSegments`

#### `OpenDoorWithKey`

`procedure OpenDoorWithKey(player: integer; row: integer; col: integer)` · [seg11.inc:22](../src/seg11.inc#L22)

Called when a walking player's probe hits collision value 250, a key door. A key door is map cells 11..21, drawn by wall-stream pens 2/4 and shaped by `AutoTileDoors`. The parameter called `row` is really the map's first index (x, the column) and `col` is y. If the player has no key, nothing happens and the door blocks. Otherwise:
1. Plays sound 6 (Door).
2. Erases the key's tally mark with `ERASEITE(7, pKeys, player)` and decrements `pKeys`.
3. Rewrites the touched cell to 11 so that the flood fill always spreads from it, even if the cell is a T piece.
4. Calls `OpenDoorCell`.

There is no score.

- *Called by:* `UpdatePlayer`
- *Calls:* `PlaySound`, `ERASEITE`, `OpenDoorWithKey.OpenDoorCell`
- *Assigns:* `gMap`, `gPlayers`

#### `OpenDoorWithKey.OpenDoorCell`

`procedure OpenDoorCell(row: integer; col: integer)` · [seg11.inc:26](../src/seg11.inc#L26)

Recursive flood fill over door pieces. For straight and corner pieces (11, 12, 13, 15, 16, 18, plus isolated or crossing cells, which keep their pen value 12/16), it does three things:
1. Turns the cell into floor with `SetFloorShadow`, which also redraws it.
2. Clears its 3×3 collision block.
3. Recurses into the four neighbours (wrapped mod 32).

The T junctions 14, 17, 19 and 20 (and the unused 21) are opened the same way but the fill does not spread past them. So one key opens a door run up to and including the T pieces at its ends. Branches beyond a T stay closed. The fill does not check whether a neighbour piece actually connects, so a parallel door lying alongside is opened too.

- *Called by:* `OpenDoorWithKey`
- *Calls:* `SetFloorShadow`, `PlaceCollisionObject`, `OpenDoorWithKey.OpenDoorCell`
- *Reads:* `gMap`, `g_CellToPixel`

#### `IdleOpenDoors`

`procedure IdleOpenDoors` · JT[171] · [seg11.inc:53](../src/seg11.inc#L53)

Called by `GameLoop` when the idle timer reaches 192. It plays sound 6 and scans all 32×32 cells. Every key door cell (map 11..21) becomes floor (`SetFloorShadow`). Every cell whose collision unit at its top-left corner is 7 (a key lying on the floor) or 250 (a key door) has its 3×3 collision block cleared. So all key doors open and all loose keys stop existing as objects. The keys' sprites are not explicitly erased here.

- *Called by:* `GameLoop`
- *Calls:* `PlaySound`, `SetFloorShadow`, `PlaceCollisionObject`
- *Reads:* `gCollision`, `gMap`, `g_CellToPixel`

#### `IdleWallsToExits`

`procedure IdleWallsToExits` · JT[172] · [seg11.inc:67](../src/seg11.inc#L67)

Called when the idle timer reaches 0. It plays sound 6. Every map cell 22..56 becomes exit cell 57: it is redrawn with the EXIT tile and its collision block is set to 251, so walking into it runs `StepOnSpecialCell`. Every wall in 22..56 becomes an exit: plain walls (22..37), breakable walls (38..40, whose collision 252 becomes 251), trap walls (41..56), and the top and left border, which is written as wall 22.

- *Called by:* `GameLoop`
- *Calls:* `PlaySound`, `DRAWBLOC`, `PlaceCollisionObject`
- *Assigns:* `gMap`
- *Reads:* `g_CellToPixel`, `g_TilePtrByCell`

#### `TrapRemovesWalls`

`procedure TrapRemovesWalls` · [seg11.inc:84](../src/seg11.inc#L84)

Called from `StepOnSpecialCell` when a player steps on a trap tile (cells 8..10, object code 47). It plays sound 6 and scans the whole level, so every trap in the level is used up at once:
- Every trap cell 8..10 becomes floor (`SetFloorShadow`) and its collision is cleared.
- Every trap wall cell 41..56 (walls drawn with pens 5/6, which look like walls and block as 253) is removed. Its neighbour mask is `cell − 41` (1 up, 2 left, 4 down, 8 right). Each neighbour the mask names loses its link back to this cell, and is redrawn:

  | Mask bit | Neighbour | Neighbour loses |
  |---|---|---|
  | 1 | above | 4 (its down link) |
  | 2 | left | 8 (its right link) |
  | 4 | below | 1 (its up link) |
  | 8 | right | 2 (its left link) |

  The cell itself becomes shadowed floor with cleared collision. Then the floor cells whose shadow depends on it (above, above-right and right of it, when they are 0..7) get their shadow recomputed. Because each removal clears the matching bit in a neighbouring trap wall before that wall is visited, the scan never subtracts from a cell that has already become floor.

- *Called by:* `StepOnSpecialCell`
- *Calls:* `PlaySound`, `SetFloorShadow`, `PlaceCollisionObject`, `DRAWBLOC`
- *Assigns:* `gMap`
- *Reads:* `g_CellToPixel`, `g_TilePtrByCell`

#### `MagicBlast`

`procedure MagicBlast(player: integer; magic: integer)` · JT[170] · [seg11.inc:127](../src/seg11.inc#L127)

Uses a magic potion's power for `player`, with `magic` = the player's `pMagic`. It plays sound 2. It then samples each of the 15×15 cells from the top-left visible cell (`gPixelToCell[gScroll]`). That is the 14-cell view plus one extra row and column. Each sample reads the centre unit (3c+1, 3r+1), so every monster or generator overlapping the view is found exactly once.
- **Monster (32..224):** hit `magic` times. Death (type 6) is killed and the player gets +1000. Any other monster loses 1 strength, is killed below 1, and the player gets +25. The loop does not stop when the monster dies. Its slot then has `mType` 0, so each remaining hit takes the else branch: strength keeps falling, `KillMonster` runs again on the dead slot, and each hit still scores +25. A Death hit by a magic-3 player therefore gives 1000 + 25 + 25.
- **Generator (17..31), only if `magic` > 1:** `HitGenerator` is called `magic − 1` times, +10 each. The score is added even after the generator is gone.
- Finally it redraws the playfield background (`DRAWSCRE`) and resets `gIdleTimer` to 384.

Bug: `HitGenerator` gets `g_CellToPixel[col]` and `g_CellToPixel[row]` without the `and 31` used for the sample. When the view crosses the map's wrap seam, col/row reach 32..45. That gives unit coordinates of 96..135, which `HitGenerator` reads outside the collision grid. Generators past the seam are therefore not damaged, but the +10 points are still awarded.

- *Called by:* `UseMagicPotion`, `MoveShots`
- *Calls:* `PlaySound`, `KillMonster`, `HitGenerator`, `DRAWSCRE`
- *Assigns:* `gIdleTimer`, `gPlayers`
- *Reads:* `gCollision`, `gMonsters`, `gPixelToCell`, `gScroll`, `g_CellToPixel`

#### `UseMagicPotion`

`procedure UseMagicPotion(player: integer)` · [seg11.inc:162](../src/seg11.inc#L162)

Called when the magic key is down (Return for player 1, Tab for player 2). If `pPotions` > 0 it calls `MagicBlast(player, pMagic)`, erases the potion's tally mark (`ERASEITE(10, pPotions, player)`) and decrements `pPotions`.

- *Called by:* `MovePlayers`
- *Calls:* `MagicBlast`, `ERASEITE`
- *Assigns:* `gPlayers`

#### `ProbeForTarget`

`function ProbeForTarget(x: integer; y: integer; dir: SignedByte): integer` · [seg11.inc:173](../src/seg11.inc#L173)

Dead code: never called and has no jump-table entry. It reads the three probe units in direction `dir` from (`x`, `y`) in order. It returns the value of the last one that holds a monster (32..224) or generator (17..31), or 0 if none does.

- *Reads:* `gColTable`, `gCollision`, `gDirProbes`

#### `ReadControls`

`procedure ReadControls(scheme: SignedByte; player: integer; var dir: SignedByte; var fire: boolean; keys: KeyMap)` · [seg11.inc:190](../src/seg11.inc#L190)

Translates one player's control scheme into a direction mask (`dir`) and a fire flag (`fire`), using the `KeyMap` from `GetKeys`. `BitTst(@keys[n], b)` tests Mac key code 8n + 7 − b. For the keyboard schemes each key is tested in a fixed order and the last pressed key wins. `dir` is left alone if no key is pressed; the caller has set it to 0. `fire` is overwritten.

| `scheme` | Up-left / up / up-right | Left / right | Down-left / down / down-right | Fire |
|---|---|---|---|---|
| 1 | keypad 7 8 9 | keypad 4 6 | keypad 1 2 3 | keypad 5 or keypad 0 |
| 2 | Q W E | A D | Z X C | S or Space |
| 3 | U I O | J L | M , . | K or ; |
| 0 | mouse | | | mouse button |

Mouse (scheme 0): `dir` is reset to 0. dx and dy are the wrapped offsets from the player to `gMousePt`. `SHOWPOIN` has already scaled `gMousePt` into a point within ±3 units of the mouse player, so dx and dy lie in −3..3. An axis contributes a bit when its offset is at least 2 in magnitude: `gColTable[d]` in 2..47 means positive, 48..94 means negative. It also needs the 3:1 test against the other axis, which can never fail for |d| ≤ 3. In effect, the screen divides into a 3×3 grid of zones around a dead band of ±1 unit. A pressed `Button` sets `fire` to true; releasing it does not clear `fire`.

- *Called by:* `MovePlayers`
- *Reads:* `gColTable`, `gMousePt`, `gPlayers`, `gScroll`
- *Toolbox and runtime:* `BitTst`

#### `PickupItem`

`procedure PickupItem(ux: integer; uy: integer; player: integer)` · [seg11.inc:247](../src/seg11.inc#L247)

Called when a walking player's probe at unit (`ux`, `uy`) finds an item (collision value 1..16). The value is the item type. When an item is taken, it is removed from its cell: `ERASESPR` erases the sprite and `PlaceCollisionObject(…, 0)` clears the collision at the cell's top-left unit. If the item cannot be taken, it stays and blocks the player. `UpdatePlayer` does not move the player in the step that picks something up.

| Item | What | Effect |
|---|---|---|
| 1..3 | treasure | taken. Outside a treasure room +100 score; in a treasure room (`gInTreasureRoom` ≠ 0) instead `gP1Treasure`/`gP2Treasure` +1. Sound 8 |
| 4, 5, 8 | food, cider | taken. `pHealth` +100 (no cap), +100 score, sound 9 |
| 9 | poisoned cider | taken. `DamagePlayer(player, 100, 0)` (100 damage, shield ignored), then `PoisonRemovePower`. Sound `g_CellToPixel[player] + 15` = player×3 + 15, so 18 (player 1) or 21 (player 2), the "ooh". No score |
| 6 | amulet | taken. The player's invisibility timer is set (not added) to 256 frames. Sound 7. No score |
| 7 | key | only if `pKeys + pPotions < pCapacity`: `pKeys` +1, tally drawn (`DRAWITEM(7, pKeys)`), +100 score, sound 7 |
| 10 | magic potion | only if there is room (same test): `pPotions` +1, tally drawn, +100 score, sound 8 |
| 11..16 | power potions | if this power's flag `pPowers[item − 10]` is 0: the flag is set, its icon is drawn (`DRAWITEM(item, 0)`), +100 score, sound 8, and the stat changes: 11 `pShield` +1, 12 `pMagic` +1, 13 `pShotSpeed` +1, 14 `pShotPower := pShotSpeed + 1` (bug, `sic`: should be `pShotPower + 1`), 15 `pMelee` +1, 16 `pCapacity` +5. If the flag is already set and there is room, the potion is stored as an ordinary magic potion (`pPotions` +1, +100, sound 8). With no room, it is not taken |

- *Called by:* `UpdatePlayer`
- *Calls:* `ERASESPR`, `PlaceCollisionObject`, `PlaySound`, `DamagePlayer`, `PickupItem.PoisonRemovePower`, `DRAWITEM`
- *Assigns:* `gP1Treasure`, `gP2Treasure`, `gPlayers`, `g_P1InvisTimer`, `g_P2InvisTimer`
- *Reads:* `gCollision`, `gInTreasureRoom`, `gPixelToCell`, `g_CellToPixel`

#### `PickupItem.PoisonRemovePower`

`procedure PoisonRemovePower` · [seg11.inc:253](../src/seg11.inc#L253)

Meant to take away the first power-up the player owns. It walks `pPowers[1..6]`. At the first set flag it clears the flag, erases that power's icon (`ERASEITE(slot + 10, 0, player)`) and stops. The case that should undo the stat compares `slot` (1..6) with 11..16, so it never matches and the stat is never lowered. The dead branch for 14 would even have set shot power from shot speed, the same mix-up as the Bullseye bug. A side effect follows: because the flag is cleared but the stat kept, picking up another copy of that power potion raises the stat a second time.

- *Called by:* `PickupItem`
- *Calls:* `ERASEITE`
- *Assigns:* `gPlayers`

#### `TelefragMonster`

`procedure TelefragMonster(player: integer; mon: integer)` · [seg11.inc:351](../src/seg11.inc#L351)

Called by `UseTransporter` for each monster the player lands on. It credits `player` with +1000 if the monster is Death (type 6), otherwise with `mStrength × 25`. It then removes the monster with `KillMonster`.

- *Called by:* `UseTransporter`
- *Calls:* `KillMonster`
- *Assigns:* `gPlayers`
- *Reads:* `gMonsters`

#### `UseTransporter`

`procedure UseTransporter(unused1: integer; unused2: integer; player: integer)` · [seg11.inc:363](../src/seg11.inc#L363)

Called when a player walks into a transporter cell (60..62). The first two parameters are unused. It works in two parts:
1. **Find the target.** It searches the 15×15 cells from the top-left visible cell for transporter cells. For each one it computes |dx| + |dy| in units between the player and the cell, both relative to `gScroll` but not wrapped. It keeps the nearest one that is more than 6 units away, which excludes the transporter being stood on. An equal distance replaces the current best on a coin flip (`odd(Random)`). If none is found, it returns and the player just stands there.
2. **Find a landing cell.** It picks a random start direction among the 8 (`Random and 15`, rerolled until valid). It then walks the 45° rotation table `gNextDir` (up, up-left, left, down-left, down, down-right, right, up-right), beginning with the direction after the start. For each direction it looks at the neighbouring cell of the target transporter and takes the first one that is floor (0..7) and on screen (`IsOnScreen`). If any of that cell's four corner units holds a player (254/255), the whole teleport is abandoned; the next direction is not tried. Otherwise every monster on one of the four corners is telefragged (`TelefragMonster`). The player's id is then written at the new cell and the old position is cleared. `pPos` is set to the cell, sound 13 plays, and the player's stun timer (`gP1StunTimer`/`gP2StunTimer`) is set to 2, so `MovePlayers` freezes them for 2 frames. If all 8 neighbours are walls or off screen, nothing happens.

Only the map value is checked, so the player can land on a floor cell holding an item or generator. Its collision entry is then overwritten by the player's id. Because the distances are not wrapped, the choice of "nearest" is wrong when the view straddles the map seam.

- *Called by:* `StepOnSpecialCell`
- *Calls:* `IsOnScreen`, `TelefragMonster`, `PlaceCollisionObject`, `PlaySound`
- *Assigns:* `gP1StunTimer`, `gP2StunTimer`, `gPlayers`
- *Reads:* `gColTable`, `gCollision`, `gMap`, `gNextDir`, `gPixelToCell`, `gScroll`, `g_CellToPixel`, `g_DirVectors`
- *Toolbox and runtime:* `SetPt`

#### `StepOnSpecialCell`

`procedure StepOnSpecialCell(ux: integer; uy: integer; player: integer)` · [seg11.inc:422](../src/seg11.inc#L422)

Called when a walking player's probe at unit (`ux`, `uy`) hits collision value 251. It looks at the map cell under that unit:

| Map cell | Meaning | Effect |
|---|---|---|
| 57 | exit | the player starts leaving: `pState` 4, `pFrame` 3, `pDir` 9. The player is moved onto the exit cell's top-left unit (old collision cleared, new one written). Sound 1 (Exit). `gNextLevel` is left alone, so the normal next level is used |
| 58 | Exit 4 | as 57, and `gNextLevel` := 4 |
| 59 | Exit 8 | as 57, and `gNextLevel` := 8 |
| 8..10 | trap tile | `TrapRemovesWalls` (the player does not move this step) |
| 60..62 | transporter | `UseTransporter(ux, uy, player)` |
| anything else | | nothing |

- *Called by:* `UpdatePlayer`
- *Calls:* `PlaceCollisionObject`, `PlaySound`, `TrapRemovesWalls`, `UseTransporter`
- *Assigns:* `gNextLevel`, `gPlayers`
- *Reads:* `gMap`, `gPixelToCell`, `g_CellToPixel`
- *Toolbox and runtime:* `SetPt`

#### `UpdatePlayer`

`procedure UpdatePlayer(player: integer; dir: SignedByte; fire: boolean)` · [seg11.inc:446](../src/seg11.inc#L446)

Runs one step of player `player`'s state machine. `MovePlayers` calls it twice per frame. `dir` is the requested direction mask and `fire` the fire button. Each case below is one value of `pState`.

- **4, leaving by an exit:** a spin. At `pFrame` 3, each call turns `pDir` one step through `gNextDir`; after a full turn back to 9 it switches to `pFrame` 6. At `pFrame` 6 it keeps turning until `pDir` = 12. That takes 14 calls in all, which is 7 frames. Then it writes 251 back into the collision block, so the exit works again. It sets `gP1InPlay`/`gP2InPlay` to false and sets that player's invisibility timer to −1 so monsters ignore the departed player. The timer is set only if it was 0: a player who leaves while invisible keeps a positive timer that later runs out, and monsters can then target the empty spot. If neither player is still in play, it sets `gState` := `stLevelOver` (level finished).
- **3, melee:** advances `pFrame` and returns to state 1. It then probes the three units ahead in `pDir`, and the first hit decides:
  - **A monster:** if it is not Death, `MeleeHitMonster` runs and the player gets +25. If `pMelee` > 1, a second hit lands, for another +25. `gIdleTimer` := 384, and a kind-7 projectile (the hit mark) is launched at the monster's position. Death takes no damage and gives no score.
  - **A generator:** `HitGenerator`, +10, idle timer reset.
- **2, firing:** plays the shot sound (`player + 15`, so 16 or 17) and sets `pFrame` 1, `pState` 1. It fills the player's own shot slot `gShots[player]`: kind `pClass + 1`, starting 2 units ahead in `pDir` (wrapped), direction `pDir`, step 0.
- **1, walking:**
  - **Fire held:** the player turns to `dir` (if non-zero) but does not walk. If the player's shot slot is free, it goes to state 2 with `pFrame` 4. So holding fire shoots repeatedly, one shot in flight at a time.
  - **No direction:** nothing happens.
  - **Otherwise:** the move happens only if the middle probe unit is on screen (`IsOnScreen`), so a player cannot walk out of the view. `pDir` is set and `pFrame` advanced. A diagonal drops an axis blocked by a wall (253) or breakable wall (252); unlike monsters, items and others do not cause sliding. The three probes ahead are then checked in order 1..3, and the first non-empty one decides:

| Collision value | Effect |
|---|---|
| 32..224 monster | ghost (type 1): `DamagePlayer(player, str*10, str)`, the ghost dies, +10 score, sound 4, idle reset. Any other monster: `pState` := 3 (melee next call) |
| 17..31 generator | Valkyrie or Warrior (`pClass` 1 or 2): `pState` := 3. Elf and Wizard are just blocked and cannot melee generators |
| 1..16 item | `PickupItem` |
| 251 | `StepOnSpecialCell` |
| 250 key door | `OpenDoorWithKey` with the probe's cell |
| 252..255 | blocked |

  In every case above the player does not move this call. If all three probes are empty (or hold an unlisted value), `MoveActor` moves the player one unit. A diagonal reduced to 0 probes the player's own cell (254/255) and is blocked.

The `MoveActor(x, y, 0, …)` calls in states 1 and 2 have direction 0, which `MoveActor` treats as a no-op.

- *Called by:* `MovePlayers`
- *Calls:* `PlaceCollisionObject`, `MeleeHitMonster`, `LaunchProjectile`, `HitGenerator`, `PlaySound`, `MoveActor`, `IsOnScreen`, `DamagePlayer`, `KillMonster`, `PickupItem`, `StepOnSpecialCell`, `OpenDoorWithKey`
- *Assigns:* `gIdleTimer`, `gP1InPlay`, `gP2InPlay`, `gPlayers`, `gShots`, `gState`, `g_P1InvisTimer`, `g_P2InvisTimer`
- *Reads:* `gColTable`, `gCollision`, `gDirProbes`, `gMonsters`, `gNextDir`, `gPixelToCell`, `g_DirVectors`
- *Toolbox and runtime:* `SetPt`

#### `MovePlayers`

`procedure MovePlayers` · JT[169] · [seg11.inc:573](../src/seg11.inc#L573)

Called once per frame. It reads the keyboard once with `GetKeys`.
- **Magic keys:** Return (player 1, key code 36) and Tab (player 2, code 48) go through a "latch". If the latch is already true it is cleared, otherwise it takes the key's state. The latches `magic1`/`magic2` are uninitialised locals, so the latch has no memory between frames. Its starting value is whatever lies on the stack, and holding the key fires a potion on every frame where the stale byte is not exactly `true`.
- **Menu keys:** Esc (code 53) or ` (code 50) set `gState` := `stPaused`, back to the menu. The rest of the frame is still processed.
- **Controls:** each player still in play (`gP1InPlay`/`gP2InPlay`) gets its controls from `ReadControls` with `gP1Controls`/`gP2Controls`.
- **Moving a player:** a player in play whose stun timer is 0 has its sprite erased (`ERASESPR`), and then `UpdatePlayer` runs twice. Walking players therefore move 2 units (16 px) per frame, twice the monsters' maximum.
  - Between the two calls, a melee state set by the first call is cancelled (`pState` 3 → 1). The second call can set it again, so at most one melee blow resolves per frame.
  - After the calls, a walking or melee player with an odd `pFrame` (1 or 3) is stepped back by one, so only walk frames 0 and 2 are shown.
  - Then, if the latch is set, `UseMagicPotion` runs.
- **Stunned player:** a player in play with a non-zero stun timer just has the timer decremented; the player does not move, fire or use magic. Stun comes from transporters (2 frames) and stunning shots (30 frames).

- *Called by:* `GameLoop`
- *Calls:* `ReadControls`, `ERASESPR`, `UpdatePlayer`, `UseMagicPotion`
- *Assigns:* `gP1StunTimer`, `gP2StunTimer`, `gPlayers`, `gState`
- *Reads:* `gP1Controls`, `gP1InPlay`, `gP2Controls`, `gP2InPlay`
- *Toolbox and runtime:* `BitTst`, `GetKeys`

### CODE 12: game loop (`seg12.inc`)

The segment preloader, following the players with the view, generators, shots in flight, the music jingle and `GameLoop`.

#### `PreloadSegments`

`procedure PreloadSegments` · [seg12.inc:14](../src/seg12.inc#L14)

Called once by the main program before each `GameLoop` run. It calls the empty loader stubs `LOADSPRI`, `LOADBLOC`, `LOADSCRO`, `LOADSCRE`, `LoadObjectSeg`, `LoadMonsterSeg`, `LoadLevelSeg` and `LoadPlayerSeg`. Each call makes the Segment Loader read the sprite, tile, scroll, screen/HUD, object, monster, level and player segments (CODE 3..11), so play does not stop later to load them from disk.

- *Called by:* `(main program)`
- *Calls:* `LOADSPRI`, `LOADBLOC`, `LOADSCRO`, `LOADSCRE`, `LoadObjectSeg`, `LoadMonsterSeg`, `LoadLevelSeg`, `LoadPlayerSeg`

#### `ScrollToPlayers`

`procedure ScrollToPlayers` · [seg12.inc:29](../src/seg12.inc#L29)

Keeps the players on screen. It first picks the point to follow, in collision units (96x96 grid, 3 units = one 24-pixel tile). If only player 1 is in play it uses `gPlayers[1].pPos`. If only player 2 is in play it uses `gPlayers[2].pPos`. If both are in play it uses their midpoint, `(x1 + x2) div 2` and `(y1 + y2) div 2`. The midpoint ignores wrapping, so on a wrapping map two players on either side of the seam give a midpoint on the far side of the map. If neither player is in play, `pt` is left uninitialised. That does not happen during play, because `PlayerDies` and `MovePlayers` set `gState` to 1 or 4 when the last player leaves.

The point is turned into a screen-relative unit with `gColTable[pt - gScroll + 1]`, which adds one unit to reach the centre of the 3x3 body and wraps modulo 96. The playfield is 42 units wide and high. Each axis gets a step from this table:

| screen unit | step |
|---|---|
| 0..14 | -2 |
| 15..19 | -1 |
| 20..21 | 0 |
| 22..26 | +1 |
| 27..41 | +2 |
| 42..95 (off screen) | 0 |

The horizontal step is clamped so that `gScroll.h` stays in 0..57, but only when `gLeftWall` is set, meaning the map does not wrap left and right. The vertical step is always clamped to 0..57. The new `gScroll` is stored wrapped through `gColTable`. Then `Scroll(dx, dy)` shifts the offscreen playfield by the clamped steps and draws the newly exposed tiles.

- *Called by:* `GameLoop`
- *Calls:* `Scroll`
- *Assigns:* `gScroll`
- *Reads:* `gColTable`, `gLeftWall`, `gP1InPlay`, `gP2InPlay`, `gPlayers`
- *Toolbox and runtime:* `SetPt`

#### `GeneratorSpawn`

`procedure GeneratorSpawn(x: integer; y: integer; kind: integer)` · [seg12.inc:70](../src/seg12.inc#L70)

Lets a generator release a monster. `x` and `y` are the generator's map cell as `GameLoop`'s drawing loop passes it. These can be above 31 because the loop does not wrap them, so every use here masks with `and 31`. `kind` is the generator's collision id, 17..31. The procedure draws `Random and 15` until it gets one of the direction masks 1, 2, 3, 4, 6, 8, 9 or 12 (the four straight and four diagonal directions). It then looks at the neighbouring cell in that direction, `g_DirVectors[dir]`. If `IsArea2x2Free` finds the four corner units of that cell's 3x3 area empty, it calls `SpawnMonster` there.

The monster type and strength come from `gen = kind - 14`. The type is `gPixelToCell[gen]` (`gen div 3`), which gives types 1..5. The strength is `gen mod 3 + 1`.

| ids | monster type |
|---|---|
| 17..19 | 1, ghost |
| 20..22 | 2, grunt |
| 23..25 | 3, sorcerer |
| 26..28 | 4, lobber |
| 29..31 | 5, demon |

Within each group of three ids the strength runs 1, 2, 3. If the chosen cell is occupied, nothing spawns this time. The local `spare` is never used.

- *Called by:* `GameLoop`
- *Calls:* `IsArea2x2Free`, `SpawnMonster`
- *Reads:* `gPixelToCell`, `g_CellToPixel`, `g_DirVectors`

#### `StunPlayer`

`procedure StunPlayer(player: integer)` · [seg12.inc:89](../src/seg12.inc#L89)

Called by `MoveShots` when a player's shot hits the other player on a level where shots stun (`gShotsStun`). It sets `gP1StunTimer` or `gP2StunTimer` to 30 frames.

- *Called by:* `MoveShots`
- *Assigns:* `gP1StunTimer`, `gP2StunTimer`

#### `MoveShots`

`procedure MoveShots` · [seg12.inc:99](../src/seg12.inc#L99)

Moves and resolves all 16 shot slots once per frame. Slots 1 and 2 belong to players 1 and 2. In those slots, `sKind` 1..4 is the hero class + 1. Slots 3..16 are filled by `LaunchProjectile`: kind 5 is a demon's fireball, kind 6 a lobber's rock, and kind 7 is also used for the hit spark of a player's melee blow. In every slot, kind 7 means "hit: show this frame, erase and free next frame". A slot is processed when its kind is 1..7.

**Player shots (slots 1, 2).**
1. Erase the shot by redrawing, with `DRAWBLOC` into the offscreen buffer, the 2x2 map tiles under the sprite at `sPos`. As in `ERASESPR`, the row is taken from `sPos.v - 1`.
2. If the kind is 7, free the slot (kind 0).
3. Take the shot's centre unit (`sPos + 1`). If `IsOnScreen` says it is off screen, free the slot.
4. Advance `sStep` (0..3), the spin phase used to draw kind 3.
5. Step up to `pShotSpeed * 2` units along `g_DirVectors[sDir]`. Stop as soon as the kind is no longer 1..4. At each unit, act on the collision id found there:

| id | effect |
|---|---|
| 32..224 (monster) | Unless it is Death (`mType` 6), subtract `pShotPower` from `mStrength`; if that leaves less than 1, `KillMonster`. Kind becomes 7; `gIdleTimer` is reset to 384. |
| 17..31 (generator) | `HitGenerator`, called twice if `pShotPower > 1`. Kind 7; idle timer 384. |
| 8..9 (food) | Clear the item from the collision grid and erase its sprite (`ERASESPR`). Kind 7. Id 8 also queues player i's "Shot the food" speech (`QueueSpeech(i, 5)`). |
| 10..16 (potions) | Clear and erase the item, kind 7, then `MagicBlast(i, 1)`: a shot potion goes off. |
| 1..3 (treasure), 253, 250 | Kind 7: the shot stops. |
| 252 (breakable wall) | Kind 7. The map cell wears down 40 -> 39 -> 38. On the third hit (the one that finds 38), the cell becomes floor (`SetFloorShadow`), its collision is cleared, and the right, upper-right and upper neighbours are re-shaded if they are floor (map cells 0..7). |
| 254, 255 (a player) | The other player (`hit - 253`). If `gShotsStun` is set, `StunPlayer`; otherwise if `gShotsHurt` is set, `DamagePlayer(p, 20, 2)`. Kind 7, `PlaySound(3)` (Hit), idle timer 384. |
| anything else (0, 4..7, 251, ...) | The shot passes. |

The 254/255 branch first tests `sKind = 5` for `DamagePlayer(p, 10, 1)`, but that is dead code: the step loop only runs while the kind is 1..4. Afterwards `sPos` is set back from the centre unit (`- 1`).

**Monster shots (slots 3..16).** The same four-tile erase and "7 -> free" step come first.

*Lobber's rock (kind 6).* It does not use a direction. It walks toward `sTarget`, the player's position when the rock was thrown.
- `sx` is the horizontal difference. It is negated if larger than 48, a half-hearted wrap correction that fixes the sign but not the size.
- If `|sx| + |sy| < 5`, the rock lands: kind 7. If the collision id at the target unit is 254 or 255, that player takes `DamagePlayer(p, 10, 1)`, with `PlaySound(3)` and idle timer 384. The damage goes to whichever player stands there now.
- Otherwise it takes 6 one-unit steps. Each step goes horizontally with probability `distH / dist` (`distH` is the wrapped horizontal distance) and otherwise vertically, so the rock homes in along a jagged diagonal.
- `sDir` is reused as the arc frame. At a remaining distance of 5..8 it is 1, at 9..12 it is 2, at 13..16 it is 3, at 17..20 it is 4. Farther away it counts up from the launch value 1, skipping 5, until it reaches 6. So the rock rises while far away and drops as it closes in.
- The rock collides with nothing on the way.
- The landing test uses the uncorrected `sx`, so near the horizontal wrap seam a rock may never land and can overshoot.

*Kinds 1..5 (fireballs; kinds 1..4 would also be handled).*
- Take the centre unit and run the `IsOnScreen` test, which frees the slot if off screen.
- Advance `sStep`, then take 5 unit steps along `sDir`, stopping when the kind is 7.
- Monster hit (not Death): `MeleeHitMonster`.
- Generator: one `HitGenerator`.
- Food and potions (8..16): removed without speech or magic blast.
- Treasure and walls: stop the shot. Breakable walls wear down as above.
- A player: `DamagePlayer(p, 10, 1)` and `PlaySound(3)`, but the idle timer is set to 256, not 384.

The step loop tests `sKind <> 7`, not `in [1..5]`. A fireball freed by the off-screen test (kind 0) still takes its 5 steps. If it hits something there, it is revived as kind 7.

- *Called by:* `GameLoop`
- *Calls:* `DRAWBLOC`, `IsOnScreen`, `KillMonster`, `HitGenerator`, `PlaceCollisionObject`, `ERASESPR`, `QueueSpeech`, `MagicBlast`, `SetFloorShadow`, `DamagePlayer`, `StunPlayer`, `PlaySound`, `MeleeHitMonster`
- *Assigns:* `gIdleTimer`, `gMap`, `gMonsters`, `gShots`
- *Reads:* `gColTable`, `gCollision`, `gPixelToCell`, `gPlayers`, `gShotsHurt`, `gShotsStun`, `g_CellToPixel`, `g_DirVectors`, `g_TilePtrByCell`
- *Toolbox and runtime:* `SetPt`

#### `PlayBriefMusic`

`procedure PlayBriefMusic` · [seg12.inc:320](../src/seg12.inc#L320)

Plays the "Brief Music" jingle between levels and waits for it to finish.
1. Opens `Gauntlet.snds` and gets the `GSND` resource named `Brief Music`.
2. If found, locks it and points sound slot 30 at it (`gSoundBufs[30]`, `gSoundLen[30]` = handle size, `gSoundPrio[30]` = 110). Calls `PlaySound(30)`, then busy-waits until the VBL sound task has accepted the request (`gCurSound` back to 0).
3. Waits while a sound is still playing (`gCurPrio > 0`) and the mouse button is up.
4. If the loop ended because of a click, cuts the music off. It copies slot 0's buffer and length (the silence buffer) into slot 29 at priority 120, which outranks the music's 110. It requests slot 29 by writing `gCurSound := 29` directly and waits for the task to take it.
5. Releases the resource and closes the file.

If the resource is missing, it still waits on `gCurPrio` and calls `ReleaseResource(nil)`.

- *Called by:* `GameLoop`
- *Calls:* `PlaySound`
- *Assigns:* `gCurSound`, `gSoundBufs`, `gSoundLen`, `gSoundPrio`
- *Reads:* `gCurPrio`
- *Toolbox and runtime:* `CloseResFile`, `GetHandleSize`, `GetNamedResource`, `HLock`, `OpenResFile`, `ReleaseResource`

#### `RestartMouseVBL`

`procedure RestartMouseVBL` · [seg12.inc:350](../src/seg12.inc#L350)

Removes the mouse-pinning VBL task `gMouseVBL`, sets its `vblCount` to 1 and installs it again. The task code (asm/mousetask.s) does not re-arm itself. So each call makes it run once on the next tick, putting the mouse back at (h 256, v 171), the centre of the 512x342 screen. `GameLoop` calls this just before each stretch of play, so the mouse-steering player starts with a centred mouse.

- *Called by:* `GameLoop`
- *Assigns:* `gMouseVBL`
- *Toolbox and runtime:* `VInstall`, `VRemove`

#### `GameLoop`

`procedure GameLoop` · JT[185] · [seg12.inc:360](../src/seg12.inc#L360)

The game proper, called by the main program when `gState` is 0 (new game), 5 (continue or loaded game) or 6 (resurrect). These are the `gState` values that matter here:

| `gState` | name | meaning |
|---|---|---|
| 0 | `stNewGame` | new game |
| 1 | `stMenu` | no game (both players dead) |
| 2 | `stPaused` | paused by Esc or ` |
| 3 | `stPlaying` | playing |
| 4 | `stLevelOver` | level finished |
| 5 | `stResume` | continue |
| 6 | `stResurrect` | resurrect |

`GameLoop` starts with `ACTIVEEN`: hide the cursor, mask events to mouse-down, key-down and disk events, flush the queue, redraw the status panel (`SPLASHSC`). The outer loop then runs while `gState` is 4, 0, 5 or 6. Each pass sets up one stretch of play and runs frames until `gState` leaves 3.

**1. Level finished (`gState = stLevelOver`).**
- If `gCurLevel = gNextTreasureLevel`, the next room is a treasure room (`gInTreasureRoom := 1`). The test uses the level just completed, so the treasure room comes after that level.
- `gHiddenPotion`, `gShotsHurt` and `gShotsStun` are cleared. If the finished level was above 7, they are rolled again: a 1-in-4 hidden potion, then `Random and 3` = 0 gives "shots hurt", 1 gives "shots stun", 2 or 3 gives neither. With normal level order the rules therefore start at level 9.
- **Treasure room:**
  - `Tlintro` draws the intro on the window.
  - `LoadTreasureRoom` loads the room.
  - The clock starts at 30 seconds.
  - `gNextTreasureLevel := gCurLevel + 4 + (Random and 3)`, so the next treasure room comes 4..7 levels later.
  - Both treasure counts are zeroed, `gFrameCount := 1`, and `PlayBriefMusic` plays.
  - `gCurLevel` and `gNextLevel` are left alone. Unlike the normal path, `gIdleTimer` and `gDoorsOpened` are not reset, and no segments are unloaded.
- **Normal level:**
  - `DRAWSPRI` and `DRAWBLOC` are unloaded to make memory room.
  - `INTROSCR(gNextLevel)` draws "Level n" and the rules on the window.
  - `gCurLevel := gNextLevel`, then `PickNextLevel` loads the level and its segment is unloaded again.
  - `gNextLevel := gCurLevel + 1`, `gFrameCount := 1`, `gDoorsOpened := 0`, `gIdleTimer := 384`, then `PlayBriefMusic`.

**2. New game (`gState = stNewGame`).** The same segment unloads and rule clearing, then:
- `gNextLevel := 1`, `INTROSCR(1)`, `PickNextLevel(1)`.
- `gNextLevel := 2`, frame count 1, doors-opened flag 0, idle timer 384.
- `gNextTreasureLevel := 11 + (Random and 3)`, so the first treasure room follows level 11..14.
- `gInTreasureRoom := 0`, then the music.

**3. Player reset (every state but 5).** Each player who is still in the game (`pState <> 0`) gets:
- `pState := 1` (walking), which also cancels "leaving by an exit".
- `pFrame := 1` and `pDir := 4` (facing down).
- In-play flag set.
- An invisibility timer of -1 (the "gone" marker set at an exit or death) put back to 0.

For gState 6 this overrides the facing that `Resurrect` copied from the partner. Continue (5) skips setup and reset and resumes exactly where play stopped.

**4. First picture.**
1. `COPYFROM` copies the window (status panel, intro text) into the offscreen buffer.
2. `DRAWSCRE` draws all 15x15 visible tiles into it.
3. `REFRESHS` draws every visible object, monster and player.
4. `COPYTOSC` puts the result on the screen.

**5. Greetings (`gState` 0 or 6).** These run if `gP1Greet` or `gP2Greet` is set (`InitPlayerClass` sets them when a player gets its class: a new game, Resurrect).
- Player 1: queue "Welcome" + class name (`QueueSpeech(1, 1)`), start it, wait 6 ticks, feed the rest of the queue, then wait until the sound is over.
- Player 2: if player 1 was also greeted, first wait 100 ticks. Then the same, except it does not wait for the end of the sound.
- Both flags are cleared.

**6. Start play.** `gState := stPlaying`, then `RestartMouseVBL` centres the mouse. `clockTick := TickCount + 30` (the treasure clock's first tick after half a second). `frameEnd := TickCount + 30` is a dead store, overwritten at the top of the frame loop.

**7. Frame loop (while `gState = stPlaying`).** Each frame:
- `frameEnd := TickCount + 6`, so a frame lasts at least 6 ticks (at most 10 frames per second).
- Every 12th frame each in-play player loses 1 health. The call is `DamagePlayer(p, 1, 0)`: with a multiplier of 0 the shield does not help. Below 100 health, `PlaySound(14)` (CountDown) warns.
- Then scrolling, deaths, monsters, shots and players.
- Then the redraw of all sprites over the visible tiles, then clocks and timers, then the score.
- Then the wait for `frameEnd`, the copy to the screen and speech.

The step-by-step order is in section 1.5.

**8. After the frame loop.** `DRAWSCRE`, `REFRESHS` and `COPYTOSC` put a clean picture on the screen: all tiles and sprites, no shots and no pointer, with invisible players shown. This frozen picture stays behind the menu after a pause.

**9. Treasure room ended (`gState = stLevelOver` and `gInTreasureRoom`).**
- `ERASECLO` blanks the clock digits in the offscreen buffer.
- A 3-second (180-tick) deadline is set.
- `Tlafter` shows each player's bonus on the window.
- A player still in play (did not reach the exit in time) loses the in-play flag and gets nothing. Otherwise `pTreasure * 100` is added to `pScore`.
- `gInTreasureRoom := 0`, then wait until the 3 seconds are over or the button is pressed.
- The outer loop then runs again with `gState` 4. Since `gNextTreasureLevel` has moved on, the next pass loads level `gNextLevel` as usual.

**10. Leaving.** The outer loop ends when the frame loop left `gState` at 1 or 2. 1 is set by `PlayerDies` when both players are dead, game over. 2 is set by `MovePlayers` on Esc or `` ` ``, pause. Then `ACTIVEEX` restores events, font, menu bar and cursor. `GameLoop` returns to the main program with `gState` 1 or 2, so the main program unloads the game segments, stops the sound task and enters `MenuEventLoop`.

Unused locals: `name`, `unused1..3`.

**Bug: animated special floors.** The animation of special floor tiles writes `gMap[x, y]` with the unwrapped loop indices. It reads `gMap[x and 31, y and 31]`, but the loop runs to `viewCol + 14` and `viewRow + 14`, which can reach 45. When a transporter (map 60..62) or trap tile (8..10) is seen across the wrap seam, the write goes to byte `x * 32 + y` from the start of `gMap` (A5-1474). If only y is 32 or more, that is another map cell, `gMap[x+1, y-32]`, which takes the animation tile. If x is 32 or more, the write lands past the 1024-byte `gMap`: up to byte 1267 (x = 39 with y up to 19) in the unreferenced bytes at A5-450 and the level order table `gLevelOrder` (A5-446..-207), beyond that in the 206 bytes between the declared globals and A5, which hold QuickDraw's globals. The map cell meant is not updated. The tile still animates, because it is drawn from `anim`.

- *Called by:* `(main program)`
- *Calls:* `ACTIVEEN`, `Tlintro`, `LoadTreasureRoom`, `PlayBriefMusic`, `INTROSCR`, `PickNextLevel`, `COPYFROM`, `DRAWSCRE`, `REFRESHS`, `COPYTOSC`, `QueueSpeech`, `PlayQueuedSpeech`, `RestartMouseVBL`, `DamagePlayer`, `PlaySound`, `ScrollToPlayers`, `PlayerDies`, `UpdateMonsters`, `MoveShots`, `MovePlayers`, `HIDEPOIN`, `PlaceCollisionObject`, `DRAWSPRI`, `GeneratorSpawn`, `DRAWBLOC`, `SHOWPOIN`, `DRAWCLOC`, `IdleOpenDoors`, `IdleWallsToExits`, `DRAWSCOR`, `REQUESTS`, `ERASECLO`, `Tlafter`, `ACTIVEEX`
- *Assigns:* `gDoorsOpened`, `gCurLevel`, `gFrameCount`, `gHiddenPotion`, `gIdleTimer`, `gInTreasureRoom`, `gMap`, `gNextLevel`, `gNextTreasureLevel`, `gP1Greet`, `gP1InPlay`, `gP1Treasure`, `gP2Greet`, `gP2InPlay`, `gP2Treasure`, `gPlayers`, `gShotsHurt`, `gShotsStun`, `gState`, `gTreasureClock`, `g_P1InvisTimer`, `g_P2InvisTimer`
- *Reads:* `gCollision`, `gCurPrio`, `gHeroPic`, `gHeroShd`, `gMonPic`, `gMonShd`, `gMonsters`, `gObjPic`, `gObjShd`, `gPixelToCell`, `gScroll`, `gShotPic`, `gShotShd`, `gShots`, `gShowPointer`, `gSpeechNext`, `g_CellToPixel`, `g_DirRotations`, `g_TilePtrByCell`
- *Takes the address of:* `DRAWSPRI`, `DRAWBLOC`, `PickNextLevel`
- *Toolbox and runtime:* `UnloadSeg`

## 5. Assembler routines

Turbo Pascal 1.1 has no assembler. Machine code can enter a program in two ways only, and
Gauntlet uses both:

- **INLINE procedures:** `procedure X(a, b: longint); inline $48E7, $00C0, …;`. A call pushes the
  arguments left to right, as for any procedure, and then the words are emitted in place: there
  is no `JSR`, no return address and no frame. Each body therefore saves the registers it uses,
  finds its arguments just above them on the stack, and ends by popping its own arguments with
  `ADDA.L #n,SP`. One routine expanded at 49 call sites is 49 copies in the segment, which is why
  B&W CODE 4 is 26 KB.
- **`StuffHex`:** code written into a `NewPtr` block at run time from a hex string. CODE 2 builds
  the two VBL tasks this way.

The original developer surely assembled these elsewhere and pasted the words in. In the
recreation the 68000 source is in `src/asm/*.s` and `src_color/asm/*.s`: 61 routines in 11 files.

### 5.1 `tools/asm2inc.py`

In the `.inc` files every piece of machine code sits between two marker comments:

```pascal
procedure CopyTile3x24(dst, src: longint);
  { asm: tilecopy.s CopyTile3x24 begin }
  inline
    $48E7, $00C0, $226F, $0008, $206F, $000C, { movem.l a0-a1,-(sp); movea.l 8(sp),a1; ... }
    ...
  { asm: tilecopy.s CopyTile3x24 end }
```

and, for code built at run time, `{ asm: soundtask.s BuildSoundTask stuffhex(code) begin }` …
`end }`, where `code` is the Pascal expression for the destination. `asm2inc.py`:

1. assembles each `.s` file (looked up in the `asm/` folder next to the `.inc`) with
   `vasmm68k_mot -Fbin -m68000 -no-opt`, plus any options from a `; vasm-options:` line (the
   Color `sprblit.s` needs `-no-typechk`), and reads the binary and the listing;
2. cuts out a routine from its label to the next global label that is not one of its own
   (`<Routine>_xxx` labels belong to it; `.local` labels never end it);
3. for an INLINE region writes `inline` and the words, up to 10 per line and at most 110
   characters (Turbo rejects lines of about 130), each line commented with the source
   instructions it holds (`24x` for repeats). Lines break at labels, macro calls and repeat
   boundaries where possible, so one line is usually one unrolled row;
4. for a `stuffhex` region writes one `StuffHex(dest, '…' + '…' …)` call, one quoted word per
   piece; a label `<Routine>_partN` starts a further call at `Ptr(ord(dest) + offset)`, which
   keeps the split into calls the original code has;
5. replaces only the text between the markers, so the Pascal around them stays hand-written.

`tools/asm2inc.py --check` changes nothing and fails if any region differs from its `.s` file;
`tools/build_gauntlet.sh` runs it before every build. `--opt-report` lists the instructions vasm
would encode differently if it were allowed to optimise (it would shorten `movea.l #0`,
`add.l #-370`, `move.l #0` in the sound task and the `adda.l` steps, so the bytes would no
longer match).

All routines run with interrupts on and touch only the registers they save. The constants used:
the B&W offscreen buffer has 64 bytes per row (`ROWBYTES`), the Color pixmap 256.

### 5.2 Tile copies: `tilecopy.s` (CODE 3)

**B&W.** `procedure CopyTileWxH(dst, src: longint)` copies W bytes of each of H rows from a 1-bit
tile (3 bytes per row, 72 bytes) to the offscreen buffer:

```
movem.l a0-a1,-(sp)        ; stack: a0 a1 | src dst
movea.l 8(sp),a1           ; src
movea.l 12(sp),a0          ; dst
rept H:  W x move.b (a1)+,(a0)+;  adda.w #64-W,a0;  [addq.l #3-W,a1 if W < 3]
movem.l (sp)+,a0-a1
adda.l  #8,sp              ; pop dst, src
```

The nine variants are W = 1, 2, 3 (a tile clipped to one, two or three 8-pixel columns at the
left or right edge of the playfield) × H = 8, 16, 24 (clipped at the top or bottom edge). The
copies are bytewise because a tile column starts on any byte. `DRAWBLOC` (CODE 3) decides which
variant to use and with which `src` offset (section 4, CODE 3); there are 25 call sites.

**Color.** `procedure CopyTileWxH(off, src: longint; base: Ptr)`: the same nine shapes for
4-bit tiles (12 bytes per row, 288 bytes), copying W longs per row (8 pixels = 4 bytes = one
long), with the destination `base + off`:

```
movem.l d0/a0-a1,-(sp)
movea.l 12(sp),a0          ; base
movea.l 16(sp),a1          ; src
adda.l  20(sp),a0          ; + off
rept H:  W x move.l (a1)+,(a0)+;  [addq.l #12-4W,a1];  adda.l #256-4W,a0
movem.l (sp)+,d0/a0-a1
adda.l  #12,sp
```

The Color names keep the B&W meaning of W (cells, not bytes); the macro is called with bytes
(`COPYTILE 12,24` for `CopyTile3x24`). `d0` is saved and restored but not used.

### 5.3 Sprite blitters: `sprblit.s` (CODE 4)

**B&W.** `procedure SprBlitWxH(dest, image, mask: longint)`: a sprite is 32 pixels wide, 1 bit
deep, 4 bytes per line, with a separate mask of the same shape (the `…Shd` banks). For each of H
lines and W bytes:

```
move.b (a0),d0        ; screen byte
and.b  (a2)+,d0       ; clear where the mask has 0
or.b   (a1)+,d0       ; set the image's black pixels
move.b d0,(a0)+
```

that is `dest := (dest and mask) or image`. The mask is 1 outside the figure and 0 under it, so
the figure (including its white pixels) replaces the background and everything else is left
alone. After each line: `addq.l #4-W` on image and mask when W < 4 (skip the clipped bytes),
`adda.w #64-W` on dest. Register use `d0/a0-a2`, arguments at 16/20/24(sp), `adda.l #12,sp`.
Sixteen variants: W = 1..4 bytes × H = 8, 16, 24, 32 lines; 49 call sites in `DRAWSPRI`.

**Color.** `procedure SprBlitWxH(offset, image, base: longint)`: a sprite is 32 pixels at 4 bits,
16 bytes per line, and has no mask: colour 7 is transparent. For each byte (two pixels):

```
move.b (a1)+,d0
cmp.b  #$7777,d0      ; the original's immediate word is 7777 (see below)
beq.s  *+4            ; both pixels colour 7: leave the screen byte alone
move.b d0,(a0)
addq.l #1,a0
```

A byte with only one pixel of colour 7 is stored whole, so transparency works in pairs of pixels.
After each line the image skips `16-W` bytes when W < 16 (`addq.l` up to 8, `adda.l` beyond) and
the destination moves on `256-W`. Here H is a loop counter in `d1` (`subq.w #1,d1; bne.w .line`),
not an unrolled repeat, so these routines are short. Variants W = 4, 8, 12, 16 bytes
(8, 16, 24, 32 pixels) × H = 8..32.

The compare is encoded `B03C 7777`: the assembler normally writes the byte immediate as `0077`,
and the 68000 ignores the high byte. vasm only keeps `7777` with `-no-typechk`, which the file
requests in its `vasm-options` line.

### 5.4 Row shifters: `shiftrows.s` (B&W CODE 5)

`procedure ShiftRowsN(src, dst, rows: longint)` copies N bytes of each of `rows` rows from `src`
to `dst`, both with 64 bytes per row, moving forwards. `Scroll` calls them on its fast path to copy
the 336-pixel (42-byte) playfield from the screen into the offscreen buffer, shifted by the scroll
step:

| Routine | Bytes per row | Moves | Used when |
|---|---:|---|---|
| `ShiftRows42` | 42 | 10 × `move.l`, 1 × `move.w` | no horizontal step |
| `ShiftRows41` | 41 | 41 × `move.b` (the start may be odd) | a step of 1 unit (8 pixels) |
| `ShiftRows40` | 40 | 20 × `move.w` | a step of 2 units |

Registers `d0-d1/a0-a1` (`d1` unused); `rows` counts down in `d0` with `subq.l #1,d0; bne.s`.
Because source and destination are different buffers, overlap never arises.

### 5.5 Status-panel glyphs: `glyphs.s` (B&W CODE 6)

A glyph cell is 16×16 pixels, 2 bytes per line, 32 bytes.

| Routine | Arguments | Does |
|---|---|---|
| `CopyDigit` | `dst, src: longint` | copies a 32-byte glyph (a digit of `NumberMaps`) to the buffer: 16 × two `move.b` and `adda.l #62` |
| `OrGlyph` | `dst: longint; pattern: integer` | ORs one 16-bit pattern into all 16 lines of the cell: the pattern's high byte into the left byte and its low byte into the right byte (`ror.w #4` twice swaps the bytes into `d1`). The status panel uses it to blacken part or all of a cell again (`ERASECLO`, `ERASEITE`) |
| `AndGlyph` | `dst, src: longint` | ANDs a 32-byte glyph into the cell: the glyph's white (0) pixels are cut into the black panel (`DRAWITEM` puts keys, potions and power-up symbols this way) |

Each is expanded where it is used: `CopyDigit` 12 times, `OrGlyph` 7, `AndGlyph` 5.

### 5.6 The sound VBL task: `soundtask.s` (CODE 2, both builds)

The sound plays through the old Sound Driver (driver −4) with one asynchronous free-form
`_Write` that never ends: `StartSoundTask` starts it on slot 0's 746 bytes of silence, and a VBL
task keeps redirecting that request to the next buffer. Every buffer is an `FFSynthRec` (mode 0,
rate $00005500, about 7,389 samples per second) followed by the samples and, from
`LoadSoundSlot`, 370 bytes of silence (value 128).

`BuildSoundTask(table)` allocates 256 bytes, fills them with two `StuffHex` calls (the second at
`BuildSoundTask_part2`, offset 62), patches the long operand of the first instruction
(`movea.l #0,a0` at offset 2) with `table`, and returns the block as the VBL routine.
`InstallSoundTask` builds `table`, seven addresses:

| Offset | Address of | Use in the task |
|---:|---|---|
| 0 | `gSoundVBL` | reset `vblCount` |
| 4 | `gSoundPB` | the running request: `ioBuffer` (+32), `ioReqCount` (+36), `ioActCount` (+40) |
| 8 | `gCurPrio` | priority of what plays now |
| 12 | `gSoundBufs` | buffer by slot |
| 16 | `gSoundPrio` | priority by slot |
| 20 | `gSoundLen` | length by slot |
| 24 | `gCurSound` | the requested slot (0 = none) |

Each time it runs (every 2 ticks, since it sets `vblCount` back to 2) the task does:

1. `d2 := ioReqCount − 370`.
2. **If `ioActCount ≥ d2`** (the driver has reached the silent tail of the current buffer):
   chain slot `gCurSound` (0 if nothing was requested): `gCurPrio := gSoundPrio[s]`,
   `ioReqCount := gSoundLen[s]`, `ioBuffer := gSoundBufs[s]`, `ioActCount := 0`,
   `gCurSound := 0`. When nothing was requested this chains the silent slot 0 and sets
   `gCurPrio` to 0, which is how the game learns that a sound has ended.
3. **Else, if a slot is requested** (`gCurSound ≠ 0`): switch to it at once, by the same stores.
   The code compares `d2` with the requested slot's priority (`cmp.l (a1),d2; bge.s store`)
   before doing so; `d2` is a byte count in the thousands and the priority at most 150, so the
   test always passes. The real priority test is in `PlaySound`, which only records a slot whose
   priority is above both that of the pending request and `gCurPrio`.
4. **Else** (nothing requested, sound still playing): `beq.s BuildSoundTask_clear+2` branches into
   the middle of the last `movea.l 24(a0),a1` (bytes `2268 0018`). From its second word the 68000
   reads `0018 22BC` = `ori.b #$BC,(a0)+`, then `0000 0000` = `ori.b #0,d0`, then `rts`. So instead
   of clearing the request cell it ORs $BC into the top byte of the table's first entry, the
   address of `gSoundVBL`. On the Mac Plus and on a Mac II in 24-bit mode the top byte of an
   address is ignored, so the task keeps working; the cell is 0 already, so nothing is lost.

The driver reads the request it is playing through, so rewriting `ioBuffer`, `ioReqCount` and
`ioActCount` makes it continue with the new buffer without a gap. The 370 silent bytes give the
task, which runs every 2 ticks, time to chain the next buffer before the old one runs out (at
this rate 370 samples last about 3 ticks).

The Color `soundtask.s` is the same code.

### 5.7 The mouse VBL task: `mousetask.s` (CODE 2)

`MakeMouseTask` allocates 32 bytes and fills them with:

```
movea.l #MOUSEPOS,a0       ; (v << 16) | h
move.l  a0,(MTemp).w       ; $0828
move.l  a0,(RawMouse).w    ; $082C
move.l  a0,(Mouse).w       ; $0830
rts
```

which moves the mouse to h 256, v 171, the middle of a 512×342 screen (Color: h 320, v 256).
The task is installed with `vblCount` 1 and never sets it again, so it runs once per install:
`RestartMouseVBL` (`VRemove`, `vblCount := 1`, `VInstall`) is called by `GameLoop` each time
play starts or resumes, and the mouse starts centred. Mouse control then measures the mouse
against that centre (`SHOWPOIN`, `ReadControls`).

### 5.8 `GetScreenBase`: `screenbase.s` (B&W CODE 2)

`function GetScreenBase: longint; inline $2EB8, $0824;` is `move.l (ScreenBase).w,(sp)`: the
caller has reserved the 4-byte function result on the stack, and the one instruction stores the
low-memory global `ScreenBase` there. `AllocOffscreen` is its only caller.

## 6. The Color build

`src_color/` has the same layout as `src/`. It was made from the B&W source and adapted until
every segment compiled byte-identical to `Gauntlet (Color)`; [COLOR_MAP.md](COLOR_MAP.md) maps
each Color procedure to its B&W counterpart by offset and similarity. Compared token for token
(comments ignored, `tools/srcindex.py src src_color --compare`), the 188 Color procedures and
INLINE procedures (163 + 25) are:

| | Procedures |
|---|---:|
| the same as the B&W procedure of that name | 86 |
| changed | 78 (13 of them INLINE tile and sprite copies, and the main program) |
| new | 24 (12 of them INLINE sprite blitters) |
| B&W procedures with no Color counterpart | 28 |

### 6.1 What differs

| | B&W | Color |
|---|---|---|
| Machine | any Mac, 1-bit screen | a screen at 4 bits per pixel; anything else gets DLOG 3000 at start-up (then quits) and on every File menu command |
| Offscreen | 21,888-byte `BitMap` (`gOffBits`), 64 bytes per row | 87,552-byte `PixMap` of `gOffPort`, 256 bytes per row |
| Ports | the window's port | five `CGrafPort`s opened with `OpenCPort`: `gScreenPort`, `gOffPort`, `gScaleSrcPort` and `gScaleDstPort` (sprite doubling), `gGlyphPort` (status glyphs) |
| Drawing a frame | shift the playfield (`Scroll`), erase moved sprites (`ERASESPR`), draw new edges and sprites | redraw all 15×15 visible tiles every frame (`DRAWSCRE`), then the sprites; nothing is erased |
| Copy to the window | `BlockMove` to the screen when the window is at (0,0) on a 512×342 screen, else `CopyBits` | always `CopyBits` |
| Tiles | 24×24×1, 72 bytes | 24×24×4, 288 bytes; tiles 57–62 in a block of their own (`ExtraMaps`) |
| Sprites | 32×32×1 with a mask (`…ShdMaps`) | 16×16×4 in the resources (the pointer 32×32), doubled to 32×32 at load (`ExpandSprites`, `CopyBits` between the scale ports); colour 7 transparent, no masks |
| Status glyphs | INLINE `CopyDigit`, `OrGlyph`, `AndGlyph` | `CopyGlyph16`, `CopyGlyph12`, `EraseStatusGlyph` with `CopyBits` / `FillRect` |
| Palette | none | `SetScreenColors` loads `CLUT` 1001 (`gPaletteID` 1: title and menus) or `CLUT` 1000 (`gPaletteID` 0: play, set by `MenuEventLoop` when play starts) |
| Level panel | drawn by `INTROSCR` and `SPLASHSC` (PICT 9108 and the number) | `DrawLevelPanel` (PICT 9008 and the number), called by `GameLoop` before each intro and before each level's first frame |
| Graphics file | `Gauntlet.maps` | `M2Gauntlet.maps` |
| Mouse task | centres the mouse at (h 256, v 171) | at (h 320, v 256) |

Differences in behaviour, each checked in the code:

- **Idle timer:** three of the twelve places that reset `gIdleTimer` to 384 (a thirteenth, in
  `MoveShots`, sets 256) use 512 in Color, all
  in the monster AI (a ghost or Death touching a player, and a monster's melee hit), so the level
  opens up later while monsters are hitting.
- **Sounds:** `GameLoop` waits after every end of the frame loop (level done, Esc, game over)
  until `gCurSound` and `gCurPrio` are 0. HeartBeat has priority 30 instead of 60. Color never
  calls `GetSoundVol`/`SetSoundVol` (`gOldSoundVol` stays unused), calls `SysBeep(1)` at start-up,
  and fills the class-name speech slots 20 and 23 with `Magic` (priority 0) until `LoadPlayerClass`
  loads the class names into them.
- **Level file:** `OpenLevelFile` opens `Level Data` read-only with `PBOpen` and ignores the
  result; B&W uses `FSOpen` and quits to the Finder on an error.
- **Cursor:** `GameLoop` hides the cursor again in every frame in which the low-memory
  `CrsrState` ($8D0) says it is visible.
- **Mouse:** `ReadControls` stores the mouse direction in `gMouseDir`, which nothing reads.
- **Dialogs:** each dialog calls `SetScreenColors` after it opens; the game screen is put back by
  `DoUpdate` (`SetScreenColors`, `RestoreWindowImage`) instead of `RedrawWindowAndMenus`.
  `CharactersDialog` disables the in-game menu items at once, B&W after the dialog closes.
- **Segments:** fewer `UnloadSeg` calls in the main program and `GameLoop`; `PreloadSegments` no
  longer calls `LOADSCRE`.

**Globals.** Color has 82 globals in 24,908 bytes. The B&W names are kept, at new offsets
(the comment of each gives both). New: the five ports, `gPaletteID` and `gWindowRect`;
`gMouseDir`, unused in B&W, is now written. `gSaveName`, `gLevelOrder` and `gTreasureClock` moved to other places in
the order (and `gVRefNum` now follows `gWindow`), `gOffscreen`, `gScreenBase`, `gOffBits` and `gScreenBits` are gone, and `gOldSoundVol`
and `gDirectScreen` are still declared but never used. The unreferenced `x01C2` and `x5E26` are
gone; `x5198` (B&W `x509C`) and `x614C` (256 bytes) take up unreferenced space.

**B&W procedures with no Color counterpart:** `GetScreenBase`, `LoadMaps.LoadMap`,
`OpenGameWindow`, `AllocOffscreen` (replaced by `OpenColorPorts`), the twelve 1-bit `SprBlit`
variants, `Scroll` and its three row shifters, `ERASESPR`, `HIDEPOIN`, `DRAWCODE`, the three
glyph movers, `RedrawWindowAndMenus`, `DisableInGameItems`.

**Never called.** B&W: `DRAWCODE`, `DisableInGameItems`, `ProbeAhead`, `ProbeForTarget`. Color:
`ProbeAhead`, `ProbeForTarget`, `RandomBelow`, `SaveWindowImage`, `LOADSCRE`, and `DRAWNUM`
(which calls only itself).

### 6.2 Changed and new procedures

The entries below cover every Color procedure that is not token-for-token the B&W one: for a
changed procedure, what differs from the B&W version in section 4; for a new one, what it does.
The generated lines are from the Color source.

### Color main program (`src_color/Gauntlet.pas`)



#### `(main program)`

Start-up and main state machine: `LoadMenuSegments`, `StartUpGame`, `PlayTitleScreen`, `gState := stMenu`, then repeat until `gState` = `stQuit`: in states 1/2 run the menu (`MenuEventLoop`, then unload it and `StartUpGame`); in states 0/5/6 run the game (`GameLoop`) and unload the game segments afterwards; finally `ShutDownGame`. Differences from B&W:
- No `FlushEvents(everyEvent, 0)` after `PlayTitleScreen`.
- In the game branch Color calls `PreloadSegments` before `StartSoundTask` (B&W: `StartSoundTask`, `UnloadSeg(@StartUpGame)`, `PreloadSegments`). The extra `UnloadSeg(@StartUpGame)` is gone; the menu branch, which always runs first, still unloads it.
- After `GameLoop` the unload list lacks `UnloadSeg(@Scroll)` (there is no `Scroll` in Color).

- *Calls:* `LoadMenuSegments`, `StartUpGame`, `PlayTitleScreen`, `MenuEventLoop`, `PreloadSegments`, `StartSoundTask`, `GameLoop`, `StopSoundTask`, `ShutDownGame`
- *Assigns:* `gState`
- *Takes the address of:* `MenuEventLoop`, `StartUpGame`, `GameLoop`, `UpdateMonsters`, `MovePlayers`, `PickNextLevel`, `PlayerDies`, `DRAWSCRE`, `DRAWBLOC`, `DRAWSPRI`
- *Toolbox and runtime:* `UnloadSeg`

### Color CODE 2: start-up (`src_color/seg02.inc`)

Rewritten for colour: five colour ports instead of the B&W bitmap, the 16-colour check, the palette, sprites doubled from 16×16 at load time, graphics from `M2Gauntlet.maps`.

Unchanged from B&W: `LoadStartupSeg`, `BuildSoundTask`, `InstallSoundTask`, `StartSoundTask`, `StopSoundTask`, `InitConstTables`, `SetUpMenus`.

#### `LoadSoundSlot`

`procedure LoadSoundSlot(slot: integer; priority: integer; name: Str255)` · [seg02.inc:37](../src_color/seg02.inc#L37)

Same job as in B&W: loads the `GSND` resource `name` into a new pointer block of its size plus 370 bytes, fills the 370 padding bytes with 128 (silence), and records the buffer, its `priority` and its length in `gSoundBufs[slot]`, `gSoundPrio[slot]` and `gSoundLen[slot]`. The only difference is the order of the first statements: Color disposes the slot's old buffer (if `gSoundBufs[slot] <> nil`) before it calls `GetNamedResource`, where B&W fetched the resource and its size first. The result is the same.

- *Called by:* `LoadPlayerClass`, `LoadSounds`
- *Assigns:* `gSoundBufs`, `gSoundLen`, `gSoundPrio`
- *Toolbox and runtime:* `BlockMove`, `DisposPtr`, `GetHandleSize`, `GetNamedResource`, `GetPtrSize`, `HLock`, `NewPtr`, `ReleaseResource`

#### `ExpandSprites` *(new)*

`procedure ExpandSprites(src: Handle; var dest: longint; rows: integer)` · [seg02.inc:62](../src_color/seg02.inc#L62)

Color only. Turns a strip of 16x16 4‑bit sprite frames into 32x32 frames by letting QuickDraw scale it. `src` is the locked handle of a `maps` resource holding `rows` frames stacked vertically (8 bytes per line, `rows`×16 lines), `dest` the address of the target buffer (passed as a `var longint`, but only its value is used), which receives `rows` frames of 512 bytes (16 bytes per line, `rows`×32 lines).

It points `gScaleDstPort`'s pixmap at `dest` with bounds 32 × `rows`·32 and rowBytes `$8010` (the `$8000` flag marks a PixMap, 16 bytes = 32 pixels), and `gScaleSrcPort`'s pixmap at `src^` with bounds 16 × `rows`·16 and rowBytes `$8008`, setting each port's `portRect` and `visRgn` to match. One `CopyBits(srcCopy)` from the source bounds to the destination bounds doubles every pixel in both directions. Afterwards it restores `gScaleDstPort`'s previous `baseAddr` (the one `OpenCPort` gave it) as a 24x24 port (rowBytes `$800C`) and `gScaleSrcPort` to a 32x32 port (rowBytes `$8010`). `gScaleSrcPort`'s `baseAddr` is left pointing at the resource data, which the caller releases right after.

Because every byte of the result holds two copies of the same source pixel, the colour‑7 test of the sprite blitters (which works one byte at a time) stays exact. Used by `LoadMaps` for objects, shots and monsters and by `LoadPlayerClass` for the heroes.

- *Called by:* `LoadPlayerClass`, `LoadMaps`
- *Assigns:* `gScaleDstPort`, `gScaleSrcPort`
- *Toolbox and runtime:* `CopyBits`, `RectRgn`, `SetRect`

#### `LoadPlayerClass`

`procedure LoadPlayerClass(player: integer; cls: SignedByte)` · JT[38] · [seg02.inc:100](../src_color/seg02.inc#L100)

Loads the hero graphics and class sounds of `player` (1 or 2) for class `cls` (0 Elf, 1 Valkyrie, 2 Warrior, 3 Wizard). The sound half is unchanged from B&W: the weapon sound (`arrow`, `sword`, `axe`, `fireball`, priority 20) goes into slot `player + 15`, the two pain cries (priority 50) into `player*3 + 15` and `+16`, and the spoken class name (priority 150) into `player*3 + 17`, all from `Gauntlet.snds`.

The graphics half differs. Color opens `M2Gauntlet.maps` instead of `Gauntlet.maps` and loads only the picture resource (`ElfPicMaps`, `ValPicMaps`, `WarPicMaps`, `WizPicMaps`). It has no `…ShdMaps` mask. The picture is a 16x16 strip of 32 frames, which `ExpandSprites` doubles into the 16,384‑byte buffer at `gHeroPic[player][1,0]`; B&W copied 4,096 bytes of 1‑bit art and 4,096 bytes of mask with `BlockMove`. Color sprites are drawn with colour 7 as the transparent colour, so they need no mask.

- *Called by:* `InitPlayerClass`, `LoadGame`
- *Calls:* `ExpandSprites`, `LoadSoundSlot`
- *Assigns:* `gHeroPic`
- *Toolbox and runtime:* `CloseResFile`, `GetNamedResource`, `HLock`, `OpenResFile`, `ReleaseResource`

#### `SelectFloorSet`

`procedure SelectFloorSet(n: integer)` · JT[39] · [seg02.inc:148](../src_color/seg02.inc#L148)

Loads floor set `n` (`Floor0`..`Floor7`) over tiles 0..21, like B&W, with three differences. It opens `M2Gauntlet.maps`. It copies 6,336 bytes (22 tiles × 288 bytes, 24x24 at 4 bits) instead of 1,584. It then recolours the set: every 4‑bit pixel of colour 4 (low or high nibble of each byte) becomes colour `8 - n`. So one piece of art gives eight floors in colours 8 down to 1. Called by `LoadGame`. Its code is the same as `LOADFLOO`.

- *Called by:* `LoadGame`
- *Reads:* `g_TilePtrByCell`
- *Toolbox and runtime:* `BlockMove`, `CloseResFile`, `GetNamedResource`, `HLock`, `OpenResFile`, `ReleaseResource`

#### `SelectWallSet`

`procedure SelectWallSet(n: integer)` · JT[40] · [seg02.inc:185](../src_color/seg02.inc#L185)

Loads wall set `n` (`Wall0`..`Wall5`) over tiles 22..40. Compared with B&W it opens `M2Gauntlet.maps`, copies 5,472 bytes (19 tiles × 288) instead of 1,368, and recolours the set: every pixel of colour 10 becomes colour `n + 9`, which gives colours 9..14 for the six sets. Called by `LoadGame`. Its code is the same as `LOADWALL`.

- *Called by:* `LoadGame`
- *Reads:* `g_TilePtrByCell`
- *Toolbox and runtime:* `BlockMove`, `CloseResFile`, `GetNamedResource`, `HLock`, `OpenResFile`, `ReleaseResource`

#### `AlertNeedsSixteenColors` *(new)*

`procedure AlertNeedsSixteenColors` · JT[47] · [seg02.inc:220](../src_color/seg02.inc#L220)

Color only. Shows dialog 3000 (the "only runs in sixteen colours" message, `GetNewDialog(3000, nil, …)` in front of all windows), runs `ModalDialog` until item 1 (OK) is hit, and disposes the dialog. `OpenColorPorts` calls it at start‑up and then quits. `DoMenuCommand` calls it instead of carrying out any File menu item while the screen is not 4 bits deep.

- *Called by:* `OpenColorPorts`, `DoMenuCommand`
- *Toolbox and runtime:* `DisposDialog`, `GetNewDialog`, `ModalDialog`

#### `OpenColorPorts` *(new)*

`procedure OpenColorPorts` · [seg02.inc:236](../src_color/seg02.inc#L236)

Color only. It replaces B&W's `AllocOffscreen` and `OpenGameWindow` and opens the five 108‑byte colour ports with `OpenCPort`:

1. `gScreenPort` on the main screen. If its pixmap's `pixelSize` is not 4, it shows `AlertNeedsSixteenColors` and calls `ExitToShell`. Otherwise it sets the port's `pmTable` to a fresh `GetCTable(4)` (the system's standard 4‑bit table) and makes it the current port.
2. `gOffPort`, the offscreen. Its pixmap gets a new 87,552‑byte block (342 rows × 256 bytes), rowBytes `$8100` (256 bytes = 512 pixels at 4 bits) and bounds, `portRect` and `visRgn` of 512×342. B&W's offscreen was 21,888 bytes (rowBytes 64, 1 bit).
3. `gScaleSrcPort`: 32x32, rowBytes `$8010`, no buffer of its own (`ExpandSprites` points it at each resource).
4. `gScaleDstPort`: 24x24, rowBytes `$800C`.
5. `gGlyphPort`: 16x16, rowBytes `$8008`. `CopyGlyph16`, `CopyGlyph12` and `DrawTitleScreen` re‑point it.

Finally it centres the 512×342 game window on the screen the same way B&W did: left = (screen width − 512) div 2, rounded down to a multiple of 8, and top = (height − 342) div 2. It keeps the rectangle in `gWindowRect`, opens a plain (not colour) `dBoxProc` window titled "Gauntlet" with `NewWindow` in front, and sets the port to it. Because all drawing goes through `CopyBits`, there is no "direct screen" flag as in B&W.

- *Called by:* `StartUpGame`
- *Calls:* `AlertNeedsSixteenColors`
- *Assigns:* `gGlyphPort`, `gOffPort`, `gScaleDstPort`, `gScaleSrcPort`, `gScreenPort`, `gWindow`, `gWindowRect`
- *Toolbox and runtime:* `ExitToShell`, `GetCTable`, `NewPtr`, `NewWindow`, `OffsetRect`, `OpenCPort`, `RectRgn`, `SetPort`, `SetRect`

#### `InitGlobalsAndTileTable`

`procedure InitGlobalsAndTileTable` · [seg02.inc:294](../src_color/seg02.inc#L294)

Allocates the graphics buffers and fills the frame address tables, like B&W. The table logic (tiles, objects 1..31 with 23..31 reusing 20..22, shots by 7 kinds × the 8 direction masks 1,2,3,4,6,8,9,12, the pointer for masks 0 plus those 8, heroes with walk frames f0 f1 f2 f1 f0 f2 and the exit frame, monsters with 6 frames) is unchanged. The changes come from 4‑bit pixels and the missing masks:

- No `ResrvMem(79544)`.
- Sizes ×4: tiles 288 bytes instead of 72, sprite frames 512 bytes instead of 128. Blocks: symbols and digits 1,280 each, pointer 4,608, heroes 16,384 each, shots 28,672, monsters 12,288 each, objects 11,264. Frame steps are 512 per direction and 4,096 per animation frame (B&W 128 and 1,024).
- Mask (shadow) buffers are not allocated, and the hero, monster and pointer mask tables are no longer filled. The object and shot mask tables `gObjShd` and `gShotShd` are still computed, but from `gObjShd[1]` and `gShotShd[1,1]`, which nothing allocates. Their entries are offsets from an unset base. This does no harm because Color `DRAWSPRI` ignores its `mask` argument.
- The tile bank `g_TilePtrByCell[0]` holds 41 tiles (11,808 bytes): 0..21 floor, 22..40 walls, and 41..56 point at walls 22..37 as before. Tiles 57..62 now get a separate 1,728‑byte block (6 tiles, filled from `ExtraMaps` by `LoadMaps`). In B&W those six were views at bank positions 41..46 of the 47‑tile `MazeMaps` bank.
- If `MemError` is non‑zero after the allocations it beeps three times and calls `ExitToShell`, as in B&W.

- *Called by:* `StartUpGame`
- *Assigns:* `gHeroPic`, `gMonPic`, `gObjPic`, `gObjShd`, `gPointerPic`, `gShotPic`, `gShotShd`, `g_TilePtrByCell`
- *Toolbox and runtime:* `ExitToShell`, `NewPtr`, `SysBeep`

#### `LoadMaps`

`procedure LoadMaps` · [seg02.inc:385](../src_color/seg02.inc#L385)

Loads the fixed graphics from `M2Gauntlet.maps` (B&W: `Gauntlet.maps`) and was rewritten without B&W's nested `LoadMap` helper. Each resource is fetched with `GetNamedResource`, locked, used and released. The steps, in code order:

| Resource | Destination | How |
|---|---|---|
| `ExtraMaps` | tiles 57..62 | `BlockMove` 1,728 bytes |
| `ObjPicMaps` | `gObjPic[1]` | `ExpandSprites`, 22 frames |
| `ShotPicMaps` | `gShotPic[1,1]` | `ExpandSprites`, 56 frames |
| `PointerMaps` | `gPointerPic[0]` | `BlockMove` 4,608 bytes, already 32x32 |
| `SymbolMaps` | `g_TilePtrByCell[64]` | `BlockMove` 1,280 bytes |
| `NumberMaps` | `g_TilePtrByCell[63]` | `BlockMove` 1,280 bytes |
| `GhostPicMaps`, `GruntPicMaps`, `DeathPicMaps`, `DemonPicMaps`, `LobbrPicMaps`, `SorcrPicMaps` | `gMonPic[1]`, `[2]`, `[6]`, `[5]`, `[4]`, `[3]` | `ExpandSprites`, 24 frames each |

No `…ShdMaps` masks are loaded, and `MazeMaps` is not loaded at all: tiles 0..40 come only from the floor and wall set loaders.

- *Called by:* `StartUpGame`
- *Calls:* `ExpandSprites`
- *Assigns:* `gMonPic`, `gObjPic`, `gShotPic`
- *Reads:* `gPointerPic`, `g_TilePtrByCell`
- *Toolbox and runtime:* `BlockMove`, `CloseResFile`, `GetNamedResource`, `HLock`, `OpenResFile`, `ReleaseResource`

#### `LoadSounds`

`procedure LoadSounds` · [seg02.inc:443](../src_color/seg02.inc#L443)

Clears the 31 slot pointers, opens `Gauntlet.snds`, loads the slots with `LoadSoundSlot`, builds the 746‑byte silent buffer in slot 0 (all 128, with the `FFSynthRec` header mode 0 and rate `$00005500` stuffed at the start), sets `gCurPrio` to 0 and closes the file. Differences from B&W:

- It loads `Magic` (priority 0) into slots 20 and 23 first. Those are the class‑name speech slots of players 1 and 2 (`player*3 + 17`), so these are placeholders that `LoadPlayerClass` frees and replaces with "Elf", "Valkyrie" and so on.
- The load order differs (`Door`, `Key`, `Chest`, `Food` before `Magic`, `Hit`, `Ghost`). The slot numbers and priorities are the same, except `HeartBeat` (slot 15), which has priority 30 instead of 60.
- Two names are spelled with capitals: `'Is About To Die'` and `'Your Life Force Is Running Out'` (B&W: "to", "is").

- *Called by:* `StartUpGame`
- *Calls:* `LoadSoundSlot`
- *Assigns:* `gCurPrio`, `gSoundBufs`, `gSoundLen`, `gSoundPrio`
- *Toolbox and runtime:* `CloseResFile`, `GetPtrSize`, `NewPtr`, `OpenResFile`, `StuffHex`

#### `RandomBelow` *(new)*

`function RandomBelow(n: integer): integer` · [seg02.inc:622](../src_color/seg02.inc#L622)

Color only and never called: it has no jump‑table entry and no callers. Returns `abs(Random) mod n`, a number from 0 to n−1.

#### `SetScreenColors` *(new)*

`procedure SetScreenColors` · JT[41] · [seg02.inc:633](../src_color/seg02.inc#L633)

Color only. Loads `CLUT` resource `1000 + gPaletteID`, unprotects the screen's colour entries 0..15 with `ProtectEntry(i, false)`, sets all 16 from the locked resource with `SetEntries(0, 15, …)`, protects them again and releases the resource. These `CLUT` resources are 128 bytes: 16 bare `ColorSpec`s (value, red, green, blue) with no colour table header, so passing `h^` straight to `SetEntries` is correct.

`gPaletteID` is 1 on the title and menus (`StartUpGame`, `DrawTitleScreen`), which gives `CLUT 1001`. `MenuEventLoop` sets it to 0 when play starts, which gives `CLUT 1000`, the palette the game graphics are drawn for. The update handler (`DoUpdate`), the dialogs and `MenuEventLoop` in CODE 6 call it again to restore the current palette.

- *Called by:* `DrawTitleScreen`, `StartUpGame`, `ShowAboutBox`, `TreasureDialog`, `MonstersDialog`, `ControlsDialog`, `CharactersDialog`, `DiskFullDialog`, `DoUpdate`, `MenuEventLoop`
- *Reads:* `gPaletteID`
- *Toolbox and runtime:* `GetResource`, `HLock`, `ProtectEntry`, `ReleaseResource`, `SetEntries`

#### `SaveWindowImage`

`procedure SaveWindowImage` · [seg02.inc:651](../src_color/seg02.inc#L651)

`CopyBits` (srcCopy, no mask) from the game window's `portBits`/`portRect` to the offscreen. Color names the offscreen `gOffPort.portBits` and `gOffPort.portRect` where B&W used the `gOffBits` bitmap and its bounds. In the Color build this procedure is dead (no jump‑table entry, no callers): its job is done by the identical `COPYFROM` in CODE 5.

- *Reads:* `gOffPort`, `gWindow`
- *Toolbox and runtime:* `CopyBits`

#### `RestoreWindowImage`

`procedure RestoreWindowImage` · JT[42] · [seg02.inc:659](../src_color/seg02.inc#L659)

`CopyBits` (srcCopy) from the offscreen (`gOffPort.portBits`/`portRect`; B&W `gOffBits`) to the game window, clipped to the window's `visRgn`. It redraws the window from the offscreen on update events.

- *Called by:* `PlayTitleScreen`, `LoadGame`, `SaveGame`, `DoUpdate`
- *Reads:* `gOffPort`, `gWindow`
- *Toolbox and runtime:* `CopyBits`

#### `DrawTitleScreen`

`procedure DrawTitleScreen` · JT[43] · [seg02.inc:667](../src_color/seg02.inc#L667)

Rewritten for colour. B&W copied the 1‑bit `maps` resource `Title` straight into the offscreen. Color does this:

1. Sets `gPaletteID := 1` and calls `SetScreenColors` (`CLUT 1001`).
2. Gets `PICT 9005` and moves its frame to (0,0).
3. Gives `gGlyphPort` a temporary 87,552‑byte pixmap, 512×342 with rowBytes `$8100`, makes it the current port and draws the picture into it. The picture is then released.
4. `CopyBits` that pixmap into `gOffPort` (picture frame to the offscreen `portRect`; a frame of another size would be scaled).
5. Disposes the temporary block and sets `gGlyphPort` back to 16x16 with rowBytes `$8008`. Its `baseAddr` keeps pointing at the freed block until the next `CopyGlyph16`/`CopyGlyph12` sets it.
6. Sets the port to `gWindow`, erases the window's `portRect` and draws `PICT 12000` into it.

B&W instead called `SelectWindow`, reset the window's `visRgn`, filled it white and locked the PICT. Color does none of that, and it leaves the port on the window.

- *Called by:* `PlayTitleScreen`
- *Calls:* `SetScreenColors`
- *Assigns:* `gGlyphPort`, `gPaletteID`
- *Reads:* `gOffPort`, `gWindow`
- *Toolbox and runtime:* `CopyBits`, `DisposPtr`, `DrawPicture`, `EraseRect`, `GetResource`, `NewPtr`, `OffsetRect`, `RectRgn`, `ReleaseResource`, `SetPort`, `SetRect`

#### `MakeMouseTask`

`procedure MakeMouseTask` · [seg02.inc:710](../src_color/seg02.inc#L710)

Builds the same 32‑byte VBL task as B&W, which writes a fixed point into the low‑memory `MTemp`, `RawMouse` and `Mouse` every tick to pin the mouse. Only the point changed: `$01000140` (v 256, h 320) instead of `$00AB0100` (v 171, h 256). B&W used the middle of a 512×342 screen; the Color point matches the 640/512 scaling in Color `SHOWPOIN`.

- *Called by:* `StartUpGame`
- *Assigns:* `gMouseVBL`
- *Toolbox and runtime:* `NewPtr`, `StuffHex`

#### `StartUpGame`

`procedure StartUpGame` · JT[36] · [seg02.inc:743](../src_color/seg02.inc#L743)

Start‑up, mostly as in B&W, with these changes in order:

- B&W's `AllocOffscreen` and `OpenGameWindow` (called before the resource file was opened) are gone. `OpenColorPorts` runs after `OpenResFile('Gauntlet')`, `GetVol` and `SetUpMenus`. A screen that is not 16 colours ends the program there.
- `randSeed := TickCount` moves from after `LoadMaps` to after `LoadSounds`, and a `SysBeep(1)` comes just before it.
- `GetSoundVol(gOldSoundVol)` is gone.
- After `InstallSoundTask` and `MakeMouseTask` it sets `gPaletteID := 1` and calls `SetScreenColors`.
- The defaults are the same: `gState` 1, one player, classes 0 and 4, controls 0 and 4, `gShowPointer` 1, `gMousePt` (0,0), `gSaveName` 'Gaunt Save', no monsters on screen, both speech pointers 0. One oddity: `gPlayers[1].pState` and `gPlayers[2].pState` are zeroed twice (once after the control settings, again after `g_OnScreenMonsterCount`). B&W does this only once.

- *Called by:* `(main program)`
- *Calls:* `SetUpMenus`, `OpenColorPorts`, `InitGlobalsAndTileTable`, `LoadMaps`, `InitConstTables`, `LoadSounds`, `InstallSoundTask`, `MakeMouseTask`, `SetScreenColors`
- *Assigns:* `gMousePt`, `gP1Controls`, `gP2Controls`, `gPaletteID`, `gPlayers`, `gResRef`, `gSaveName`, `gShowPointer`, `gSpeechFirst`, `gSpeechNext`, `gState`, `gTwoPlayers`, `gVRefNum`, `g_OnScreenMonsterCount`
- *Toolbox and runtime:* `GetVol`, `InitCursor`, `InitDialogs`, `InitGraf`, `InitWindows`, `OpenResFile`, `SetPort`, `SetPt`, `SysBeep`, `TEInit`, `TickCount`

#### `ShutDownGame`

`procedure ShutDownGame` · JT[37] · [seg02.inc:789](../src_color/seg02.inc#L789)

Closes the application resource file (`gResRef`) and removes the sound VBL task with `VRemove`. B&W also called `SetSoundVol(gOldSoundVol)`, because it had saved the volume at start‑up. Color never touches the volume.

- *Called by:* `(main program)`
- *Reads:* `gResRef`, `gSoundVBL`
- *Toolbox and runtime:* `CloseResFile`, `VRemove`

### Color CODE 3: tile blitter (`src_color/seg03.inc`)

The same clipping logic as B&W for 4-bit tiles (section 5.2).

Unchanged from B&W: `LOADBLOC`.

#### `CopyTile3x24`, `CopyTile3x8`, `CopyTile3x16`, `CopyTile1x24`, `CopyTile1x8`, `CopyTile1x16`, `CopyTile2x24`, `CopyTile2x8`, `CopyTile2x16`

INLINE `CopyTile3x24(off: longint; src: longint; base: Ptr)` and its siblings · [seg03.inc:17](../src_color/seg03.inc#L17)–230

INLINE tile copies for 4‑bit tiles (asm/tilecopy.s). Each copies W longs (W×8 pixels) of H rows of a 24x24 tile (12 bytes per row, 288 bytes) to `base + off` in the 256‑byte‑per‑row offscreen pixmap. For W < 3 they skip the rest of each tile row. The B&W versions copied bytes of a 1‑bit tile (3 bytes per row) into a 64‑byte‑per‑row buffer and took a precomputed `dst` and `src`. The Color versions take three arguments, `(off, src, base)`, save D0/A0/A1 and pop 12 bytes.

- *Expanded in:* `DRAWBLOC`

#### `DRAWBLOC`

`procedure DRAWBLOC(x: longint; y: longint; tile: longint)` · JT[59] · [seg03.inc:271](../src_color/seg03.inc#L271)

Draws the 24x24 tile at address `tile` at map pixel position (`x`, `y`) into the colour offscreen. The structure is unchanged from B&W: `gColTable` turns the position relative to `gScroll` into a screen cell. Cells 0..39 are fully visible. 94 and 95 are clipped at the left or top, so only the last third or two thirds show; 40 and 41 are clipped at the right or bottom, so only the first two thirds or first third show. A 5×5 case statement picks the `CopyTileWxH` routine and the start offsets.

The changes are all in the addresses:
- The parameters are `longint`; B&W used `integer` x, y.
- The table index has `+ 96` added. Because the table is mod 96, the result is the same.
- The pixmap base comes from `PixMapHandle(gOffPort.portBits.baseAddr)^^.baseAddr`. `gOffPort` is a `CGrafPort` declared as a `GrafPort`, so its `portBits.baseAddr` field holds the `portPixMap` handle. B&W used `gOffscreen` directly.
- A cell row is 2,048 bytes (8 lines × 256; B&W 512), and a cell column is 4 bytes (B&W 1). Rows 40 and 41 start at 81,920 and 83,968, and columns 40 and 41 at bytes 160 and 164.
- Source offsets for clipped tiles are 96 or 192 bytes for 8 or 16 skipped lines (B&W 24 or 48), and 4 or 8 bytes for skipped columns (B&W 1 or 2).

- *Called by:* `DRAWSCRE`, `SetFloorShadow`, `IdleOpenDoors`, `IdleWallsToExits`, `TrapRemovesWalls`, `GameLoop`
- *Calls:* `CopyTile3x24`, `CopyTile3x8`, `CopyTile3x16`, `CopyTile1x24`, `CopyTile1x8`, `CopyTile1x16`, `CopyTile2x24`, `CopyTile2x8`, `CopyTile2x16`
- *Reads:* `gColTable`, `gOffPort`, `gScroll`

### Color CODE 4: sprite blitter (`src_color/seg04.inc`)

4-bit sprites with colour 7 transparent and no masks (section 5.3).

Unchanged from B&W: `LOADSPRI`.

#### `SprBlit16x32`, `SprBlit16x8`, `SprBlit16x16`, `SprBlit16x24`, `SprBlit4x32`, `SprBlit4x8`, `SprBlit4x16`, `SprBlit4x24`, `SprBlit8x32`, `SprBlit8x8`, `SprBlit8x16`, `SprBlit8x24`, `SprBlit12x32`, `SprBlit12x8`, `SprBlit12x16`, `SprBlit12x24` *(new)*

INLINE `SprBlit16x32(offset: longint; image: longint; base: longint)` and its siblings · [seg04.inc:22](../src_color/seg04.inc#L22)–494

INLINE 4‑bit sprite blitters (asm/sprblit.s). `SprBlitWxH(offset, image, base)` copies W bytes (2W pixels: 32, 24, 16 or 8) of each of H lines (32, 24, 16 or 8) of a 32x32 sprite image (16 bytes per line) to `base + offset` in the 256‑byte‑per‑row offscreen. It skips every byte equal to `$77`, so colour 7 is transparent. For W < 16 it skips the rest of each image line.

They replace B&W's `SprBlit1xH`..`SprBlit4xH`, which drew 1 to 4 bytes of a 1‑bit sprite with `dest := dest and mask or image`. The Color `SprBlit4xH` share only the name with the B&W ones: they draw an 8‑pixel‑wide sliver, where the B&W ones drew the full 32‑pixel width.

- *Expanded in:* `DRAWSPRI`

#### `DRAWSPRI`

`procedure DRAWSPRI(col: integer; row: integer; image: longint; mask: longint)` · JT[61] · [seg04.inc:535](../src_color/seg04.inc#L535)

Draws a 32x32 sprite at map position (`col`, `row`) into the colour offscreen. The case structure is the same as B&W. Columns 0..38 and rows 1..39 are fully visible, and the sprite's top line is at (row−1)×8. Columns 93, 94, 95 and rows 94, 95, 0 lie 3, 2 or 1 units off the left or top edge. Columns 39..41 and rows 40..42 are clipped at the right or bottom. The differences:

- `mask` is ignored. Transparency comes from colour 7 in the image (see the `SprBlit` entry). Callers still pass the shadow pointers.
- The `gColTable` index has no `+ 96` (B&W had one). The result is the same.
- The base is `PixMapHandle(gOffPort.portBits.baseAddr)^^.baseAddr`, as in `DRAWBLOC`. Row offsets are `(row−1) shl 11` (2,048 bytes per unit), rows 40/41/42 start at 79,872, 81,920 and 83,968, and columns step 4 bytes (39, 40, 41 at 156, 160, 164). Clipped image offsets are 128, 256 or 384 bytes (8, 16 or 24 lines) and 4, 8 or 12 bytes (8, 16 or 24 pixels).
- The B&W bug (column 93 with row 41 or 42 passing no buffer base) is gone, but a new one appeared. For columns 39, 40 and 41 with row 42 the offsets are 94,124, 94,128 and 94,132 (marked `sic`) instead of 84,124, 84,128 and 84,132. They lie past the end of the 87,552‑byte offscreen block, so a sprite in the bottom‑right corner cell writes 8 lines (about 2 KB, colour‑7 bytes skipped) into whatever follows that block in the heap, and is not drawn on screen.

- *Called by:* `SHOWPOIN`, `REFRESHS`, `GameLoop`
- *Calls:* `SprBlit16x32`, `SprBlit16x8`, `SprBlit16x16`, `SprBlit16x24`, `SprBlit4x32`, `SprBlit4x8`, `SprBlit4x16`, `SprBlit4x24`, `SprBlit8x32`, `SprBlit8x8`, `SprBlit8x16`, `SprBlit8x24`, `SprBlit12x32`, `SprBlit12x8`, `SprBlit12x16`, `SprBlit12x24`
- *Reads:* `gColTable`, `gOffPort`, `gScroll`

### Color CODE 5: screen and status panel (`src_color/seg05.inc`)

B&W CODE 5 and 6 in one segment. There is no scroller: `LOADSCRO` stays as an empty procedure. Glyphs are drawn with `CopyBits` through `gGlyphPort` instead of INLINE code.

Unchanged from B&W: `LOADSCRO`, `DRAWSCRE`, `REFRESHS`, `Showpic`, `LOADSCRE`, `ACTIVEEN`.

#### `COPYFROM`

`procedure COPYFROM` · [seg05.inc:40](../src_color/seg05.inc#L40)

Copies the game window into the offscreen with one `CopyBits` (window `portBits`/`portRect` to `gOffPort.portBits`/`portRect`, srcCopy). It is the same code as `SaveWindowImage`. B&W `COPYFROM` used a `BlockMove` of 21,888 bytes from `gScreenBase` when the window sat at the screen origin (`gDirectScreen`), and otherwise `CopyBits` into a temporary 1‑bit `BitMap` over `gOffscreen`. Color has no direct‑screen path. B&W called it after drawing into the window (intros, status panel). Color draws into the offscreen instead, so the only caller is `ACTIVEEX`.

- *Called by:* `ACTIVEEX`
- *Reads:* `gOffPort`, `gWindow`
- *Toolbox and runtime:* `CopyBits`

#### `COPYTOSC`

`procedure COPYTOSC` · JT[63] · [seg05.inc:48](../src_color/seg05.inc#L48)

Copies the whole offscreen to the game window with one `CopyBits` (`gOffPort.portBits`/`portRect` to the window's `portBits`/`portRect`, srcCopy, no mask region). It does not change the current port. B&W had the same `gDirectScreen` choice as `COPYFROM` (a `BlockMove` to `gScreenBase`, or `CopyBits` from a temporary `BitMap`). Callers: the intro screens, `SPLASHSC` and `GameLoop`.

- *Called by:* `INTROSCR`, `Tlintro`, `Tlafter`, `SPLASHSC`, `GameLoop`
- *Reads:* `gOffPort`, `gWindow`
- *Toolbox and runtime:* `CopyBits`

#### `LOADFLOO`

`procedure LOADFLOO(floorSet: integer)` · JT[64] · [seg05.inc:57](../src_color/seg05.inc#L57)

Loads floor set `floorSet` for `PickNextLevel`. Unlike the B&W `LOADFLOO` it opens and closes `M2Gauntlet.maps` itself (a file that does not exist; the resources come from the application, as in B&W). It copies 6,336 bytes (22 tiles × 288) to tile 0 and recolours pixels of colour 4 to colour `8 - floorSet`, nibble by nibble. The code is the same as `SelectFloorSet`.

- *Called by:* `PickNextLevel`
- *Reads:* `g_TilePtrByCell`
- *Toolbox and runtime:* `BlockMove`, `CloseResFile`, `GetNamedResource`, `HLock`, `OpenResFile`, `ReleaseResource`

#### `LOADWALL`

`procedure LOADWALL(wallSet: integer)` · JT[65] · [seg05.inc:90](../src_color/seg05.inc#L90)

Loads wall set `wallSet` (19 tiles, 5,472 bytes) over tiles 22..40 for `PickNextLevel`. Like `LOADFLOO`, it now opens and closes `M2Gauntlet.maps` and recolours: pixels of colour 10 become colour `wallSet + 9`. The code is the same as `SelectWallSet`.

- *Called by:* `PickNextLevel`
- *Reads:* `g_TilePtrByCell`
- *Toolbox and runtime:* `BlockMove`, `CloseResFile`, `GetNamedResource`, `HLock`, `OpenResFile`, `ReleaseResource`

#### `SHOWPOIN`

`procedure SHOWPOIN` · JT[66] · [seg05.inc:122](../src_color/seg05.inc#L122)

Draws the mouse pointer sprite near the mouse‑controlled player. The changes from B&W:

- It starts with two dead assignments (`h := gMousePt.h*5 div 78 + gScroll.h - 1`, `v := gMousePt.v*7 div 82 + gScroll.v`), which are overwritten at once.
- After `GetMouse(gMousePt)` the scaling is `h*7 div 640` and `v*7 div 512` (B&W `div 512` and `div 342`), plus the player's x/y minus 3. Player 1 is used when `gP1Controls = 0`, otherwise player 2. This fits the new mouse centre (h 320, v 256) of `MakeMouseTask`.

The result is stored in `gMousePt` and drawn with `DRAWSPRI(h, v, gPointerPic[0], gPointerShd[0])`. The mask pointer is not set up in Color and is ignored. B&W needed `HIDEPOIN` to erase the pointer afterwards; Color redraws the whole playfield every frame and has no erase.

- *Called by:* `GameLoop`
- *Calls:* `DRAWSPRI`
- *Assigns:* `gMousePt`
- *Reads:* `gP1Controls`, `gPlayers`, `gPointerPic`, `gPointerShd`, `gScroll`
- *Toolbox and runtime:* `GetMouse`, `SetPt`

#### `EraseStatusGlyph` *(new)*

`procedure EraseStatusGlyph(h: integer; v: integer; wide: boolean)` · [seg05.inc:186](../src_color/seg05.inc#L186)

Color only. Fills a status‑panel cell at (`h`, `v`) in the offscreen with black: 16×16 if `wide`, else 12×16. It sets the current port to `gOffPort` first and leaves it there. It undoes `CopyGlyph16`/`CopyGlyph12` and is used by `ERASECLO` and `ERASEITE` in place of B&W's `OrGlyph`.

- *Called by:* `ERASECLO`, `ERASEITE`
- *Reads:* `gOffPort`
- *Toolbox and runtime:* `FillRect`, `SetPort`, `SetRect`

#### `CopyGlyph16` *(new)*

`procedure CopyGlyph16(h: integer; v: integer; src: longint)` · [seg05.inc:200](../src_color/seg05.inc#L200)

Color only. Draws the 16x16 4‑bit glyph (128 bytes, 8 bytes per line) at address `src` into the offscreen at (`h`, `v`). It points `gGlyphPort`'s pixmap at `src` and does `CopyBits` (srcCopy) from (0,0,16,16) to (h, v, h+16, v+16) in `gOffPort`. It is used for digits and power‑up icons and replaces B&W's INLINE `CopyDigit` and `AndGlyph` for 16‑pixel glyphs.

- *Called by:* `DRAWNUM`, `DRAW2DIG`, `DRAW4DIG`, `DRAW6DIG`, `DRAWITEM`
- *Assigns:* `gGlyphPort`
- *Reads:* `gOffPort`
- *Toolbox and runtime:* `CopyBits`, `SetRect`

#### `CopyGlyph12` *(new)*

`procedure CopyGlyph12(h: integer; v: integer; src: longint)` · [seg05.inc:212](../src_color/seg05.inc#L212)

Color only. Like `CopyGlyph16`, but copies only the left 12 columns of the 16‑pixel‑wide glyph: source rectangle (0,0,12,16) to (h, v, h+12, v+16). It is used for the key and potion marks.

- *Called by:* `DRAWITEM`
- *Assigns:* `gGlyphPort`
- *Reads:* `gOffPort`
- *Toolbox and runtime:* `CopyBits`, `SetRect`

#### `DRAWNUM` *(new)*

`procedure DRAWNUM(h: integer; v: integer; n: longint)` · [seg05.inc:237](../src_color/seg05.inc#L237)

Color only and never called. It looks like a recursive number drawer, but it is wrong. If `n > 10` it calls itself with `n div 10` one glyph (16 pixels) to the right; otherwise it draws digit `n mod 10` from `NumberMaps` (`g_TilePtrByCell[63]`, 128 bytes per digit) with `CopyGlyph16`. So it draws only the leading digit, shifted right by one glyph for every further digit, and a recursion that stops at exactly 10 (`n` = 10, 100–109, 1000–1099, …) draws "0", because the test is `n > 10`.

- *Calls:* `DRAWNUM`, `CopyGlyph16`
- *Reads:* `g_TilePtrByCell`

#### `DRAW2DIG`

`procedure DRAW2DIG(h: integer; v: integer; value: longint)` · [seg05.inc:247](../src_color/seg05.inc#L247)

Draws `value` as two digits, 16 pixels apart with a leading zero, at pixel (`h`, `v`) in the offscreen: `value mod 10` at h+16 and `(value div 10) mod 10` at h, each with `CopyGlyph16` from `NumberMaps` (digit d at `d shl 7`). B&W took `(value, dst)` with `dst` an absolute address in the 1‑bit buffer and copied 32‑byte glyphs with the INLINE `CopyDigit`. It also took the tens digit without `mod 10`, so a value of 100 or more read past the digit table. Color reduces both digits mod 10.

- *Called by:* `DRAWCLOC`, `DrawLevelPanel`
- *Calls:* `CopyGlyph16`
- *Reads:* `g_TilePtrByCell`

#### `DRAW4DIG`

`procedure DRAW4DIG(h: integer; v: integer; value: longint)` · [seg05.inc:257](../src_color/seg05.inc#L257)

Draws `value` as four digits (leading zeros) at (`h`, `v`): ones at h+48, tens at h+32, hundreds at h+16, thousands at h, each `n mod 10` through `CopyGlyph16`. B&W took `(value, offset)` with a byte offset into `gOffscreen`, which `INTROSCR`/`SPLASHSC` passed wrongly for levels of 100 and above. Color takes pixel coordinates, so that bug cannot happen.

- *Called by:* `DRAWSCOR`, `DrawLevelPanel`
- *Calls:* `CopyGlyph16`
- *Reads:* `g_TilePtrByCell`

#### `DRAW6DIG`

`procedure DRAW6DIG(h: integer; v: integer; value: longint)` · [seg05.inc:271](../src_color/seg05.inc#L271)

Draws `value` as six digits (leading zeros), 16 pixels apart from h+80 down to h, with `CopyGlyph16`. Its argument order and coordinates change from B&W's byte offset in the same way as `DRAW4DIG`.

- *Called by:* `DRAWSCOR`
- *Calls:* `CopyGlyph16`
- *Reads:* `g_TilePtrByCell`

#### `DRAWSCOR`

`procedure DRAWSCOR` · JT[69] · [seg05.inc:290](../src_color/seg05.inc#L290)

For each active player (`pState` non‑zero) it draws the score with `DRAW6DIG` and the health with `DRAW4DIG`: player 1 at (416,128) and (448,153), player 2 at (416,253) and (448,278). These are the same screen positions as B&W's byte offsets 8244/9848 and 16244/17848 (row × 64 + column byte). Only the calls change to the new `(h, v, value)` form.

- *Called by:* `PlayerDies`, `GameLoop`
- *Calls:* `DRAW6DIG`, `DRAW4DIG`
- *Reads:* `gPlayers`

#### `DRAWCLOC`

`procedure DRAWCLOC(seconds: integer)` · JT[70] · [seg05.inc:305](../src_color/seg05.inc#L305)

Draws the treasure‑room countdown `seconds` as two digits at (408, 0), top left of the status panel, the same spot as B&W's `gOffscreen + 51`. New in Color: it returns at once if `seconds < 0`.

- *Called by:* `GameLoop`
- *Calls:* `DRAW2DIG`

#### `DrawLevelPanel` *(new)*

`procedure DrawLevelPanel(level: integer)` · JT[71] · [seg05.inc:314](../src_color/seg05.inc#L314)

Color only. Draws the level number panel at the bottom of the status panel. It sets the port to `gOffPort`, calls `ClearLevelPanel`, draws `PICT 9008` ("Level") at (384, 320) and the number at (448, 324): two digits if `level < 100`, else four. B&W drew this at the end of `INTROSCR` and `SPLASHSC` with `PICT 9108`, and passed the 4‑digit case its address wrongly. Here `GameLoop` calls it before each `INTROSCR`, and, outside a treasure room, before the first frame of every level.

- *Called by:* `GameLoop`
- *Calls:* `ClearLevelPanel`, `Showpic`, `DRAW2DIG`, `DRAW4DIG`
- *Reads:* `gOffPort`
- *Toolbox and runtime:* `SetPort`

#### `ClearLevelPanel` *(new)*

`procedure ClearLevelPanel` · JT[72] · [seg05.inc:328](../src_color/seg05.inc#L328)

Color only. Fills (336,320)–(512,342), the level panel, with black in the current port. It is called by `DrawLevelPanel`, and by `GameLoop` before the treasure‑room intro `Tlintro`. B&W did that fill inside `INTROSCR`, `Tlintro` and `SPLASHSC`.

- *Called by:* `DrawLevelPanel`, `GameLoop`
- *Toolbox and runtime:* `FillRect`, `SetRect`

#### `ERASECLO`

`procedure ERASECLO` · JT[73] · [seg05.inc:339](../src_color/seg05.inc#L339)

Blanks the two treasure‑room clock digits by calling `EraseStatusGlyph(408, 0, true)` and `EraseStatusGlyph(424, 0, true)`. B&W did the same with two `OrGlyph(…, -1)` calls on the 1‑bit buffer. `GameLoop` calls it when the treasure room ends.

- *Called by:* `GameLoop`
- *Calls:* `EraseStatusGlyph`

#### `DRAWITEM`

`procedure DRAWITEM(kind: SignedByte; n: integer; player: integer)` · JT[77] · [seg05.inc:348](../src_color/seg05.inc#L348)

Draws an inventory mark in the status panel of `player`. The panel row is 100 for player 1 and 225 for player 2. Glyphs come from `SymbolMaps` (`g_TilePtrByCell[64]`, 128 bytes per glyph):

| `kind` | Mark | Glyph | Position |
|---|---|---|---|
| 7 | key `n` | 0 (offset 0), 12 px wide | (n·12 + 324, row + 75), from the left |
| 10 | potion `n` | 2 (offset 256), 12 px wide | (512 − n·12, row + 75), from the right |
| 11..16 | power‑up kind−10 | 4..9 (`(kind−7)·128`), 16 px | (496 − (kind−11)·32, row + 3) |

B&W packed two 12‑pixel marks into each 3‑byte pair of 1‑bit glyph cells. It alternated glyphs 0/1 for keys and 3/2 for potions by `odd(n)` and ANDed them in with `AndGlyph`, and it put power‑ups at row + 10. With 4‑bit pixels every mark gets its own cell, so the odd/even split is gone.

- *Called by:* `SPLASHSC`, `PickupItem`
- *Calls:* `CopyGlyph12`, `CopyGlyph16`
- *Reads:* `g_TilePtrByCell`

#### `ERASEITE`

`procedure ERASEITE(kind: SignedByte; n: integer; player: integer)` · JT[78] · [seg05.inc:367](../src_color/seg05.inc#L367)

Removes a mark drawn by `DRAWITEM`. Same kinds and positions, blanked with `EraseStatusGlyph` (12 wide for keys and potions, 16 for power‑ups). B&W ORed the mark back to black with `OrGlyph`: the left 12 pixels (`-16`, $FFF0), the right 12 (`$0FFF`), or the whole cell for power‑ups (`-1`).

- *Called by:* `OpenDoorWithKey`, `UseMagicPotion`, `PickupItem.PoisonRemovePower`
- *Calls:* `EraseStatusGlyph`

#### `INTROSCR`

`procedure INTROSCR(level: integer)` · JT[74] · [seg05.inc:395](../src_color/seg05.inc#L395)

Level intro, same text and layout as B&W: "Level n" in the London font at size 36 at (80,120). At size 18 come "Find the Hidden Potion" (60,180) and, with two players, "Shots Now Hurt/Stun Other Players" at (20,210), or (20,180) when there is no hidden potion. All on a white 336×336 playfield; then the font goes back to 0/12.

Color changes: it first sets the port to `gOffPort`, so it draws into the offscreen (it ends with `COPYTOSC`, as in B&W). B&W drew in the window, then blacked out the level panel, drew `PICT 9108`, called `COPYFROM` and drew the level number with the `DRAW4DIG` address bug. All of that panel work is gone: `GameLoop` calls `DrawLevelPanel` first.

- *Called by:* `GameLoop`
- *Calls:* `COPYTOSC`
- *Reads:* `gHiddenPotion`, `gOffPort`, `gShotsHurt`, `gShotsStun`, `gTwoPlayers`
- *Toolbox and runtime:* `DrawString`, `FillRect`, `GetFNum`, `MoveTo`, `NumToString`, `SetPort`, `SetRect`, `TextFont`, `TextSize`

#### `Tlintro`

`procedure Tlintro` · JT[75] · [seg05.inc:438](../src_color/seg05.inc#L438)

Treasure‑room intro: "Treasure" (80,100) and "Level" (120,160) at size 36, and the same rule lines as `INTROSCR` 40 pixels lower (y 220/250). Like `INTROSCR`, Color sets the port to `gOffPort` first and ends with `COPYTOSC`. It no longer blacks out the level panel (`GameLoop` calls `ClearLevelPanel`) and no longer calls `COPYFROM`.

- *Called by:* `GameLoop`
- *Calls:* `COPYTOSC`
- *Reads:* `gHiddenPotion`, `gOffPort`, `gShotsHurt`, `gShotsStun`, `gTwoPlayers`
- *Toolbox and runtime:* `DrawString`, `FillRect`, `GetFNum`, `MoveTo`, `SetPort`, `SetRect`, `TextFont`, `TextSize`

#### `Tlafter`

`procedure Tlafter` · JT[76] · [seg05.inc:484](../src_color/seg05.inc#L484)

Treasure‑room result: for each active player it shows "Player One/Two Bonus: n x100=total", or "… - No Bonus" if that player was still in play when the room ended, at (20,100) and (20,160), size 18, on a white playfield. Color draws into `gOffPort` and ends with `COPYTOSC`. B&W also blacked out the clock area (336,0)–(512,20) here and ended with `COPYFROM`; Color clears the clock separately with `ERASECLO`.

- *Called by:* `GameLoop`
- *Calls:* `COPYTOSC`
- *Reads:* `gOffPort`, `gP1InPlay`, `gP1Treasure`, `gP2InPlay`, `gP2Treasure`, `gPlayers`
- *Toolbox and runtime:* `DrawString`, `FillRect`, `GetFNum`, `MoveTo`, `NumToString`, `SetPort`, `SetRect`, `TextFont`, `TextSize`

#### `SPLASHSC`

`procedure SPLASHSC` · [seg05.inc:522](../src_color/seg05.inc#L522)

Redraws the whole status panel, rewritten for colour. In code order:

1. Sets the port to `gOffPort` and fills the whole 512×342 `portRect` black, playfield included.
2. Draws the header `PICT 9004` at (336,20).
3. For each active player: the class picture `9000 + pClass` at (336,80) or (336,205), and the labels `PICT 9006` and `9007` at y 125/150 or 250/275. Then one `DRAWITEM` per key (kind 7), per potion (kind 10) and per power‑up held (`pPowers[1..6]`, kinds 11..16).
4. Shows the result with `COPYTOSC`.

B&W drew `PICT 9104/9100+class/9106/9107` straight into the window, with the class picture at x 352 and y 85/210. It called `COPYFROM` and `COPYTOSC` around each player's marks, drew the level panel itself and ended with `COPYFROM`. In Color the level panel is left to `DrawLevelPanel`. Called by `ACTIVEEN`.

- *Called by:* `ACTIVEEN`
- *Calls:* `Showpic`, `DRAWITEM`, `COPYTOSC`
- *Reads:* `gOffPort`, `gPlayers`
- *Toolbox and runtime:* `FillRect`, `SetPort`

#### `ACTIVEEX`

`procedure ACTIVEEX` · JT[80] · [seg05.inc:572](../src_color/seg05.inc#L572)

Leaves play mode. Color first calls `COPYFROM`, which saves the window into the offscreen so that update events during the menus can restore it with `RestoreWindowImage`. Then come `ShowCursor` and a `FlushEvents(everyEvent, 0)` that B&W does not have. After that it continues as in B&W: `SetEventMask(-1)`, `TextFont(0)`, `DrawMenuBar`, and `ShowCursor` repeated while the low‑memory cursor level at `$8D0` (`CrsrState`) is negative.

- *Called by:* `GameLoop`
- *Calls:* `COPYFROM`
- *Toolbox and runtime:* `DrawMenuBar`, `FlushEvents`, `SetEventMask`, `ShowCursor`, `TextFont`

#### `REQUESTS`

`procedure REQUESTS` · JT[81] · [seg05.inc:590](../src_color/seg05.inc#L590)

Shows the finished frame at the end of each pass of `GameLoop`. It sets the current port to `gOffPort` and copies the offscreen to the window with the same `CopyBits` as `COPYTOSC`. B&W's version just called `COPYTOSC`. Because the port stays on `gOffPort`, the next frame's drawing calls that use the current port (`ClearLevelPanel`, text) go to the offscreen.

- *Called by:* `GameLoop`
- *Reads:* `gOffPort`, `gWindow`
- *Toolbox and runtime:* `CopyBits`, `SetPort`

### Color CODE 6: menus, dialogs and games (`src_color/seg06.inc`)

B&W CODE 7. `RedrawWindowAndMenus` and `DisableInGameItems` are gone; the dialogs set the palette after they open.

Unchanged from B&W: `LoadMenuSegments`, `CloseDeskAccessories`, `SetNthCtlValue`, `HiliteNthCtl`, `NumberControls`, `ControlsDialog.ShowControlChoices`, `CharactersDialog.ShowCharacterChoices`, `SwapLevelOrder`, `InitPlayerClass`, `PlaceCollisionWrapped`, `CollisionSpotFree`, `RemoveMonster`, `SnapPlayerToCell`, `Resurrect`, `InitNewGame`, `LoadGame.ReadSaveBlock`, `SaveGame.WriteSaveBlock`, `DoKeyDown`, `DoActivate`.

#### `ShowAboutBox`

`procedure ShowAboutBox` · [seg06.inc:81](../src_color/seg06.inc#L81)

Apple menu "About": opens dialog 1001, plays the "Apprentice" tune from `Gauntlet.snds` (slot 30, priority 100) and alternates PICT 5004 and 5003 in the dialog until the mouse button is pressed, then fades out through slot 29 (slot 0's silence, priority 110). Differences from B&W: right after `GetNewDialog` it calls `SetScreenColors`, so the dialog is shown in the current CLUT. At the end B&W stops the sound task before releasing the resources and does `SetPort(gWindow)`; Color does `SetPort(thePort)`, which is a no-op because the current port is still the dialog, disposes the dialog and only then calls `StopSoundTask` (the last statement). The window port is not restored.

- *Called by:* `DoMenuCommand`
- *Calls:* `SetScreenColors`, `StartSoundTask`, `StopSoundTask`
- *Assigns:* `gCurSound`, `gSoundBufs`, `gSoundLen`, `gSoundPrio`
- *Reads:* `gCurPrio`
- *Toolbox and runtime:* `CloseResFile`, `DisposDialog`, `DrawPicture`, `GetHandleSize`, `GetNamedResource`, `GetNewDialog`, `GetResource`, `HLock`, `OpenResFile`, `ReleaseResource`, `SetPort`, `TickCount`

#### `PlayTitleScreen`

`procedure PlayTitleScreen` · JT[94] · [seg06.inc:142](../src_color/seg06.inc#L142)

Opening screen: draws the title (`DrawTitleScreen`), plays "Music" (or "Brief Music" if that is missing) and copies 4×4 squares of the offscreen to the window, stepping by (172, 104) and wrapping at 512/348, until the button is pressed; then fades the sound out and copies the whole offscreen to the window. Differences from B&W:
- `HideCursor` is the first statement (before `DrawTitleScreen`); B&W hid the cursor only after the music started.
- The `CopyBits` source is `gOffPort.portBits` (the Color offscreen port) instead of B&W's `gOffBits` bitmap.
- After `RestoreWindowImage` B&W redrew the menu bar (`DrawMenuBar`) and saved the window back into the offscreen (`SaveWindowImage`); Color does neither.
- `StopSoundTask` moved from before `ReleaseResource` to the very end, after `ShowCursor`.
- The local frame is laid out differently (280- and 6-byte unused arrays around `refNum` and `r`).

- *Called by:* `DoMenuCommand`, `(main program)`
- *Calls:* `DrawTitleScreen`, `StartSoundTask`, `RestoreWindowImage`, `StopSoundTask`
- *Assigns:* `gCurSound`, `gSoundBufs`, `gSoundLen`, `gSoundPrio`
- *Reads:* `gCurPrio`, `gOffPort`, `gWindow`
- *Toolbox and runtime:* `CloseResFile`, `CopyBits`, `GetHandleSize`, `GetNamedResource`, `HLock`, `HideCursor`, `OffsetRect`, `OpenResFile`, `ReleaseResource`, `SetRect`, `ShowCursor`

#### `TreasureDialog`

`procedure TreasureDialog` · [seg06.inc:189](../src_color/seg06.inc#L189)

Shows help dialog 1005 with `ModalDialog` until item 1 (OK). The only change is a `SetScreenColors` call right after `GetNewDialog`.

- *Called by:* `MonstersDialog`, `DoMenuCommand`
- *Calls:* `SetScreenColors`
- *Toolbox and runtime:* `DisposDialog`, `GetNewDialog`, `ModalDialog`

#### `MonstersDialog`

`procedure MonstersDialog` · [seg06.inc:204](../src_color/seg06.inc#L204)

Help dialog 1004 (Options > Monsters): button 1 Done, 2 Next (goes on to `TreasureDialog`). Differences from B&W: `SetScreenColors` after `GetNewDialog`, and an extra `SetPort(dlg)` before `DrawDialog` (B&W drew without setting the port first; both still set it again before the event loop). On exit B&W did `SetPort(gWindow)` and, for Done, called `RedrawWindowAndMenus` (restore window image and menu bar); Color just disposes the dialog and calls `TreasureDialog` if the choice was not 1. The window is redrawn by the update event that `DoUpdate` handles; `RedrawWindowAndMenus` does not exist in Color.

- *Called by:* `ControlsDialog`, `DoMenuCommand`
- *Calls:* `SetScreenColors`, `NumberControls`, `HiliteNthCtl`, `TreasureDialog`
- *Toolbox and runtime:* `DisposDialog`, `DrawDialog`, `FindControl`, `FlushEvents`, `GetCRefCon`, `GetNewDialog`, `GetNextEvent`, `GlobalToLocal`, `SetPort`, `WindowPeek`

#### `ControlsDialog`

`procedure ControlsDialog` · [seg06.inc:257](../src_color/seg06.inc#L257)

Help/setup dialog 1002 (Options > Controls): buttons 5–8 choose player 1's scheme, 1–4 player 2's (the two must differ, else `SysBeep`), 9 Next (goes on to `MonstersDialog`), 10 Done. Differences from B&W: `SetScreenColors` after `GetNewDialog`; no `SetPort(gWindow)` before `DisposDialog`; Done (10) no longer calls `RedrawWindowAndMenus` (the update event repaints the window), so the ending is just `if choice <> 10 then MonstersDialog`.

- *Called by:* `CharactersDialog`, `DoMenuCommand`
- *Calls:* `SetScreenColors`, `NumberControls`, `ControlsDialog.ShowControlChoices`, `HiliteNthCtl`, `MonstersDialog`
- *Assigns:* `gP1Controls`, `gP2Controls`
- *Reads:* `gTwoPlayers`
- *Toolbox and runtime:* `DisposDialog`, `DrawDialog`, `FindControl`, `FlushEvents`, `GetCRefCon`, `GetNewDialog`, `GetNextEvent`, `GlobalToLocal`, `SetPort`, `SysBeep`, `WindowPeek`

#### `CharactersDialog`

`procedure CharactersDialog` · [seg06.inc:341](../src_color/seg06.inc#L341)

Player dialog 1003 (Options > Characters): 1/2 one or two players, 3–6 player 1's class, 7–10 player 2's class, 11 Next (on to `ControlsDialog`), 12 Done. Differences from B&W:
- `SetScreenColors` after `GetNewDialog`.
- B&W kept a local `changed` flag and, after the dialog chain (including `ControlsDialog` and the dialogs behind it) had returned, disabled File menu items 1 (Resume), 2 (Resurrect) and 6 (Save). Color has no flag and disables the three items at once, at the same two points: when button 1 switches from two players to one, and after any class click (3–6 or 7–10) for a player whose `pState` is not 0. In Color the check comes after `ShowCharacterChoices`; in B&W it came before. The end result is the same; neither button undoes a change in either build.
- Button 2's test `not boolean(gTwoPlayers) and (gState = stPaused)` lost its redundant first half (it sits inside `if not boolean(gTwoPlayers)` anyway): `if gState = stPaused then EnableItem(GetMHandle(2), 2)`.
- `SetPort(gWindow)` before `DisposDialog` became `SetPort(thePort)`, a no-op.

- *Called by:* `DoMenuCommand`
- *Calls:* `SetScreenColors`, `NumberControls`, `CharactersDialog.ShowCharacterChoices`, `HiliteNthCtl`, `ControlsDialog`
- *Assigns:* `gPlayers`, `gTwoPlayers`
- *Reads:* `gState`
- *Toolbox and runtime:* `DisableItem`, `DisposDialog`, `DrawDialog`, `EnableItem`, `FindControl`, `FlushEvents`, `GetCRefCon`, `GetMHandle`, `GetNewDialog`, `GetNextEvent`, `GlobalToLocal`, `SetPort`, `SysBeep`, `WindowPeek`

#### `PlaceBesidePartner`

`procedure PlaceBesidePartner(player: integer)` · [seg06.inc:563](../src_color/seg06.inc#L563)

Puts a resurrected player on the first free spot (checked with `CollisionSpotFree`) one tile (3 units) away from the partner, trying directions in `gNextDir` order from 3, and kills any monster under the new 2×2 spot with `RemoveMonster`. The only difference from B&W is the order of statements: `dir := 3` comes before reading the partner's x/y instead of after. The behaviour is identical.

- *Called by:* `Resurrect`
- *Calls:* `CollisionSpotFree`, `RemoveMonster`, `PlaceCollisionWrapped`
- *Assigns:* `gPlayers`
- *Reads:* `gColTable`, `gCollision`, `gNextDir`, `g_DirVectors`
- *Toolbox and runtime:* `SetPt`

#### `LoadGame`

`procedure LoadGame` · [seg06.inc:656](../src_color/seg06.inc#L656)

File > Load Game: `SFGetFile` for type `GNSG`, then 29 blocks of game state are read with `ReadSaveBlock`, the player classes reloaded, `gState` set to 5 and menu items enabled (see the B&W description). Differences from B&W: right after `SFGetFile` returns, Color calls `RestoreWindowImage` to repaint the window from the offscreen where the Standard File dialog was, before testing `reply.good`. One unused integer local is gone. The `not err in [0]` bug (only catches −1) is the same.

- *Called by:* `DoMenuCommand`
- *Calls:* `CloseDeskAccessories`, `RestoreWindowImage`, `LoadGame.ReadSaveBlock`, `LoadPlayerClass`, `SelectFloorSet`, `SelectWallSet`
- *Assigns:* `gCollision`, `gDoorsOpened`, `gCurLevel`, `gFrameCount`, `gHiddenPotion`, `gIdleTimer`, `gInTreasureRoom`, `gLeftWall`, `gLevelOrder`, `gMap`, `gMonsters`, `gNextLevel`, `gNextTreasureLevel`, `gP1Controls`, `gP1Greet`, `gP1InPlay`, `gP1StunTimer`, `gP1Treasure`, `gP2Controls`, `gP2Greet`, `gP2InPlay`, `gP2StunTimer`, `gP2Treasure`, `gPlayers`, `gSaveName`, `gScroll`, `gShots`, `gShotsHurt`, `gShotsStun`, `gShowPointer`, `gState`, `gTopWall`, `g_P1InvisTimer`, `g_P2InvisTimer`
- *Reads:* `gTwoPlayers`
- *Toolbox and runtime:* `EnableItem`, `FSClose`, `FSOpen`, `GetMHandle`, `SFGetFile`, `SetFPos`, `SysBeep`

#### `DiskFullDialog`

`procedure DiskFullDialog` · [seg06.inc:749](../src_color/seg06.inc#L749)

Shows dialog 5000 (disk full) and waits for the mouse button. Color adds `SetScreenColors` after `GetNewDialog` and drops B&W's `SetPort(gWindow)` before `DisposDialog`.

- *Called by:* `SaveGame`
- *Calls:* `SetScreenColors`
- *Toolbox and runtime:* `DisposDialog`, `DrawDialog`, `GetNewDialog`, `SetPort`

#### `SaveGame`

`procedure SaveGame` · [seg06.inc:764](../src_color/seg06.inc#L764)

File > Save Game: `SFPutFile`, a 14,000-byte free-space check (`DiskFullDialog` if less), delete/create/open the `GNSG` file (creator `IRON`) and write the 29 blocks. Differences from B&W: `RestoreWindowImage` right after `SFPutFile` returns (before the `reply.good` test), and the locals are ordered differently (`err` declared before the unused `Str255`, one unused integer dropped). The logic is the same.

- *Called by:* `DoMenuCommand`
- *Calls:* `RestoreWindowImage`, `DiskFullDialog`, `SaveGame.WriteSaveBlock`
- *Assigns:* `gSaveName`
- *Reads:* `gCollision`, `gDoorsOpened`, `gCurLevel`, `gFrameCount`, `gHiddenPotion`, `gIdleTimer`, `gInTreasureRoom`, `gLeftWall`, `gLevelOrder`, `gMap`, `gMonsters`, `gNextLevel`, `gNextTreasureLevel`, `gP1Controls`, `gP1InPlay`, `gP1StunTimer`, `gP1Treasure`, `gP2Controls`, `gP2InPlay`, `gP2StunTimer`, `gP2Treasure`, `gPlayers`, `gScroll`, `gShots`, `gShotsHurt`, `gShotsStun`, `gTopWall`, `gVRefNum`, `g_P1InvisTimer`, `g_P2InvisTimer`
- *Toolbox and runtime:* `Create`, `FSClose`, `FSDelete`, `FSOpen`, `GetVInfo`, `SFPutFile`, `SetFPos`, `SetVol`, `SysBeep`

#### `DoMenuCommand`

`procedure DoMenuCommand(choice: longint)` · [seg06.inc:854](../src_color/seg06.inc#L854)

Carries out a menu choice. The only difference from B&W is a guard on the whole File menu (menu 2): if the screen port's `pixelSize` is not 4, it shows `AlertNeedsSixteenColors` (DLOG 3000) instead of carrying out any File item. Resume, Resurrect, New, Load, Save and Quit are all blocked, so on a screen not set to 16 colours the game cannot even be quit from the File menu. The Apple and Options menus work as in B&W.

- *Called by:* `DoKeyDown`, `DoMouseDown`
- *Calls:* `ShowAboutBox`, `PlayTitleScreen`, `AlertNeedsSixteenColors`, `Resurrect`, `InitNewGame`, `LoadGame`, `SaveGame`, `CharactersDialog`, `ControlsDialog`, `MonstersDialog`, `TreasureDialog`
- *Assigns:* `gState`
- *Reads:* `gScreenPort`
- *Toolbox and runtime:* `FlushEvents`, `GetItem`, `GetMHandle`, `HiWord`, `HiliteMenu`, `LoWord`, `OpenDeskAcc`

#### `DoMouseDown`

`procedure DoMouseDown(ev: EventRecord)` · [seg06.inc:908](../src_color/seg06.inc#L908)

Mouse down in menu mode: menu bar → `DoMenuCommand(MenuSelect)`, system window → `SystemClick`, drag region → `DragWindow`. The only difference: the drag limit rectangle is `gScreenPort.portRect` (the full colour screen port) instead of B&W's `thePort^.portRect` (the current port, normally the game window).

- *Called by:* `MenuEventLoop`
- *Calls:* `DoMenuCommand`
- *Reads:* `gScreenPort`
- *Toolbox and runtime:* `DragWindow`, `FindWindow`, `MenuSelect`, `SystemClick`

#### `DoUpdate`

`procedure DoUpdate(ev: EventRecord)` · [seg06.inc:926](../src_color/seg06.inc#L926)

Update event for the game window: saves the port, sets it to the window, and between `BeginUpdate` and `EndUpdate` repaints it from the offscreen, then restores the port and sets the arrow cursor. B&W did the repaint with its own `CopyBits(gOffBits, …, visRgn)`. Color first re-applies the palette with `SetScreenColors`, then calls `RestoreWindowImage` (the same copy, from `gOffPort`). Because the help dialogs no longer redraw the window themselves, this is what repaints it after a dialog closes in Color.

- *Called by:* `MenuEventLoop`
- *Calls:* `SetScreenColors`, `RestoreWindowImage`
- *Reads:* `gWindow`
- *Toolbox and runtime:* `BeginUpdate`, `EndUpdate`, `GetPort`, `SetCursor`, `SetPort`

#### `MenuEventLoop`

`procedure MenuEventLoop` · JT[93] · [seg06.inc:958](../src_color/seg06.inc#L958)

Menu-mode event loop while `gState` is 1 or 2 (`SystemTask`, then mouse-down, key-down, activate and update events). The loop is the same as B&W; the code after it differs:
- B&W set the port to `gWindow` and forced the window's `visRgn` to its whole `portRect` (`RectRgn`) before filling the window black. Color does neither: `FillRect(gWindow^.portRect, black)` draws in whatever port is current.
- Color then replaces the screen port pixmap's colour table with the system default for its depth (`pmTable := GetCTable(pixelSize)`, which does not dispose the old handle), sets `gPaletteID` to 0 and calls `SetScreenColors`, which loads `CLUT` 1000, the in-game palette. (Start-up and `DrawTitleScreen` set `gPaletteID` 1, `CLUT` 1001.)
- The unused local array is 134 bytes instead of 130.

- *Called by:* `(main program)`
- *Calls:* `DoMouseDown`, `DoKeyDown`, `DoActivate`, `DoUpdate`, `CloseDeskAccessories`, `SetScreenColors`
- *Assigns:* `gPaletteID`, `gScreenPort`
- *Reads:* `gState`, `gWindow`
- *Toolbox and runtime:* `FillRect`, `GetCTable`, `GetNextEvent`, `SelectWindow`, `SystemTask`

### Color CODE 7: objects and actors (`src_color/seg07.inc`)

B&W CODE 8 without the sprite erasing.

Unchanged from B&W: `LoadObjectSeg`, `IsArea2x2Free`, `PlaceCollisionObject`, `MoveActor`, `PlayerDies`, `DamagePlayer`, `LaunchProjectile`, `IsOnScreen`, `CombineHits`, `ProbeAhead`, `SetFloorShadow`, `HitGenerator`, `MeleeHitMonster`, `SpawnMonster`, `PlaySound`, `QueueSpeech`.

#### `MarkPlayerCell`

`procedure MarkPlayerCell(p: integer; id: integer)` · [seg07.inc:161](../src_color/seg07.inc#L161)

Snaps player p to the 3×3 cell under him, kills monsters in the four corner units of that spot (`KillMonster`) and writes `id` into the collision grid. The only difference: B&W erased the player's sprite at its old position with `ERASESPR` before moving; Color has no sprite eraser (the whole view is redrawn each frame).

- *Called by:* `PlayerDies`
- *Calls:* `PlaceCollisionObject`, `KillMonster`
- *Assigns:* `gPlayers`
- *Reads:* `gColTable`, `gCollision`, `gPixelToCell`, `g_CellToPixel`
- *Toolbox and runtime:* `SetPt`

#### `RemoveObject`

`procedure RemoveObject(x: integer; y: integer)` · JT[134] · [seg07.inc:302](../src_color/seg07.inc#L302)

Clears the object at unit (x, y) from the collision grid (`PlaceCollisionObject(x, y, 0)`). B&W also erased the sprite with `ERASESPR` first; Color only clears the grid.

- *Called by:* `HitGenerator`
- *Calls:* `PlaceCollisionObject`

#### `KillMonster`

`procedure KillMonster(m: integer)` · JT[136] · [seg07.inc:324](../src_color/seg07.inc#L324)

Frees monster slot m: clears its 3×3 collision block at (mX, mY) and sets `mType` to 0. B&W called `ERASESPR(mX, mY)` first; Color does not.

- *Called by:* `MarkPlayerCell`, `MeleeHitMonster`, `MonsterStepChase`, `MagicBlast`, `TelefragMonster`, `UpdatePlayer`, `MoveShots`
- *Calls:* `PlaceCollisionObject`
- *Assigns:* `gMonsters`

#### `PlayQueuedSpeech`

`procedure PlayQueuedSpeech` · JT[140] · [seg07.inc:395](../src_color/seg07.inc#L395)

Plays queued speech: the first part (`gSpeechFirst`) at once, the second (`gSpeechNext`) once nothing of priority 150 is playing. The code is the B&W code; only the unused local array shrank from 10 to 6 bytes, which changes the stack frame.

- *Called by:* `GameLoop`
- *Calls:* `PlaySound`
- *Assigns:* `gSpeechFirst`, `gSpeechNext`
- *Reads:* `gCurPrio`

### Color CODE 8: levels (`src_color/seg08.inc`)

B&W CODE 9 plus `OpenLevelFile`.

Unchanged from B&W: `LoadLevelSeg`, `GetLevelByte`, `DecodeWallStream`, `DecodeWallStream.WallStream_Step`, `DecodeWallStream.WallStream_Goto`, `DecodeObjectStream`, `DecodeObjectStream.SkipCells`, `DecodeObjectStream.PlaceObjectCode`, `DecodeObjectStream.PlaceRun`, `AutoTileWalls`, `AutoTileWalls.IsWallCell`, `AutoTileDoors`, `AutoTileDoors.IsDoorCell`, `MirrorMapA`, `MirrorMapB`, `PickNextLevel`, `LoadTreasureRoom`.

#### `OpenLevelFile` *(new)*

`function OpenLevelFile: integer` · [seg08.inc:366](../src_color/seg08.inc#L366)

New in Color. Opens the file `Level Data` on the game's volume and returns its file reference number. It fills a local `ParamBlockRec`: no completion routine, `ioNamePtr` pointing at a local `Str255` set to `'Level Data'`, `ioVRefNum := gVRefNum` (the volume found at start-up), `ioVersNum := 1`, `ioPermssn := 1` (`fsRdPerm`, read only), `ioMisc := nil`, then calls `PBOpen` synchronously. The result code is stored in `err` and ignored: the function returns `pb.ioRefNum` whether or not the open worked. It replaces B&W's `FSOpen('Level Data', gVRefNum, refNum)` + `ExitToShell` on error inside `LoadLevel`. Oddity: `ioVersNum` is 1 where file calls normally pass 0. If the file cannot be opened, `LoadLevel` goes on with a bad refNum; its `SetFPos` and `FSRead` fail silently and the level is decoded from the uninitialised 512-byte block that `NewPtr` returned.

- *Called by:* `LoadLevel`
- *Reads:* `gVRefNum`
- *Toolbox and runtime:* `PBOpen`

#### `LoadLevel`

`procedure LoadLevel(n: integer)` · [seg08.inc:388](../src_color/seg08.inc#L388)

Loads level record n (512 bytes at offset (n−1)·512) from `Level Data` and builds the map (see the B&W description: wall stream, object stream, top/left borders, mirroring and random extras above record 7, auto-tiling, floor shadows, `FSClose`). The only difference: the file is opened with `refNum := OpenLevelFile` (read-only `PBOpen`, error ignored) instead of `FSOpen` followed by `ExitToShell` when the result is not 0. B&W quits to the Finder if `Level Data` is missing; Color carries on with whatever the failed reads leave.

- *Called by:* `PickNextLevel`, `LoadTreasureRoom`
- *Calls:* `OpenLevelFile`, `GetLevelByte`, `DecodeWallStream`, `PlaceCollisionObject`, `DecodeObjectStream`, `MirrorMapA`, `MirrorMapB`, `AutoTileWalls`, `SetFloorShadow`, `AutoTileDoors`
- *Assigns:* `gCollision`, `gLeftWall`, `gMap`, `gMonsters`, `gTopWall`
- *Reads:* `gHiddenPotion`, `g_CellToPixel`
- *Toolbox and runtime:* `BitTst`, `FSClose`, `FSRead`, `NewPtr`, `SetFPos`

### Color CODE 9: monster AI (`src_color/seg09.inc`)

B&W CODE 10 without the tile redraws, and with the idle timer reset to 512 on three kinds of hits.

Unchanged from B&W: `LoadMonsterSeg`, `ChooseDirToNearestPlayer`, `MonsterStepFlee`.

#### `MonsterStepChase`

`procedure MonsterStepChase(m: integer; dir: SignedByte)` · [seg09.inc:51](../src_color/seg09.inc#L51)

One step of monster m towards `dir` (diagonals drop a blocked axis; the three cells ahead are probed; free → `MoveActor`, a player → attack). The only difference is the idle timer value on two attacks: when a ghost (type 1) touches a player (damage 10·strength, ghost dies, +10 score, sound 4), and when Death (type 6) drains 8 health (sound 11), Color sets `gIdleTimer := 512`; B&W sets 384. The melee monsters (2, 3, 5) only switch to `mAction` 3 here, as in B&W.

- *Called by:* `UpdateMonsters`
- *Calls:* `MoveActor`, `DamagePlayer`, `KillMonster`, `PlaySound`
- *Assigns:* `gIdleTimer`, `gMonsters`, `gPlayers`
- *Reads:* `gColTable`, `gCollision`, `gDirProbes`

#### `UpdateMonsters`

`procedure UpdateMonsters` · JT[164] · [seg09.inc:126](../src_color/seg09.inc#L126)

Per-frame monster update for the monsters in the visible window (all of them below 15 on screen, every 2nd frame below 30, else every 4th, by slot number against the frame counter). Two differences from B&W:
- B&W first redrew the 2×2 map tiles under each monster it updated (four `DRAWBLOC` calls on cells cx/cx+1 × cy/cy+1) to erase it. Color drops this, because `GameLoop` redraws every visible tile each frame; the locals `cx, cy, cx1, cy1` are still declared but unused.
- In the melee case (`mAction` 3) a hit on a player (damage 5·strength, sound 3) sets `gIdleTimer := 512` instead of 384.

- *Called by:* `GameLoop`
- *Calls:* `IsArea2x2Free`, `PlaceCollisionObject`, `LaunchProjectile`, `PlaySound`, `DamagePlayer`, `MonsterStepFlee`, `ChooseDirToNearestPlayer`, `MonsterStepChase`
- *Assigns:* `gIdleTimer`, `gMonsters`, `g_OnScreenMonsterCount`
- *Reads:* `gColTable`, `gCollision`, `gDirProbes`, `gFrameCount`, `gPlayers`, `gScroll`, `g_DirVectors`, `g_P1InvisTimer`, `g_P2InvisTimer`

### Color CODE 10: players (`src_color/seg10.inc`)

B&W CODE 11 without the sprite erasing, plus the mouse direction kept in `gMouseDir`.

Unchanged from B&W: `LoadPlayerSeg`, `OpenDoorWithKey`, `OpenDoorWithKey.OpenDoorCell`, `IdleWallsToExits`, `TrapRemovesWalls`, `MagicBlast`, `UseMagicPotion`, `ProbeForTarget`, `PickupItem.PoisonRemovePower`, `TelefragMonster`, `StepOnSpecialCell`, `UpdatePlayer`.

#### `IdleOpenDoors`

`procedure IdleOpenDoors` · JT[171] · [seg10.inc:56](../src_color/seg10.inc#L56)

Called by `GameLoop` when the idle timer reaches 192: plays sound 6 (Door) and opens all doors (cells 11..21) and removes all loose keys from the level. The loop over the 32×32 cells works differently from B&W:
- B&W: for every cell, if the map tile is 11..21 it recomputes the floor shadow (`SetFloorShadow`), and, independently, if the collision id at the cell is 7 (key) or 250 (door) it clears the collision.
- Color: a `case` on the collision id. 250: `SetFloorShadow` and clear. 7: `SetFloorShadow`, clear, and redraw (`DRAWBLOC`) the tile of the cell to the right, x+1 (the first index; the variables are called row/col but row is the x coordinate), with its unchanged map tile.

So Color picks door cells by collision id 250 instead of map tile 11..21. These are normally the same cells, because the wall stream gives every door tile (12, 16, auto-tiled to 11..21) collision 250. Color also recomputes the floor shadow under removed keys, which B&W left alone. The extra `DRAWBLOC` has no visible effect: it redraws the same tile, and the whole view is redrawn on the next frame anyway.

- *Called by:* `GameLoop`
- *Calls:* `PlaySound`, `SetFloorShadow`, `PlaceCollisionObject`, `DRAWBLOC`
- *Reads:* `gCollision`, `gMap`, `g_CellToPixel`, `g_TilePtrByCell`

#### `ReadControls`

`procedure ReadControls(scheme: SignedByte; player: integer; var dir: SignedByte; var fire: boolean; keys: KeyMap)` · [seg10.inc:208](../src_color/seg10.inc#L208)

Reads one player's controls for scheme 1 (keypad), 2 (left keys), 3 (right keys) or 0 (mouse) and returns the direction bits and fire flag. The only difference: at the end of the mouse branch Color stores the computed direction in the new global `gMouseDir`. Nothing in the Color program reads `gMouseDir`, so the store has no effect.

- *Called by:* `MovePlayers`
- *Assigns:* `gMouseDir`
- *Reads:* `gColTable`, `gMousePt`, `gPlayers`, `gScroll`
- *Toolbox and runtime:* `BitTst`

#### `PickupItem`

`procedure PickupItem(ux: integer; uy: integer; player: integer)` · [seg10.inc:267](../src_color/seg10.inc#L267)

The player walked onto the object at unit (ux, uy): food/cider, poisoned cider, treasure, amulet, key, magic potion and power potions (see the B&W description). The only difference: B&W called `ERASESPR` on the object's cell before each of its eight `PlaceCollisionObject(…, 0)` calls; Color only clears the collision grid. The parameter list is written `(ux, uy, player: integer)`, which compiles the same.

- *Called by:* `UpdatePlayer`
- *Calls:* `PlaceCollisionObject`, `PlaySound`, `DamagePlayer`, `PickupItem.PoisonRemovePower`, `DRAWITEM`
- *Assigns:* `gP1Treasure`, `gP2Treasure`, `gPlayers`, `g_P1InvisTimer`, `g_P2InvisTimer`
- *Reads:* `gCollision`, `gInTreasureRoom`, `gPixelToCell`, `g_CellToPixel`

#### `UseTransporter`

`procedure UseTransporter(unused1: integer; unused2: integer; player: integer)` · [seg10.inc:380](../src_color/seg10.inc#L380)

Moves a player standing on a transporter to the nearest other transporter tile (60..62) in the visible 15×15 cells, then onto a free floor cell next to it, killing monsters there (`TelefragMonster`). The only source difference is the operand order of the nearest-transporter test: Color `(dist < best) and (dist > 6) or (dist = best) and odd(Random)` against B&W `(dist > 6) and (dist < best) or …`. Neither operand has side effects, so the result is the same; only the generated code order differs.

- *Called by:* `StepOnSpecialCell`
- *Calls:* `IsOnScreen`, `TelefragMonster`, `PlaceCollisionObject`, `PlaySound`
- *Assigns:* `gP1StunTimer`, `gP2StunTimer`, `gPlayers`
- *Reads:* `gColTable`, `gCollision`, `gMap`, `gNextDir`, `gPixelToCell`, `gScroll`, `g_CellToPixel`, `g_DirVectors`
- *Toolbox and runtime:* `SetPt`

#### `MovePlayers`

`procedure MovePlayers` · JT[169] · [seg10.inc:593](../src_color/seg10.inc#L593)

Once per frame: reads the keyboard (Esc or ` back to the menu with `gState := stPaused`; Return/Tab magic latches), reads each player's controls and runs `UpdatePlayer` twice per frame for each unstunned player in play. The only difference: B&W called `ERASESPR(x, y)` for each player before moving him; Color does not.

- *Called by:* `GameLoop`
- *Calls:* `ReadControls`, `UpdatePlayer`, `UseMagicPotion`
- *Assigns:* `gP1StunTimer`, `gP2StunTimer`, `gPlayers`, `gState`
- *Reads:* `gP1Controls`, `gP1InPlay`, `gP2Controls`, `gP2InPlay`
- *Toolbox and runtime:* `BitTst`, `GetKeys`

### Color CODE 11: game loop (`src_color/seg11.inc`)

B&W CODE 12; `GameLoop` redraws the whole playfield every frame.

Unchanged from B&W: `StunPlayer`, `GeneratorSpawn`, `PlayBriefMusic`, `RestartMouseVBL`.

#### `PreloadSegments`

`procedure PreloadSegments` · [seg11.inc:15](../src_color/seg11.inc#L15)

Calls the empty loader stubs so the Segment Loader brings the drawing and game segments into memory before play: `LOADSPRI`, `LOADBLOC`, `LOADSCRO`, `LoadObjectSeg`, `LoadMonsterSeg`, `LoadLevelSeg`, `LoadPlayerSeg`. B&W also called `LOADSCRE` (its CODE 6); in Color that segment is merged into CODE 5, which `LOADSCRO` already loads, and the Color `LOADSCRE` stub is never called.

- *Called by:* `(main program)`
- *Calls:* `LOADSPRI`, `LOADBLOC`, `LOADSCRO`, `LoadObjectSeg`, `LoadMonsterSeg`, `LoadLevelSeg`, `LoadPlayerSeg`

#### `MoveShots`

`procedure MoveShots` · [seg11.inc:40](../src_color/seg11.inc#L40)

Moves the two player shots and the 14 monster shots each frame (see the B&W description; the idle timer values are the same as B&W: 384, and 256 when a monster shot hits a player). Differences from B&W:
- At the start of each live shot (both loops) B&W redrew the 2×2 map tiles under the shot (`mapCol/mapRow` computation and four `DRAWBLOC` calls) to erase it; Color drops this. `mapCol`, `mapRow` are still used later for breakable walls; `mapCol2`, `mapRow2` are now unused.
- When a shot hits food (8..9) or a potion (10..16), B&W called `ERASESPR` on the cell after clearing it; Color only clears the collision grid. This happens in four places.
- In the Color segment `MoveShots` comes right after `StunPlayer` and before `ScrollToPlayers`; B&W has `ScrollToPlayers` first. Its jump-table index is 188 instead of 190.

- *Called by:* `GameLoop`
- *Calls:* `IsOnScreen`, `KillMonster`, `HitGenerator`, `PlaceCollisionObject`, `QueueSpeech`, `MagicBlast`, `SetFloorShadow`, `DamagePlayer`, `StunPlayer`, `PlaySound`, `MeleeHitMonster`
- *Assigns:* `gIdleTimer`, `gMap`, `gMonsters`, `gShots`
- *Reads:* `gColTable`, `gCollision`, `gPixelToCell`, `gPlayers`, `gShotsHurt`, `gShotsStun`, `g_CellToPixel`, `g_DirVectors`
- *Toolbox and runtime:* `SetPt`

#### `ScrollToPlayers`

`procedure ScrollToPlayers` · [seg11.inc:233](../src_color/seg11.inc#L233)

Finds the point to follow (the one living player, or the midpoint of both), and moves `gScroll` by up to 2 cells per axis unless that point's view-relative cell is 20..21, the centre (0..14 → −2, 15..19 → −1, 22..26 → +1, 27..41 → +2), clamped to 0..57 horizontally only when `gLeftWall` is set and always vertically. The only difference: B&W then called `Scroll(dx, dy)` to shift the offscreen playfield and draw the newly exposed edge; Color only updates `gScroll`, and `GameLoop` redraws the whole view with `DRAWSCRE`. (It sits later in the Color segment, jump-table index 189 instead of 187.)

- *Called by:* `GameLoop`
- *Assigns:* `gScroll`
- *Reads:* `gColTable`, `gLeftWall`, `gP1InPlay`, `gP2InPlay`, `gPlayers`
- *Toolbox and runtime:* `SetPt`

#### `GameLoop`

`procedure GameLoop` · JT[185] · [seg11.inc:337](../src_color/seg11.inc#L337)

The play loop, structurally the B&W one (level setup for `gState` 4/0, the player reset, the greeting speech for states 0/6, the 6-tick frames, the treasure-room clock and idle timer, treasure scoring). Differences, in code order:
1. After `ACTIVEEN` it calls `SelectWindow(gWindow)` and points a local at the low-memory cursor state `$8D0` (`CrsrState`).
2. Treasure room: `ClearLevelPanel` (black fill of (336,320)–(512,342)) before `Tlintro`.
3. Next level and new game: B&W unloaded `DRAWSPRI`/`DRAWBLOC` before `INTROSCR` and `PickNextLevel` after it; Color has no `UnloadSeg` calls and draws the level panel with `DrawLevelPanel(gNextLevel)` before `INTROSCR`.
4. Before the first frame B&W copied the window into the offscreen (`COPYFROM`). Color instead draws the level panel for `gCurLevel` if not in the treasure room, then `DRAWSCRE`, `REFRESHS`, `COPYTOSC` as in B&W.
5. `clockTick` and `frameEnd` are set to TickCount+30 before that first draw and the greetings; B&W set them just before the frame loop. `frameEnd` is overwritten at the top of every frame, and greetings never precede a treasure room, so this has no practical effect.
6. At the top of every frame: `if crsrState^ = 0 then HideCursor`, which hides the cursor again if something (a desk accessory, the system) has shown it. The location is read as a longint, so the test also requires the two bytes after the `CrsrState` word ($8D2–$8D3) to be zero.
7. After the `PlayerDies` checks and before `UpdateMonsters` it calls `DRAWSCRE` every frame, which redraws all 15×15 visible tiles into the offscreen. This replaces B&W's incremental erasing (`Scroll`, `ERASESPR`, the tile redraws in `UpdateMonsters`/`MoveShots`).
8. B&W erased the mouse-pointer sprite (`if gShowPointer <> 0 then HIDEPOIN`) before drawing the objects; Color does not.
9. At the end of each pass of the outer loop, after the treasure scoring, Color busy-waits `while gCurSound > 0` and `while gCurPrio > 0`, until all sound and speech are finished. This runs every time the frame loop ends: at a level's end (`gState` 4), on Esc/` back to the menu (2), and when the game ends (1).

- *Called by:* `(main program)`
- *Calls:* `ACTIVEEN`, `ClearLevelPanel`, `Tlintro`, `LoadTreasureRoom`, `PlayBriefMusic`, `DrawLevelPanel`, `INTROSCR`, `PickNextLevel`, `DRAWSCRE`, `REFRESHS`, `COPYTOSC`, `QueueSpeech`, `PlayQueuedSpeech`, `RestartMouseVBL`, `DamagePlayer`, `PlaySound`, `ScrollToPlayers`, `PlayerDies`, `UpdateMonsters`, `MoveShots`, `MovePlayers`, `PlaceCollisionObject`, `DRAWSPRI`, `GeneratorSpawn`, `DRAWBLOC`, `SHOWPOIN`, `DRAWCLOC`, `IdleOpenDoors`, `IdleWallsToExits`, `DRAWSCOR`, `REQUESTS`, `ERASECLO`, `Tlafter`, `ACTIVEEX`
- *Assigns:* `gDoorsOpened`, `gCurLevel`, `gFrameCount`, `gHiddenPotion`, `gIdleTimer`, `gInTreasureRoom`, `gMap`, `gNextLevel`, `gNextTreasureLevel`, `gP1Greet`, `gP1InPlay`, `gP1Treasure`, `gP2Greet`, `gP2InPlay`, `gP2Treasure`, `gPlayers`, `gShotsHurt`, `gShotsStun`, `gState`, `gTreasureClock`, `g_P1InvisTimer`, `g_P2InvisTimer`
- *Reads:* `gCollision`, `gCurPrio`, `gCurSound`, `gHeroPic`, `gHeroShd`, `gMonPic`, `gMonShd`, `gMonsters`, `gObjPic`, `gObjShd`, `gPixelToCell`, `gScroll`, `gShotPic`, `gShotShd`, `gShots`, `gShowPointer`, `gSpeechNext`, `gWindow`, `g_CellToPixel`, `g_DirRotations`, `g_TilePtrByCell`
- *Toolbox and runtime:* `HideCursor`, `SelectWindow`
