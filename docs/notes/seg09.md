# CODE 9 notes (seg09 agent)

## Requests to coordinator

src/seg09.inc needs these global changes in src/Gauntlet.pas. Until they are merged, seg09.inc
does not compile against src/Gauntlet.pas; the private build `build/work_seg09/build.sh`
applies exactly these edits (`build/work_seg09/patch_globals.py`) to a copy.
Total globals size is unchanged by every one of them.

1. **g_DirVectors** (A5-20476) is `array[0..7] of Point` (32 bytes, -20476..-20445; dir*4, .v at +0
   added to y, .h at +2 added to x; the A5-20474 accesses are `.h`). Replace
   `g4FFA: array[0..43] of SignedByte; g_DirVectors: array[0..1] of SignedByte;` with
   `x4FFA: array[0..13] of SignedByte; g_DirVectors: array[0..7] of Point;`
2. **g_CellToPixel** (A5-20724) is `array[0..43] of integer` (88 bytes, -20724..-20637; cell -> collision
   unit, initialised in CODE 2 by `for i := 0 to 45 do g_CellToPixel[i] := i*3`, which overruns by 2;
   g50F0 = [2] and g50D0 = [18] are constant-index accesses). Replace
   `x50CE, g50D0, x50EE, g50F0, g_CellToPixel` with `g_CellToPixel: array[0..43] of integer;`
3. **g53FA/g53F8** (A5-21498/-21496) are one `Point`, the player start cell (SetPt(pt, x, y) in
   PlaceObjectCode; .v mirrored in MirrorMapA, .h in MirrorMapB). Replace both with
   `gStartCell: Point;  { A5-21498 }` (other segments then use gStartCell.v / gStartCell.h).
4. **gCollision** (A5-10690) elements are unsigned bytes (read as `moveq #0; move.b`):
   `gCollision: packed array[0..95, 0..95] of 0..255;`
5. **gColTable** (A5-21302 virtual origin) is `array[-96..192] of integer` (578 bytes, -21494..-20917:
   CODE 2 fills it with `for i := -96 to 192 do T[i] := (i + 96) mod 96`; CODE 9 uses
   `gColTable[96 - gMonsters[m].mY]`). Replace `x5322, gColTable, x53F6` with
   `gColTable: array[-96..192] of integer;` (CODE 10 JT[166] still compiles the same: same origin).
6. **gScrollY/gScrollX** (A5-21502/-21500) are one `Point` (PickNextLevel/LoadTreasureRoom do
   `SetPt(gScroll, ...)` with `pea -21502(A5)`). Replace both with `gScroll: Point;  { A5-21502 }`;
   old gScrollY = gScroll.v, gScrollX = gScroll.h. CODE 10 JT[166] (matched) then reads `gScroll.h`
   instead of `gScrollX` (same bytes, checked in the private build).
7. **PlayerRec** +26/+28 (y, x) is also a `Point` (`SetPt(pPos, ...)` with `pea 26(A2)`). To keep the
   existing names, make the tail a variant:
   `case integer of 0: (y, x: integer; pHealth: longint; pScore: longint); 1: (pPos: Point);`
   (replacing the three lines `y, x`, `pHealth`, `pScore`; size stays 38).
8. **g53FF/g5400** (A5-21503/-21504) are booleans (`:= true`, `:= not BitTst(...)`, `and.b` with a
   comparison): `gTopWall: boolean;  { A5-21503 }` and `gLeftWall: boolean;  { A5-21504 }`
   (top border wall always drawn; left border wall when byte 1 bit 7 of the level record is clear).
9. **IsArea2x2Free** (CODE 8 JT[127]) returns `boolean` (`or.b (sp)+,d3` in an `until ... or ...`).
   Its forward declaration in seg08.inc becomes `function IsArea2x2Free(p1, p2: integer): boolean;`;
   the stub callers in seg10/seg12 (`sL := IsArea2x2Free(0, 0)`) need `ord(...)`.

`build/work_seg09/patch_globals.py <dir>` applies 1-9 to a copied src dir (Gauntlet.pas and the
seg08/10/12 stubs); `build/work_seg09/build.sh` is the slot-7 `--mine 09` build with it.
With them CODE 9 comes out byte-identical (all 18 procedures `same`, CODE_9.bin = original).

## Findings (Turbo 1.1)

- `absolute` only takes a constant address ("Constant expected"); a variable typecast needs equal
  sizes ("Invalid type cast argument"). So a global cannot be re-typed locally.
- A `case` whose last arm is followed by `otherwise` with an empty statement emits a dead
  `BRA *+2` after the last arm; without `otherwise` it does not. CODE 9 has both kinds.
- `ord4(n - 1) shl 9` gives `subq; ext.l; moveq #9,d1; lsl.l d1,d0`.
- Unused locals: LoadLevel, PickNextLevel and LoadTreasureRoom have gaps in their frames
  (a 254/256-byte block and some words); they are declared as `unusedN` to get the offsets.
- `gMap[18, 2] := 0` compiles to `clr.b -896(A5)` (constant index folded into the A5 offset).

## Merge status (integration pass)
The requests above are merged into src/Gauntlet.pas (or deliberately not applied). The file now compiles
against it unchanged in bytes, and its copy in research/recreation/bw/stubs/ is the real file. See docs/notes/merge_renames.md
(renames g5E32 -> gOffscreen, g5E36 -> gScreenBase, g5E2E -> gWindow, g5E53 -> gDirectScreen, g5404 -> gFrameCount,
g5C80 -> gCurSound, g5C84 -> gCurPrio; gDirProbes; booleans g5CFD/g5CFE; MoveActor var params).
