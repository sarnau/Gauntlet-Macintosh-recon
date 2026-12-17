# CODE 2 notes

Status: all 23 procedures `same`, CODE_2.bin byte-identical to the original (13190/13190),
built with `build/work_seg02/build.sh` (= `--slot 1 --mine 02`, plus the globals below).

`src/seg02.inc` uses the globals requested below. It does **not** compile against the current
`src/Gauntlet.pas` until they are merged (Turbo's `absolute` only takes constant addresses, and
casts between types of different sizes are "Invalid type cast argument", so there is no
byte-neutral work-around inside the include file).

`build/work_seg02/patch_globals.py <in> <out>` applies exactly these changes to Gauntlet.pas;
`build/work_seg02/Gauntlet.pas.diff` is the resulting diff against the skeleton.

## Requests to coordinator

### 1. New type (in the `type` section)

    SpriteSet = array[0..12, 0..6] of longint;  { [direction mask, animation frame] -> address; 364 bytes }

### 2. Globals (each replacement covers exactly the A5 range of the lines it replaces)

| Replace lines | With | A5 range | Evidence (CODE 2) |
|---|---|---|---|
| `x29F2` .. `g4252` | `gPointerPic: array[0..12] of longint;` `gPointerShd: array[0..12] of longint;` `gShotPic: array[0..7, 0..12] of longint;` `gShotShd: array[0..7, 0..12] of longint;` `gMonPic: array[0..6] of SpriteSet;` `gMonShd: array[0..6] of SpriteSet;` `gObjPic: array[0..31] of longint;` `gObjShd: array[0..31] of longint;` (in this order) | -16978 .. -10691 | frame tables filled in InitGlobalsAndTileTable: shots `lea -11210/-11626 + type*52 + dir*4`, monsters `lea -14174/-16722 + kind*364 + dir*28 + f*4`, objects `lea -16850/-16978 + i*4`, pointer `lea -10742/-10794 + dir*4` |
| `g51B4` | `g51B4: array[0..95] of integer;` (retype only; the casts in seg08/seg11 still fit, 192 bytes) | -20916 .. -20725 | `for i := 0 to 95 do g51B4[i] := i div 3` |
| `g540A` .. `g_TilePtrByCell` | `g_TilePtrByCell: array[0..64] of longint;` | -21770 .. -21511 | tiles 0..62 = base + n*72; [63] NumberMaps, [64] SymbolMaps |
| `g5676` .. `g5ABA` | `gHeroPic: array[1..2] of SpriteSet;` `gHeroShd: array[1..2] of SpriteSet;` | -23226 .. -21771 | `lea -22862/-23590 + player*364 + dir*28 + f*4` |
| `g5B08` | `gResRef: integer;` | -23304 | `OpenResFile('Gauntlet')` / `CloseResFile` |
| `g5B0A` .. `g5B84` | `gSoundBufs: array[0..30] of Ptr;` | -23428 .. -23305 | sound slots 0..30 (`for i := 0 to 30 do gSoundBufs[i] := nil`) |
| `g5B88` .. `g5C00` | `gSoundPrio: array[0..30] of longint;` | -23552 .. -23429 | priority per slot |
| `g5C04` .. `g5C7C` | `gSoundLen: array[0..30] of longint;` | -23676 .. -23553 | `GetPtrSize` per slot |
| `g5C86` | `gOldSoundVol: integer;` | -23686 | `GetSoundVol`/`SetSoundVol` |
| `g5CD6` | `gSoundPB: ParamBlockRec;` | -23766 (80) | `with` fields ioCompletion/ioRefNum/ioBuffer/ioReqCount, `PBWrite` |
| `g5CE4` .. `g5CF2` | `gSoundVBL: VBLTask;` `gMouseVBL: VBLTask;` | -23794 .. -23767 | `VInstall`/`VRemove`, qType/vblAddr/vblCount/vblPhase |
| `g5E14` | `gSaveName: Str255;` | -24084 | `:= 'Gaunt Save'` |
| `g5E16` .. `g5E18` | `gMousePt: Point;` (seg11 uses g5E16/g5E18 -> `gMousePt.h`/`.v`) | -24088 | `SetPt(gMousePt, 0, 0)` |
| `g5E2A` .. `g5E53` | `g5E2A: integer;` `g5E2E: WindowPtr;` `g5E32: longint;` `g5E36: longint;` `gOffBits: BitMap;` `gScreenBits: BitMap;` `g5E53: SignedByte;` | -24147 .. -24105 | names kept where other files use them (seg04 uses g5E32 as longint; seg05 uses `g5E53 <> 0`; `WindowPtr(g5E2E)`/`GrafPtr(g5E2E)` casts elsewhere still compile). gOffBits is the name seg05 already uses |

