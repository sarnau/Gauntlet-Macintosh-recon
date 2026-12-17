# Color CODE 2 notes

Status: all 25 procedures `same`; `CODE_2.bin` is byte-identical to the original (13016/13016),
built with `sh tools/build_gauntlet.sh --slot 1 --color --mine 02 --seg 02 --procs` against the
current `src_color/Gauntlet.pas` (no global changes needed).

## What the Color procedures do
- `LoadMap` (JT[49], new): expands a 16-px-wide 4-bit strip (`rows` 16x16 frames) to 32x32 frames
  with CopyBits from gPort5F5C to gPort5FC8 (2x scaling), then restores the two ports.
  Signature is now `LoadMap(src: Handle; var dest: longint; rows: integer)` (only CODE 2 calls it).
- `S02_225C` (LoadPlayerClass): only the Pic maps (via LoadMap), no Shd; file `M2Gauntlet.maps`.
- `SelectFloorSet`/`SelectWallSet`: 4-bit tiles (288 bytes), then recolour nibble 4 -> 8-n
  (floor) or nibble 10 -> n+9 (walls).
- `AllocOffscreen` (JT[47]) is now the "only runs with sixteen colors" dialog 3000.
- `InitGlobalsAndTileTable` (JT[50], new): OpenCPort on the five ports, pixelSize check,
  gOffPort 512x342 pixmap (rowBytes $8100), window rect = gOffPort.portRect centred, NewWindow.
- `C02_0C82` (JT[51]) = B&W InitGlobalsAndTileTable with 4-bit sizes and no Shd buffers.
- `LoadMaps`, `LoadSounds` (new slot order), `C02_2E3E` (dead: `abs(Random) mod n`),
  `C02_2E66` (palette from 'CLUT' 1000+g6039 with ProtectEntry/SetEntries), `S02_31B6`
  (title: PICT 9005 via gPort6034 into the offscreen, PICT 12000 into the window), `S02_327A`.

## Findings
- Turbo 1.1's QuickDraw unit has Color QuickDraw: `CGrafPort`, `PixMap`, `OpenCPort`, `GetCTable`,
  `ProtectEntry` ($AA3D), `SetEntries` ($AA3F), `CSpecArray` all compile.
- `with gPortX do portPixMap^^.bounds` gives exactly the original `movea 2(a2); movea (a0)` code.
- A CGrafPort passed as BitMap (`pea port+2`) is `GrafPort(gPortX).portBits` (same-size var cast);
  `with CGrafPort(gOffPort) do` works too.
- `SetEntries(0, 15, CSpecPtr(h^)^)` pushes `h^` (the resource start, ctSeed included).

## Requests to coordinator
1. `g6042: array[0..7] of SignedByte` (A5-24642) -> `gWindowRect: Rect;` (CODE 2 uses `Rect(g6042)`:
   `:= gOffPort.portRect`, OffsetRect, NewWindow bounds). Same size, no offsets move.
2. Optional renames (types unchanged): `g6039` -> `gPaletteID` (CLUT id - 1000; 1 = game palette),
   `gPort5E84` -> `gScreenPort`, `gPort5F5C` -> `gSpritePort` (32x32), `gPort5FC8` -> `gTilePort`
   (24x24), `gPort6034` -> `gSmallPort` (16x16 / title scratch).
3. Optional procedure renames: JT[41] `C02_2E66` -> `SetGamePalette` (seg06 calls it),
   JT[47] `AllocOffscreen` -> `NeedSixteenColors`, JT[50] `InitGlobalsAndTileTable` -> `OpenColorPorts`,
   JT[51] `C02_0C82` -> `InitGlobalsAndTileTable`, JT[49] `LoadMap` -> `ExpandSprites`.
4. Names declared in seg02.inc: type `CSpecPtr` (could clash in a full build if another file declares it).
