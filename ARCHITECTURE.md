# Gauntlet for the Macintosh: architecture

How the game is built: its parts, the data they share, how a frame runs, and why the pieces fit
together the way they do. It describes the program as it shipped in 1989, read from the recreated
source in `src/` (B&W) and `src_color/` (Color).

| Document | Answers |
|---|---|
| **This file** | How is the program structured, and how does it work as a whole? |
| [ANALYSIS.md](ANALYSIS.md) | What are the rules, file formats and numbers? How were they found? |
| [docs/SOURCE.md](docs/SOURCE.md) | What does this procedure or global do, and who uses it? |
| [README.md](README.md) | How do I build it, and how is the result proved identical? |

Unless a section says otherwise it describes the B&W build; [section 13](#13-the-color-build) covers
what Color does differently. The *what* here comes from the code. The *why* is mostly inference,
because no design documents survive, and it is worded as such ("probably").

**Contents**

1. [The game in one page](#1-the-game-in-one-page)
2. [Platform and constraints](#2-platform-and-constraints)
3. [Program structure](#3-program-structure)
4. [Control flow: states and loops](#4-control-flow-states-and-loops)
5. [The world model](#5-the-world-model)
6. [One frame](#6-one-frame)
7. [Rendering](#7-rendering)
8. [Actors: players, monsters, generators, shots](#8-actors-players-monsters-generators-shots)
9. [Levels](#9-levels)
10. [Sound](#10-sound)
11. [Menu mode, input and saved games](#11-menu-mode-input-and-saved-games)
12. [Memory, files and errors](#12-memory-files-and-errors)
13. [The Color build](#13-the-color-build)
14. [Design assessment](#14-design-assessment)
15. [Where to change what](#15-where-to-change-what)

---

## 1. The game in one page

Gauntlet is a one- or two-player maze game. The players walk through 32×32-cell mazes, fight monsters
that stream out of generators, collect food, keys, potions and treasure, and look for the exit. Health
drains all the time, so standing still kills.

The program is a single-threaded Pascal application with hand-written 68000 drawing routines. Its
architecture comes down to six decisions:

1. **Two modes that never overlap.** In *menu mode* it is an ordinary event-driven Mac application.
   In *play mode* it ignores events, polls the keyboard and owns the machine. One variable, `gState`,
   says which mode runs and why.
2. **A fixed frame of 6 ticks** (about 10 frames per second), run by a busy-wait loop. Nearly all game
   time is counted in frames.
3. **The world is a grid of bytes.** A 96×96 occupancy grid, `gCollision`, says what stands where. Movement,
   combat, pick-ups, drawing and spawning all start by reading a byte from it.
4. **Everything shared is global.** There are no objects or modules with private state. The 80 globals are the
   interface between the segments.
5. **Only the screen is alive.** Monsters and generators outside the view do not run, which keeps
   the cost of a frame tied to what is visible, not to the size of the level.
6. **Assembler only where pixels move.** Pascal decides what to draw and how to clip it, and unrolled
   machine code copies the bytes.

```
            +---------------------------  main program (CODE 1)  --------------------------+
            |                             repeat ... until gState = stQuit                 |
            |                                                                              |
            |   gState 1, 2                                   gState 0, 5, 6               |
            |   +--------------------------+                  +--------------------------+ |
            |   | MENU MODE       (CODE 7) | -- New, Resume,->| PLAY MODE      (CODE 12) | |
            |   | MenuEventLoop:           |    Load,         | GameLoop:                | |
            |   |   events, menus, dialogs |    Resurrect     |   set up a level         | |
            |   |   load / save            |<-- Esc, all ---- |   run frames (state 3)   | |
            |   +--------------------------+    players dead  +--------------------------+ |
            +------------------------------------------------------------------------------+
                                                  |
                           VBL interrupt: sound task, every 2 ticks while play runs
```

## 2. Platform and constraints

| Constraint | Consequence in the design |
|---|---|
| 68000 at 8 MHz, no sprite or scroll hardware | The B&W build shifts the old picture and redraws only what changed. Blitters are fully unrolled |
| 512×342, 1 bit per pixel, 64 bytes per row | Everything moves in steps of 8 pixels, so a step is one byte across and nothing is ever bit-shifted |
| Code segments of at most 32 KB, loaded on demand | 12 CODE segments; `PreloadSegments` and `UnloadSeg` control which are in memory |
| Turbo Pascal 1.1: no inline assembler, no typed constants | Machine code enters as INLINE hex words, and tables are filled at start-up with `StuffHex` |
| Cooperative system, desk accessories | Menu mode plays by the rules. Play mode does not yield at all |
| An 800K floppy | Graphics, levels and sound total a few hundred kilobytes. Most are loaded once; levels, tile sets and music are read for each level |

**Position granularity is the key trade-off.** Because the smallest step is 8 pixels, a sprite's left
edge always falls on a byte boundary. The sprite blitter therefore never shifts, which is what makes software
sprites affordable at this clock speed. The price is visibly coarse movement: a monster moves 8 pixels per
frame and a player 16.

## 3. Program structure

### 3.1 Segments as modules

Each CODE segment is one include file and has one job.

| Segment | File | Size | Responsibility |
|---|---|---:|---|
| CODE 1 | `Gauntlet.pas` | 8,864 | Turbo runtime, Toolbox glue, main program. Types and globals are declared here |
| CODE 2 | `seg02.inc` | 13,190 | Start-up and shut-down: window, buffers, graphics, sounds, tables, interrupt tasks |
| CODE 3 | `seg03.inc` | 4,910 | `DRAWBLOC`: draw one clipped 24×24 tile |
| CODE 4 | `seg04.inc` | 26,654 | `DRAWSPRI`: draw one clipped, masked 32×32 sprite |
| CODE 5 | `seg05.inc` | 2,120 | `Scroll`: shift the playfield and fill the exposed edge |
| CODE 6 | `seg06.inc` | 10,912 | Screen services: buffer ↔ window, redraw, status panel, intro screens |
| CODE 7 | `seg07.inc` | 12,726 | Menu mode: events, menus, dialogs, new, load, save, resurrect |
| CODE 8 | `seg08.inc` | 6,798 | World services: occupancy grid, actor movement, damage, spawn and kill, sound requests |
| CODE 9 | `seg09.inc` | 8,646 | Level loader |
| CODE 10 | `seg10.inc` | 4,062 | Monster AI |
| CODE 11 | `seg11.inc` | 11,536 | Player input, movement, pick-ups, doors, magic, transporters |
| CODE 12 | `seg12.inc` | 8,064 | Play mode: level set-up, frame loop, scrolling, generators, shots |

### 3.2 Layers

The calls between segments form clean layers with no cycles. Every call goes to a *lower-numbered*
segment, which a single-pass compiler reading the segments in order encourages. Only the main program, at the
end of the source, calls down into everything.

```
   main program
     |            \
   CODE 12         CODE 7  menu mode
   frame loop        |
     |               +---> CODE 2  start-up, loaders
     |
     +--> CODE 11 players    CODE 10 monsters    CODE 9 level loader       game rules
     |         \                  |                 /
     +--------> CODE 8  grid, movement, damage, spawning, sound requests    world services
     |                |
     +--------> CODE 6  screen and panel        CODE 5  scroller            screen services
     |                \                        /
     +--------> CODE 4  sprite blitter     CODE 3  tile blitter             pixels
```

| Segment | Calls into |
|---|---|
| Main program | 2, 7, 12 |
| CODE 5 | 3 |
| CODE 6 | 3, 4 |
| CODE 7 | 2 |
| CODE 8 | 3, 6 |
| CODE 9 | 6, 8 |
| CODE 10 | 3, 8 |
| CODE 11 | 3, 6, 8 |
| CODE 12 | 3, 4, 5, 6, 8, 9, 10, 11 |

Three things to notice:

- **Menu mode shares no game code.** CODE 7 needs to place a resurrected player and remove the monsters in that
  spot, but it never calls CODE 8. Instead it has private copies: `PlaceCollisionWrapped` does the same as
  `PlaceCollisionObject`, and `RemoveMonster` is `KillMonster` without the erase. The game segments are
  unloaded at that point, which is probably why.
- **Monsters and players never call each other.** They meet only through the grid, the actor tables and
  the services of CODE 8.
- **Drawing is called from the rules.** CODE 8, 10 and 11 call `DRAWBLOC` and `ERASESPR` directly, because
  whatever changes the world also has to repair the picture. This is the layering's main leak, and
  most of what the Color build removed.

### 3.3 Shared state

Pascal's scope rules hide almost nothing here. All state lives in 80 globals (about 24 KB) that fall into these groups:

| Group | Main variables | Written by |
|---|---|---|
| World | `gMap`, `gCollision`, `gMonsters`, `gShots`, `gPlayers` | 7, 8, 9, 10, 11, 12 |
| View | `gScroll`, `gTopWall`, `gLeftWall` | 7, 9, 12 |
| Progress | `gState`, `gCurLevel`, `gNextLevel`, `gLevelOrder`, `gNextTreasureLevel` | main, 2, 7, 8, 11, 12 |
| Timers | `gFrameCount`, `gIdleTimer`, invisibility and stun timers | 7, 8, 10, 11, 12 |
| Level modifiers | `gHiddenPotion`, `gShotsHurt`, `gShotsStun` | 7, 12 |
| Constant tables | `g_DirVectors`, `gDirProbes`, `gNextDir`, `g_DirRotations`, `g_CellToPixel`, `gPixelToCell`, `gColTable` | 2, once |
| Graphics addresses | `g_TilePtrByCell`, `gHeroPic`, `gMonPic`, `gObjPic`, `gShotPic` and their masks | 2, once |
| Sound | `gSoundBufs`, `gSoundPrio`, `gSoundLen`, `gCurSound`, `gCurPrio` | 2, 7, 8, 12, the interrupt task |

Although the grid is read everywhere, gameplay code writes it only through CODE 8:
`PlaceCollisionObject` (put or clear a 3×3 block) and `MoveActor` (shift a block by one step). The
other writers are the level loader and menu mode. This small write interface is what keeps the grid dependable.

## 4. Control flow: states and loops

### 4.1 `gState`

| Value | Name | Meaning | Set by |
|---:|---|---|---|
| 0 | `stNewGame` | Start a new game | File ▸ New Game |
| 1 | `stMenu` | Menu, nothing to resume | start-up; `PlayerDies` when everyone is dead |
| 2 | `stPaused` | Menu, game paused | Esc or `` ` `` during play |
| 3 | `stPlaying` | Frames are running | `GameLoop` |
| 4 | `stLevelOver` | Level over | last player left by an exit or died while the other had left; treasure clock ran out |
| 5 | `stResume` | Resume exactly as it was | File ▸ Resume, File ▸ Load Game |
| 6 | `stResurrect` | Resume with a resurrected player | File ▸ Resurrect |
| 7 | `stQuit` | Quit | File ▸ Quit |

```
   start-up --> [1 menu] --New--> (0) ---+
                  ^   ^                  |     set up level 1
                  |   |                  v
      all dead ---+   |     (5),(6) --> [3 playing] --level over--> (4) --+
                      |        ^          |    ^                          |
                      |        |          |    +-- next level or treasure +
                      |        |         Esc              room
                      |        |          v
                      +--------+------ [2 menu, paused] --Quit--> (7) end

   [n] a loop runs in this state      (n) handled once, then replaced by 3
```

The names are constants in `Gauntlet.pas`, added in the recreation.

States 1, 2 and 3 are *places*: a loop stays in them. States 0, 4, 5, 6 and 7 are *messages*: one part of the program
leaves them for another to act on. Putting both in one variable keeps the main program tiny, and makes
the rule simple: any code may end the current loop by assigning `gState`, and the loop notices at the end of
its pass. The frame in which a player presses Esc or dies is therefore still completed.

### 4.2 Three nested loops

| Loop | Where | Runs while |
|---|---|---|
| Program | main program | `gState <> stQuit` |
| Level | `GameLoop`, outer | `gState` in 0, 4, 5, 6 |
| Frame | `GameLoop`, inner | `gState = stPlaying` |

The level loop does its set-up from the incoming state:

| Incoming | Roll modifiers | Load a level | Reset players to "walking, facing down" | Welcome speech |
|---|---|---|---|---|
| 0 new game | no | level 1 | yes | yes |
| 4 level over | yes, from level 8 finished | next level, or a treasure room | yes | no |
| 5 resume | no | no | no | no |
| 6 resurrect | no | no | yes | for whoever joined |

It then rebuilds the whole picture, sets state 3 and runs frames. Every way into play thus goes through
the same redraw, so the picture never has to be saved with the game or protected from dialogs.

## 5. The world model

### 5.1 Three coordinate systems

| Unit | Size | Range | Used for |
|---|---|---|---|
| Cell | 24×24 pixels | 0..31 | map tiles, level data, doors, walls |
| Unit | 8×8 pixels, a third of a cell | 0..95 | positions of everything that moves, the grid, scrolling |
| Pixel | | | only inside the blitters |

Both axes wrap: cells modulo 32 (`and 31`), units modulo 96. The wrap is a table lookup:
`gColTable[-96..192]` gives the unit modulo 96 without a division, and lets code write −1 as `+95`. `g_CellToPixel` and
`gPixelToCell` convert between cells and units. Despite their names, neither involves pixels.

The view is 42×42 units (336×336 pixels, 14×14 cells), with its top left corner in `gScroll`.

### 5.2 Directions are bit masks

`1 = up, 2 = left, 4 = down, 8 = right`, and diagonals are sums. The encoding pays off throughout:

- dropping a blocked axis of a diagonal is one AND (`and 5` keeps vertical, `and 10` keeps horizontal);
- "towards the player" is built by ORing two comparisons;
- a random detour is `direction and Random`;
- tables indexed by the mask give the step (`g_DirVectors`), the three units in front of an actor
  (`gDirProbes`), the neighbouring direction (`gNextDir`), quarter turns (`g_DirRotations`) and the sprite frame.

### 5.3 The world is stored three times

| Store | Type | Says | Good for |
|---|---|---|---|
| `gMap[x, y]` | 32×32 bytes | which **tile** to draw | background, kind of special floor, shape of doors and walls |
| `gCollision[x, y]` | 96×96 bytes | **who or what** occupies a unit | every game rule |
| `gMonsters`, `gPlayers`, `gShots` | record tables | **state** of each actor | position, strength, facing, animation |

Both grids are stored column by column, x first.

**Ids in `gCollision`:**

| Id | Occupant | Id | Occupant |
|---|---|---|---|
| 0 | free | 32–224 | monster; the id *is* its slot in `gMonsters` |
| 1–3 | treasure | 250 | door |
| 4–16 | food, amulet, key, cider, potions | 251 | special floor: exit, trap, transporter |
| 17–31 | generator: 5 kinds × 3 strengths | 252 | breakable wall |
| | | 253 | wall or trap wall |
| | | 254, 255 | player 1, player 2 |

The source names them `idFree`, `idKey`, `idDoor` and so on; the full list is in
[SOURCE.md, section 2](docs/SOURCE.md#2-coordinates-and-data-structures).

The numbering is the central trick of the program. The id is at once a type (by range), an index
(monster slots; objects into their sprite tables) and a small state machine (hitting a generator subtracts 1
from its id until it is destroyed). Items and generators need no records at all: their byte in the grid is
their whole existence. "Who is in front of me?" is an array read plus a `case`, with no search.

**Tiles in `gMap`:**

| Tile | Name | Meaning |
|---|---|---|
| 0–7 | `tileFloor`.. | floor, with shadow variants |
| 8–10 | `tileTrap`.. | trap tile, animated |
| 11–21 | `tileFirstDoor`.. | door pieces |
| 22–37 | `tileWall`.. | walls, 22 plus a neighbour mask |
| 38–40 | `tileBreak2`, `tileBreak1`, `tileBreakable` | breakable wall, 40 intact and 38 nearly gone |
| 41–56 | `tileTrapWall`.. | trap walls, 41 plus a neighbour mask; they use the same pictures as 22–37 |
| 57–59 | `tileExit`, `tileExit4`, `tileExit8` | exit, exit to 4, exit to 8 |
| 60–62 | `tileTransporter`.. | transporter, animated |

### 5.4 The 3×3 footprint

Every object and actor fills exactly 3×3 units, the size of one cell. Objects sit on cell boundaries, while actors
stand at any unit. This uniform size carries a surprising amount of weight:

- **Corner tests are enough.** Two 3×3 blocks that overlap always share a corner unit of either one, so
  `IsArea2x2Free` checks 4 units instead of 9.
- **Three probes are enough.** An actor moves one unit at a time, so the three units ahead of it decide
  whether it may go.
- **One sample per cell finds everything, once.** Any three consecutive units contain exactly one multiple of 3,
  so an actor at any position covers the top left unit of exactly one cell. The drawing pass reads one byte for each
  visible cell, 225 in all, and sees each object and actor exactly once. `MagicBlast` scans the same way.

### 5.5 Invariants

Code relies on these, and anything that changes the world must keep them:

1. A live monster in slot *n* has *n* in the 3×3 units at its position. Exception: a vanished sorcerer is
   alive in the table but absent from the grid, which makes it invisible *and* immune to shots, since drawing and
   hitting both go through the grid.
2. A player in play has 254 or 255 in the 3×3 units at that player's position.
3. `gMap` and `gCollision` agree about fixtures: walls with 253, doors with 250, special floors with 251,
   breakable walls with 252. Opening or removing one updates both.
4. After a wall, trap wall or door changes into floor, its neighbours' shadows may be stale.
   `SetFloorShadow` recomputes a cell's shadow and redraws it.
5. B&W only: whoever moves or removes a sprite first redraws the tiles under it.

## 6. One frame

`GameLoop` in [seg12.inc](src/seg12.inc) runs this sequence about ten times a second:

| # | Step | Procedure |
|---:|---|---|
| 1 | Note when the frame must end: `TickCount + 6` | |
| 2 | Every 12th frame: 1 health off each player, warning sound below 100 | `DamagePlayer` |
| 3 | Move the view towards the players; shift the picture, draw the new edge | `ScrollToPlayers`, `Scroll` |
| 4 | Remove players whose health is 0 | `PlayerDies` |
| 5 | Monsters act | `UpdateMonsters` |
| 6 | Shots fly and hit | `MoveShots` |
| 7 | Read the controls; players act | `MovePlayers` |
| 8 | Erase the pointer, then for all 15×15 visible cells: animate, let generators spawn, draw sprites | `HIDEPOIN`, `GeneratorSpawn`, `DRAWSPRI` |
| 9 | Draw shots and the pointer on top | `DRAWSPRI`, `SHOWPOIN` |
| 10 | Count down the treasure clock or the idle timer, and invisibility | `IdleOpenDoors`, `IdleWallsToExits` |
| 11 | Draw scores and health | `DRAWSCOR` |
| 12 | Wait until the frame's 6 ticks are over | |
| 13 | Copy the finished buffer to the screen, start queued speech | `REQUESTS`, `PlayQueuedSpeech` |

**The order is part of the rules.** Monsters act before players, so when both
are ready to strike in the same frame, the monster's blow lands first. Shots fly before players fire, so a new shot is drawn at the muzzle before
it moves. Controls are read late, close to the copy to the screen, which keeps the visible response to a key
within one frame.

**Simulation and drawing share step 8.** Generators spawn from inside the drawing pass, because that pass already
visits exactly the visible cells. The rule "generators work only on screen" is a side effect of where the code
sits, not a test.

### 6.1 Time

| Clock | Unit | Drives |
|---|---|---|
| Frame counter `gFrameCount` | frame | animation, health drain, monster scheduling |
| `gIdleTimer`, invisibility, stun | frame | opening up the level, 256 invisible frames, 30 stunned frames |
| `TickCount` | 1/60 s | frame pacing, treasure-room clock, waits |
| VBL interrupt | 2 ticks | sound |

There is no catching up: if a frame takes longer than 6 ticks the whole game slows down. The frame-based timers slow
down with it, so the balance between health drain and distance covered stays the same on any machine. The treasure-room
clock is the exception. It counts real seconds, so a slow machine gets less done in those 30 seconds.

### 6.2 Speeds

| Mover | Units per frame | Pixels per second, about |
|---|---|---:|
| Player | 2 (`UpdatePlayer` runs twice) | 160 |
| Monster | 1, or less when crowded | 80 |
| Player's shot | 2 × shot speed: 6, the Elf 8 | 480–640 |
| Demon's fireball | 5 | 400 |
| Lobber's rock | 6 single steps | up to 480 |
| View | up to 2 per axis | 160 |

Fast movers advance one unit at a time inside the frame and test the grid at each step, so nothing passes
through a wall or a monster.

## 7. Rendering

### 7.1 Buffers

```
   tile and sprite banks          offscreen buffer                 screen
   (1 bit, loaded once)           512 x 342, 21,888 bytes
        |                              |                              |
        +--- DRAWBLOC, DRAWSPRI -----> |                              |
                                       | ---- COPYTOSC, each frame -->|
                                       | <--- Scroll: last frame, ----|
                                       |      shifted                 |
```

All drawing goes into the offscreen buffer, so a half-finished frame is never visible. The finished buffer
is copied in one go.

**The screen is the memory of the previous frame.** There is no clean background copy. `Scroll` starts each frame by
copying the 336×336 playfield from the screen back into the buffer, shifted by the scroll step. Since the result
still shows last frame's sprites, each mover erases itself by redrawing the 2×2 tiles under its old position.
This is dirty-rectangle rendering with the bookkeeping spread over the game code.

| Approach | Tiles drawn per frame | Who takes care of it |
|---|---|---|
| B&W: shift and repair | up to about 60 for a 2-axis scroll, plus 4 per sprite that moves | every mover |
| Color: redraw all | 225 | one call, `DRAWSCRE` |

### 7.2 Two paths to the screen

`OpenGameWindow` centres a 512×342 window. If that puts it at (0,0) on a screen with 64 bytes per row,
meaning a compact Mac, `gDirectScreen` is set and copies go straight to video memory: a single `BlockMove` out, and
unrolled row shifters (`ShiftRows42/41/40`) in. On any other screen the same two operations use `CopyBits`. Only
`Scroll`, `COPYFROM` and `COPYTOSC` know the difference.

Nothing is synchronised with the video beam, so tearing is possible.

### 7.3 Blitters

| | `DRAWBLOC` | `DRAWSPRI` |
|---|---|---|
| Draws | 24×24 tile, 3 bytes × 24 lines | 32×32 sprite, 4 bytes × 32 lines, with mask |
| Operation | copy | `screen := (screen and mask) or image` |
| Clipped variants | 3 widths × 3 heights = 9 | 4 widths × 4 heights = 16 |
| Expanded at | 25 call sites | 49 call sites |

Both work the same way. The position is made relative to the view through `gColTable`; a nested `case`
on column and row picks the copier for the visible part. Off screen on the left or top, the wrap turns −1
and −2 into 95 and 94, so "partly visible" is just another case label. No pixel is tested at run time. The
machine code has no loops or calls, at the cost of 26 KB for the sprite segment.

A sprite is larger than its footprint. It is drawn one unit higher than its position and reaches one unit
past it on the right, so actors overlap the wall behind them, which gives the slight depth effect.

### 7.4 Draw order

Background first, then one pass over the visible cells from top to bottom, then shots, then the pointer. A sprite lower on
the screen overlaps the one above it. Players and monsters take part in the same pass as objects, so no sorting
is needed.

### 7.5 Tiles that join up

Walls and doors are not stored with their shapes. The level loader derives them, once:

- **Walls:** 22 (or 41 for trap walls) plus a 4-bit mask of which neighbours are also walls. The wall tiles are
  stored in mask order, so no lookup is needed.
- **Doors:** the same mask, mapped to straight, corner and T pieces.
- **Shadows:** floor tiles 0–7 are indexed by which of three neighbours (left, lower left, below) are walls.

When a trap removes walls during play, the masks of the remaining neighbours are adjusted by plain subtraction.

Trap walls share the wall pictures through the address table: entries 41–56 of `g_TilePtrByCell` point at the bitmaps of
22–37. A trap wall looks exactly like a wall because it *is* the same bitmap, and swapping the wall set changes both.

### 7.6 Level look

Each level picks one of 8 floor sets and 6 wall sets from its record number and copies them over tiles 0–21
and 22–40. The address table never changes, only the bitmaps behind it.

### 7.7 Status panel

The right 176 pixels are outside the playfield and are redrawn only where they change. `SPLASHSC` draws the whole
panel on entering play. `DRAWSCOR` overwrites the digits each frame. `DRAWITEM` and `ERASEITE` add and
remove single marks for keys, potions and powers.

## 8. Actors: players, monsters, generators, shots

### 8.1 Players

`MovePlayers` reads the controls and calls `UpdatePlayer` twice for each player. `pState` is a small state machine:

```
                 fire held and own shot free
      +--> [1 walking] ---------------------> [2 firing] --+
      |        |   |                                       | next call: launch the shot
      |        |   +-- monster or generator ahead          |
      |        |             v                             |
      |        |        [3 melee] -- next call: strike ----+
      |        |                                           |
      +--------|-------------------------------------------+
               +-- steps on an exit --> [4 leaving] -- spins for 7 frames --> out of the level
```

State 0 means "not in the game". Being *in the game* (`pState <> 0`) and being *in this level* (`gP1InPlay`, `gP2InPlay`)
are separate: a player who has left by an exit is in the game but not in the level, and waits there for the
partner.

**Walking is also interaction.** `UpdatePlayer` probes the three units ahead. If all are free the player moves.
Otherwise the first thing found decides:

| Ahead | Result |
|---|---|
| item | `PickupItem` |
| door | `OpenDoorWithKey` |
| special floor | `StepOnSpecialCell`: exit, trap or transporter |
| monster | melee; a ghost explodes instead |
| generator | melee for Warrior and Valkyrie, blocked for Elf and Wizard |
| wall, other player | blocked; diagonals slide along walls |

The player needs no "use" key, and the code needs no separate trigger system.

**Classes are data.** A class is a 38-byte hex string that overwrites the player record: shield, magic,
shot speed, shot power, melee, capacity. During play the class number itself matters
in only two places: whether melee hurts generators, and which shot picture is used. Elsewhere it only selects graphics and
sounds.

**Two players share one view.** The view follows the midpoint of both, and a player cannot step off the screen
(`IsOnScreen` on the middle probe). So they hold each other back, as in the arcade game. The view has a
dead zone of two units in the middle and moves up to 2 units per frame, as fast as a player.

### 8.2 Monsters

Up to 193 monsters live in slots 32–224 of `gMonsters`. `UpdateMonsters` handles them in four steps:

1. **Cull.** Skip empty slots and anything more than a few units outside the view. Monsters off screen are frozen.
2. **Throttle.** The count from the last frame sets how often monsters act: every frame below 15 visible, every second
   frame below 30, else every fourth. Slot number against frame counter spreads the work evenly. Crowds
   therefore slow down rather than the whole game.
3. **Decide.** A monster rolls `Random and 7`. Mostly it goes straight for the nearest visible player; one
   time in eight it takes a random part of that direction; and one time in eight the special types start their special
   action.
4. **Act.** Move, start a melee, or finish the action begun last time.

There is no pathfinding. `ChooseDirToNearestPlayer` compares coordinates and returns a direction; the movement code drops
a blocked axis so that monsters slide along walls. The behaviour players remember, with crowds pressing against the
far side of a wall, falls out of this.

| Monster | Built from | Distinct behaviour |
|---|---|---|
| Ghost | chase | contact: strength × 10 damage, and it dies |
| Grunt | chase | contact: melee |
| Demon | chase, melee | fires straight ahead |
| Sorcerer | chase, melee | leaves the grid for a while |
| Lobber | flee: chase turned by 180° | throws a rock at the player's position, over walls |
| Death | chase | drains 8 health per contact up to 200; immune to shots and blows; magic kills it |

**Most attacks take two updates** (the touch of a ghost or Death works at once). The first update shows the wind-up frame and the next one strikes, after probing
again. A player who moves in between is not hit by a melee blow. This tell costs only the `mAction` byte.

### 8.3 Generators

A generator is just an id in the grid, 17–31. The drawing pass gives each visible one a 1-in-12 chance per
frame to call `GeneratorSpawn`, which tries a single random neighbour and gives up if it is taken. Spawning is
self-limiting: a walled-in or crowded generator rarely finds room, and the table holds 193 monsters at most.
Kind and strength of the new monster come from the id by arithmetic.

### 8.4 Shots

| Slots | Owner | Consequence |
|---|---|---|
| 1, 2 | players 1 and 2, one each | a player can fire again only when the last shot is gone, so fighting at close range fires faster |
| 3–16 | shared: monsters' shots, and the "hit" marks of melee | when all 14 are taken, further shots are silently dropped |

Shots are not in the grid, so they never block anything. Each reads the grid as it flies. `sKind` is both
owner and picture: 1–4 hero weapons, 5 fireball, 6 rock, and 7 a spark that marks a hit and clears itself on the next frame.

A rock is different: it knows its target and each of its steps goes along one axis chosen at random in proportion to
the distance left. It ignores everything on the way and tests only the landing spot. Its size is
picked by the remaining distance, so it seems to rise and fall.

### 8.5 Damage

Everything that hurts a player goes through `DamagePlayer(p, dmg, mult)`: damage minus shield × mult, then clamp at 0,
then perhaps a cry or a spoken warning. `mult` 0 makes damage ignore the shield, as for hunger, poison and Death. The procedure
never kills. Health 0 is noticed by the frame loop, which calls `PlayerDies` once, at a fixed point in
the frame.

### 8.6 The level as an opponent

Three mechanisms keep a game moving without any enemy intelligence:

- **Hunger:** 1 health every 12 frames, so 2000 health lasts at most about 40 minutes without food.
- **Idle timer:** 384 frames (about 38 seconds) without a hit struck or taken, or magic used. Half way, every door opens and loose keys
  vanish. At 0 every wall becomes an exit. A level can therefore never trap the players for good.
- **Treasure rooms:** every 4 to 7 levels, the first after level 11 to 14: thirty seconds, no monsters, and only
  those who reach an exit keep their bonus.

## 9. Levels

### 9.1 From record to playable level

`Level Data` holds 127 records of 512 bytes. `LoadLevel` in [seg09.inc](src/seg09.inc) is a pipeline
in which each stage assumes the one before has finished:

```
 read record -> clear map, grid, monsters
   -> DecodeWallStream      walls, trap walls, doors, exits drawn as lines
   -> fix for record 31     one wall cell is removed by the code
   -> DecodeObjectStream    items, generators, monsters, start; each clears its cell first
   -> borders               row 0 always, column 0 unless the level wraps sideways
   -> MirrorMapA / B        records above 7: flip each axis with chance 1/2
   -> extras                hidden potion, poisoned cider on random free cells
   -> AutoTileWalls -> SetFloorShadow for all floor -> AutoTileDoors
```

| Order constraint | Reason |
|---|---|
| Objects after walls | an object knocks a hole in the wall it sits on, which the authors used |
| Borders after objects | the border always wins |
| Mirroring before auto-tiling | shapes are derived from the mirrored neighbours, so no mirrored tiles are needed |
| Shadows after wall tiling | shadows look for finished wall tiles, 22–56 |

**The format is compact because it stores drawing commands, not cells.** Walls are a turtle-graphics stream:
"go to", pen, direction and length. Objects are run-length coded. The map format costs at most 510 bytes where
a plain one would need 1,024 for the cells alone.

### 9.2 Wrapping

Row 0 is always wall, so no level wraps vertically in play. Twenty records leave out the left wall and wrap
sideways. In a normal level the wall in column 0 also serves as the right edge, and the wall in row 0 as the
bottom one, since the cell after 31 is 0. `gLeftWall` tells the scroller whether to stop at the edge or run on.

### 9.3 Variety from 127 records

| Source of variety | Effect |
|---|---|
| Levels 1–7 fixed and never mirrored | everyone learns the same opening; exits to 4 and 8 are shortcuts |
| Shuffled order of 8–117 per game | `gLevelOrder`, made by `InitNewGame` and saved with the game |
| Mirroring on two axes | four versions of each map |
| Poisoned cider | 1 in 4 on every record above 7 |
| Hidden potion, shots that hurt or stun | rolled for each level once level 8 is finished |
| Floor and wall sets by record | 48 possible combinations, of which 24 occur |

## 10. Sound

Sound is the only concurrent part of the program. The game *requests*; an interrupt task *plays*.

```
  game code                                VBL task, every 2 ticks             Sound Driver
  PlaySound(slot)                          (68000 code in a heap block)        (driver -4)
    priority above pending and playing? -> gCurSound --> chain buffer -------> one endless
                                           gCurPrio <--  its priority          asynchronous write
```

- **One endless write.** `StartSoundTask` starts an asynchronous write of silence. The task then rewrites that request's
  buffer, length and position while it runs, so the driver moves from sound to sound without
  being restarted.
- **Silence is a sound.** Slot 0 is a silent buffer that plays when nothing else does. Every sound ends in 370 silent
  bytes, a margin of about 3 ticks in which the task, running every 2, can chain the next one.
- **One voice, by priority.** There is no mixing. A sound replaces another only if its priority is higher. Speech is
  150, exits and screams 100, weapons 20. The decision is made in `PlaySound`.
- **The interface is two long integers.** `gCurSound` goes to the task and `gCurPrio` comes back. No locks are
  needed, because each is written with a single store and the game simply polls.
- **Speech is a sentence.** `QueueSpeech` stores two slots, such as "Elf" and "needs food badly", and
  `PlayQueuedSpeech` feeds them one after the other from the frame loop.

The task and its address table live in blocks of their own, not in a CODE segment. Interrupt code must not
move or be unloaded, and a table of absolute addresses spares it from relying on A5. A second interrupt task
centres the mouse whenever play starts. It runs once for each installation.

## 11. Menu mode, input and saved games

### 11.1 Two input models

| | Menu mode | Play mode |
|---|---|---|
| Source | `GetNextEvent` | `GetKeys`, `GetMouse`, `Button`, once per frame |
| Good for | menus, windows, desk accessories | held keys, diagonals, two players on one keyboard |
| Yields to the system | yes, `SystemTask` | no |
| Cursor | arrow | hidden; a sprite marks the mouse direction |

`ACTIVEEN` and `ACTIVEEX` mark the border between the two: they hide and show the cursor, set the event mask, and draw the
panel or the menu bar.

`ReadControls` turns any of the four schemes (mouse, keypad, left keys, right keys) into a direction mask and a fire
flag. Nothing after it knows where the input came from.

The mouse is used as a joystick, not as a pointer to a place: it is centred when play starts, its position is scaled to −3..+3 units,
and the pointer sprite is drawn at that offset from the player. The player walks towards it.

### 11.2 Saved games

A saved game is a memory dump: 29 blocks of globals, 13,923 bytes, written and read in the same order. Because
all state is global and saving is possible only in menu mode, that is between frames, a plain dump is consistent, and the
design gets saving almost for free. The level order, the random extras and the monsters in mid-step are all in it.

The same simplicity is its weakness:

| Property | Consequence |
|---|---|
| No header, version or checksum | any file of type `GNSG` is accepted |
| Blocks are read straight into the live globals | a failed load leaves a mixture of two games |
| `gTreasureClock` is not saved | a game saved in a treasure room resumes with whatever the clock holds |
| `gTwoPlayers` is not saved | the current menu setting stays in force |
| The tile sets are recomputed from `gLevelOrder` | if the level was one of the five skipped records, replaced by a random one, the sets can differ after loading |

Load ends by setting state 5, so a loaded game resumes through the same door as a paused one.

## 12. Memory, files and errors

### 12.1 Memory plan (B&W)

Almost everything large is allocated at start-up and kept. Only the class sounds are replaced, when a class is loaded:

| Block | Bytes |
|---|---:|
| Offscreen buffer | 21,888 |
| Tile, sprite and mask banks, after `ResrvMem(79544)` | 79,544 |
| Fixed sounds and silence | 124,188 |
| Class sounds, per player | 10,584 (Elf) to 22,296 (Wizard) |
| Globals | 24,152 |
| Game segments, CODE 3–6 and 8–12, during play | 83,702 |

The application asks for 675,840 bytes (660 KB). Allocating the graphics up front means that a
shortage shows at start-up, where the program beeps three times and quits, rather than in the middle of a level. Later
allocations are not checked.

**Segments as overlays.** Menu and start-up code (CODE 2, 7) and game code (CODE 3–6, 8–12) take turns.
Each game segment has an empty procedure such as `LOADBLOC`. Calling it makes the Segment Loader read the segment;
`PreloadSegments` calls them all, so that no frame waits for the floppy. Between levels `GameLoop` also unloads the blitters and
the level loader, which gives the music and tile sets room.

### 12.2 Files

| File | Opened | For |
|---|---|---|
| Application resource fork | always open | code, graphics (`maps`), pictures, dialogs, menus |
| `Gauntlet.snds` | start-up, class change, each level's jingle, title, About box | sounds |
| `Level Data` | once per level | one 512-byte record |
| `Gauntlet.maps` | attempted, never present | a leftover: the graphics were moved into the application |
| Saved games | Load and Save | type `GNSG`, creator `IRON` |

### 12.3 Error handling

There is little of it. Missing memory or a missing `Level Data` ends the program. Resource handles are not checked.
In load and save, the tests read `if not err in [0]`, which the compiler takes as `(not err) in [0]`. They
therefore catch only error −1 and let all others pass.

## 13. The Color build

Color is a port, not a rewrite. The game logic is the same source with drawing calls removed; the bottom layer is new.
Of its 188 procedures (inline ones included), 86 are unchanged, 78 changed and 24 new.

| | B&W | Color |
|---|---|---|
| Target | any Mac | a screen set to 16 colours, otherwise it refuses to run |
| Offscreen | 21,888 bytes, 1 bit | 87,552 bytes, 4 bits, in a colour port |
| Frame | shift, repair, draw sprites | redraw all 225 tiles, draw sprites |
| To the screen | `BlockMove` or `CopyBits` | always `CopyBits` |
| Sprites | 32×32 with mask | 16×16 in the file, doubled at load; colour 7 is transparent |
| Floor and wall sets | different bitmaps | also recoloured when loaded: one colour index is replaced |
| Segments | 12 | 11: CODE 5 and 6 merged, the rest moved down by one |

**What the port shows about the design:**

- The separation held where it mattered. Levels, AI, combat and pick-ups carried over almost untouched because they
  speak in units and ids, never in pixels.
- The leak of section 3.2 was the cost. Erase calls were scattered through the rules and had to be taken out one
  by one. Redrawing everything made them unnecessary: simpler code in exchange for more work per frame, on a machine
  that could afford it.
- Storing sprites at 16×16 saved disk space, and doubling them at load left the 32×32 drawing geometry unchanged. In memory
  they take the full size.

Rules that differ are few: the idle timer is reset to 512 instead of 384 when a monster's touch or blow hurts a player,
and play waits for sounds to finish at the end of a level. The full comparison is in
[ANALYSIS.md](ANALYSIS.md#bw-and-color-compared) and [SOURCE.md, section 6](docs/SOURCE.md#6-the-color-build).

## 14. Design assessment

### 14.1 What works well

- **One byte answers most questions.** The grid makes every interaction a constant-time lookup, and the cost of a
  frame hardly depends on how many objects a level has.
- **Work follows the view.** Drawing, AI and spawning are all bounded by 15×15 cells.
- **Graceful load shedding.** Crowds of monsters slow themselves down before they slow the game.
- **One geometry.** A single 3×3 footprint, 8-pixel steps and mask directions remove whole classes of special cases.
- **Derived data.** Wall shapes, shadows and mirrored maps are computed at load time, so level data stays tiny and
  consistent.

### 14.2 What it costs

- **Globals everywhere.** `gState` is written in six segments and the idle timer in four. Nothing but convention
  protects the invariants.
- **Duplicated code.** Player 1 and player 2 have separate variables and near-identical blocks. `MoveShots` contains
  its hit logic twice, and `PickNextLevel` and `LoadTreasureRoom` share most of their lines.
- **Magic numbers.** Ids, tiles and sounds appeared as literals in the recovered program. The recreation
  names the states, grid ids, monster types, shot kinds, tiles, sound slots and control schemes; directions and
  character classes are still numbers. The ranges in
  section 5.3 are repeated in dozens of `case` statements.
- **Mixed responsibilities.** `GameLoop` sets up levels, schedules, draws, spawns, animates and keeps time.

### 14.3 Defects that follow from the structure

These are in the original and are reproduced on purpose. Other bugs are in ANALYSIS.md and SOURCE.md.

| Defect | Root cause |
|---|---|
| Animated tiles seen across the sideways wrap are written outside `gMap`, into `gLevelOrder` and beyond | the drawing loop runs past 31; the read is wrapped, the write is not |
| Magic does not harm generators across the wrap, but still scores | the same: an unwrapped index |
| With two players on either side of the wrap the view follows the wrong midpoint | coordinates averaged without wrapping |
| A sprite leaving the view at the bottom left corner writes to low memory | 49 hand-written cases, two without the buffer address |
| A dead player without keys leaves "bones" that spawn ghosts | bones are id 19, and 17–31 are generators |
| Bullseye sets shot power from shot speed | copy and paste between similar lines |
| Poison removes a power's icon, never its effect | slots 1–6 compared with item ids 11–16 |
| Every level load leaks 512 bytes | `LoadLevel` allocates its record buffer and never disposes it |
| Loading a one-player game loads graphics for class 4, which does not exist | "nobody" is a class value that one `case` forgets |

Several come from two sources: modular coordinates that each caller has to wrap by hand, and numbers whose meaning
depends on context.

## 15. Where to change what

| To change | Look at |
|---|---|
| Frame rate | the `TickCount + 6` at the top of the frame loop, `GameLoop` |
| Class values, starting health | the hex strings in `InitPlayerClass` (CODE 7) |
| Monster behaviour | `UpdateMonsters`, `MonsterStepChase` (CODE 10) |
| Spawn rate | `Random mod 12` in `GameLoop`; strength in `GeneratorSpawn` (CODE 12) |
| Item effects | `PickupItem` (CODE 11) |
| What shots do | `MoveShots` (CODE 12), both halves |
| Idle timer | `gIdleTimer` in CODE 10, 11 and 12 |
| Order and frequency of levels | `InitNewGame` (CODE 7), `PickNextLevel` (CODE 9), state 4 in `GameLoop` |
| Maps | `level_editor.html`, or `data/levels.txt` |
| Graphics | `src/rsrc/*.png`, `src_color/rsrc/*.png` |
| Sounds | `sounds/*.wav`; slots and priorities in `LoadSounds` (CODE 2) |
| Keys | `ReadControls` (CODE 11) |

A new kind of object touches the most places: an id in the grid, the decoder in CODE 9, the sprite tables in CODE 2, the
drawing pass in CODE 12 and `REFRESHS` in CODE 6, and each `case` on ids in CODE 10, 11 and 12. The ids 1–255 are
almost all taken; 225–249 are free.

Any change makes the build differ from the original disks, and the build will report that. See
[README.md](README.md#building).