Other segments that use the old names will need: `g5E16`/`g5E18` -> `gMousePt.h`/`.v`;
`g540E`/`g540A`/`g54B2`/`g546A`/`g5426` -> `g_TilePtrByCell[63]/[64]/[22]/[40]/[57]`;
`g5B0C`..`g5B20` -> `gSoundBufs[n]`;
`g5C80`, `g5C84` keep their names. The `aNN`-only names inside these ranges (g2BCA, g375E,
g5C26, g509A ...) are virtual origins of the arrays above, not variables.

Already merged and used as is: `g_CellToPixel: array[0..43] of integer` (CODE 2 writes [0..45]
with {$R-}, same bytes), `gColTable: array[-96..192] of integer`, `g_DirVectors`.

Conflicts to resolve: seg05/seg06 use `gOffscreen` (Ptr) and seg04 uses `g5E32` (longint) for the same
global; CODE 2 uses `g5E32` (longint) for now and would equally compile with `gOffscreen: Ptr`
(`BlockMove(h^, gOffscreen, ...)`, `gOffscreen := NewPtr(21888)`). seg07/08 cast `g5B84`/`g5B0C`/
`g5B10`/`g5C00`/`g5C7C` (now `gSoundBufs[0]`/`[30]`... `gSoundPrio`/`gSoundLen`); seg11 uses `g5426`
(= `g_TilePtrByCell[57]`); seg08/seg11 cast `g_TilePtrByCell` to 88-byte types (TP8, LongTable)
that no longer fit once it is `array[0..64] of longint`.

Note: `g5098` (-20632, 30 longs via StuffHex), `g5008` (-20488, 3 longs), `g4260` (-16992, 13 bytes),
`g_DirRotations` (-17096, 104 bytes), `g_DirVectors` (-20476, 13 x (dy, dx) integers) are only
filled with `StuffHex(@g, ...)` here, so CODE 2 does not care about their types.

### 3. Forward declarations

Only parameter *names* changed (types unchanged): `S02_225C(player: integer; cls: SignedByte)`,
`SelectFloorSet(n: integer)`, `SelectWallSet(n: integer)`.

Suggested real names for the cross-segment procedures (not renamed yet; other files call them):
JT[38] S02_327A = `StartUp`, JT[39] S02_3356 = `ShutDown`, JT[40] S02_337E = `LoadSeg02` (empty),
JT[41] S02_225C = `LoadPlayerClass`, JT[44] S02_31B6 = `ShowTitleScreen`,
JT[45] S02_3006 = `CopyWindowToOffscreen`, JT[46] S02_3030 = `CopyOffscreenToWindow`,
JT[47] S02_2E9C = `StartSound`, JT[48] S02_2EEC = `StopSound`.

### 4. Names declared in seg02.inc that could clash in a full build

`LongPtr`, `ByteBuf`, `ByteBufPtr` (types), `GetScreenBase` (inline function `MOVE.L $824,(SP)`).

## Findings
- Byte loop counters (SmallInt) compile to `sub.b`/`subq.b #1; bcc` instead of `dbf`.
- A byte store of 128 needs an element type `0..255` in a packed array (`move.b #$0080`);
  `SignedByte := -128` gives `move.b #$FF80`.
- `ord(pointer)` gives a longint with no code; `LongPtr(longint)` and `ProcPtr(Ptr)` casts are free.

## Merge status (integration pass)
The requests above are merged into src/Gauntlet.pas (or deliberately not applied). The file now compiles
against it unchanged in bytes, and its copy in research/recreation/bw/stubs/ is the real file. See docs/notes/merge_renames.md
(renames g5E32 -> gOffscreen, g5E36 -> gScreenBase, g5E2E -> gWindow, g5E53 -> gDirectScreen, g5404 -> gFrameCount,
g5C80 -> gCurSound, g5C84 -> gCurPrio; gDirProbes; booleans g5CFD/g5CFE; MoveActor var params).
