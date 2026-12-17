# CODE 11 notes (src/seg11.inc)

Status: CODE 11 is byte-identical (17/17 procedures `same`, 11536/11536 bytes;
`cmp build/out_mvm8/Gauntlet/CODE_11.bin resources/d1_Gauntlet/CODE_11.bin` passes).

## Turbo facts learned here
- A variable typecast `T(v)` is accepted only when `SizeOf(T) = SizeOf(v)` ("Invalid type cast
  argument" otherwise). `absolute` takes only a constant address. So a mis-typed global can be
  viewed through a same-size type; a virtual origin can be shifted by choosing the array's low
  bound (e.g. `Probes = array[12..12, 1..3]` cast of the 12-byte g5008 reaches the table at A5-20632).
- Inside a record, an `array of SignedByte` field is word-aligned (use separate byte fields).
- `KeyMap` is 128 bytes (one byte per key), passed by value = copied by the callee (`dbf` loop).
- `exit` inside FOR loops: each exit gets its own `move.l (sp)+,d7; bra` pad after the procedure body.
- Lines of ~130 characters give "Line too long"; 126 is fine.
- With `with gPlayers[p] do`, parameters named `x`/`y` are shadowed by the record fields:
  the original's parameter names differ (here ux/uy).

## Requests to coordinator
1. **g_TilePtrByCell** (A5-21770): `array[0..62] of longint` (or Ptr) — tile pointer per cell value.
   Then `g5426` (A5-21542) is `g_TilePtrByCell[57]` and disappears (used in IdleWallsToExits).
   Now: `LongTable(g_TilePtrByCell)[cell]` with `LongTable = array[0..21] of longint`.
2. **g51B4** (A5-20916, 192 bytes): `gUnitToCell: array[0..95] of integer` (unit -> map cell).
   Now: `PixTable(g51B4)[u]`.
3. **Probe table** at A5-20632..-20477 (156 bytes = g5098..g508E + g5008; g509A/g509C at
   -20634/-20636 are only its virtual origin): `gDirProbes: array[0..12, 1..3] of record dy, dx: integer end`
   (or `of Point`, then dy = .v, dx = .h). The three cells in front of a 2x2 actor per direction.
   Now: `Probes(g5008)[dir, k].dx` with `Probes = array[12..12, 1..3] of ProbeRec`.
4. **ShotRec** (12 bytes): fields used here: +0 kind (SignedByte, 0 = free), +6 pos: Point,
   +10 dir (SignedByte), +11 (SignedByte). Suggested
   `ShotRec = record sKind, sF1, sF2, sF3, sF4, sF5: SignedByte; sPos: Point; sDir, sF11: SignedByte end`.
   Now: `ShotView(gShots[player])`.
5. **g5CFD / g5CFE** (A5-23805/-23806): `boolean` (player 1 / player 2 active). Used with `and`/`or`
   as booleans; now `boolean(g5CFD)`. g5E1A/g5E1B (A5-24090/-24091) are the control schemes of
   players 1/2 (0 mouse, 1 right keys, 2 keypad, 3 left keys).
6. **S08_13E2** (JT[133]) returns `boolean` (used in `and` and as an `if` condition); now
   `boolean(S08_13E2(...))`. It tests whether a 2x2 actor can stand at (x, y).
7. **LaunchProjectile** (JT[132]) last parameter is a `Point` (called with `pPos`); now `longint(pPos)`.
8. **MoveActor** (JT[129]): p1/p2 are `var x, y: integer` most likely (called with `@x, @y` of the
   player record); Ptr works byte-identically as is.
9. Names (globals): g5D0E idle timer; g5D06/g5D08 per-player transporter/freeze delay;
   g5D04 next level number; g5CF3 treasure-room flag; g5CF8/g5CFA treasure counters of players 1/2;
   g5E16/g5E18 mouse position (units); g4260 rotation table (next direction clockwise).
10. Procedure names (my segment, other files reference only S11_2A4A): S11_2A4A = `ReadInputAndMovePlayers`
    (referenced by main's UnloadSeg; rename if you like). S11_0D52 is now `ReadControls`, the dead
    S11_0B8C is `ProbeForTarget`, S11_0010 is `OpenDoorCell`.

## Merge status (integration pass)
The requests above are merged into src/Gauntlet.pas (or deliberately not applied). The file now compiles
against it unchanged in bytes, and its copy in research/recreation/bw/stubs/ is the real file. See docs/notes/merge_renames.md
(renames g5E32 -> gOffscreen, g5E36 -> gScreenBase, g5E2E -> gWindow, g5E53 -> gDirectScreen, g5404 -> gFrameCount,
g5C80 -> gCurSound, g5C84 -> gCurPrio; gDirProbes; booleans g5CFD/g5CFE; MoveActor var params).
