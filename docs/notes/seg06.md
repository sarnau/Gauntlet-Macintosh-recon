# CODE 6 (seg06.inc): screen, HUD, floor/wall loaders, digits, intro/treasure screens

Status: all 27 procedures `same`, CODE_6.bin byte-identical to the original (10912/10912),
built with `build/work_seg06/b.sh` (slot 4, `--mine 06`-style build with a patched Gauntlet.pas).

`src/seg06.inc` uses the globals of the **CODE 2 proposal** (docs/notes/seg02.md, section 2,
current version with `g51B4`/`gMousePt`/`g5E2E`..`g5E53` kept as there). It does **not** compile
against the current `src/Gauntlet.pas` until those are merged.

- `build/work_seg06/b.sh`: copies src + stubs, uses `build/work_seg06/Gauntlet.pas`
  (= `python3 -I build/work_seg02/patch_globals.py src/Gauntlet.pas build/work_seg06/Gauntlet.pas`)
  and `build/work_seg06/fixstubs.py` (renames g540E/g540A/g54B2/g546A/g5426 -> g_TilePtrByCell[n],
  g5E16/g5E18 -> gMousePt.h/.v and drops `X(g_TilePtrByCell)` casts in the copied stubs only).

## Requests to coordinator

Merge the CODE 2 globals requests (docs/notes/seg02.md section 2). CODE 6 needs exactly these of them:

| Name used in seg06.inc | Declaration (seg02 proposal) | Used for |
|---|---|---|
| `SpriteSet` (type) | `array[0..12, 0..6] of longint` | |
| `gPointerPic[0]`, `gPointerShd[0]` | `array[0..12] of longint` at A5-10742 / -10794 | SHOWPOIN (old g29F6 / g2A2A) |
| `gMonPic`, `gMonShd` | `array[0..6] of SpriteSet` at A5-14174 / -16722 | REFRESHS `gMonPic[mType][mDir, mState]` |
| `gObjPic`, `gObjShd` | `array[0..31] of longint` at A5-16850 / -16978 | REFRESHS `gObjPic[SignedByte(obj)]` |
| `g51B4` | `array[0..95] of integer` (retype only) | pixel -> cell, DRAWSCRE/REFRESHS/ERASESPR |
| `g_TilePtrByCell` | `array[0..64] of longint` at A5-21770 | tiles; [22] = walls (old g54B2), [63] = digit glyphs (old g540E), [64] = symbol glyphs (old g540A) |
| `gHeroPic`, `gHeroShd` | `array[1..2] of SpriteSet` at A5-22498 / -23226 | REFRESHS `gHeroPic[1][pF2, pF1]` |
| `gMousePt` | `Point` at A5-24088 (old g5E18 = .v, g5E16 = .h) | SHOWPOIN `GetMouse`/`SetPt`, HIDEPOIN |

Already merged and used: `gScroll`, `g_CellToPixel: array[0..43] of integer`, `gColTable`,
`gCollision: packed array of 0..255`.

Suggested names (not required, casts are used meanwhile): `g5E53` = gDirectScreen (boolean),
`g5E36` = gScreenBase, `g5E32` = gOffscreen (longint; seg04/06 do arithmetic on it),
`g5E2E` = gWindow, `g5D10` = hidden-potion level flag, `g5D13` = shots-affect-players flag,
`g5CFB`/`g5CFC` = hurt / stun, `g5CF8`/`g5CFA` = treasure bonus P1/P2, `g5CFD`/`g5CFE` = no-bonus
P1/P2, `g5D02` = level number, `g5CF3` = treasure level, `g5E1A` = mouse player is player 2.

Procedure names that could be renamed (other segments call them; JT unchanged):
DRAWSCOR..REQUESTS keep their MacsBug 8 letters. Parameter names only changed:
`LOADWALL(wallSet)`, `LOADFLOO(floorSet)`, `ERASESPR(h, v)`, `DRAWCLOC(seconds)`,
`INTROSCR(level)`, `DRAWITEM/ERASEITE(kind: SignedByte; n, player: integer)`.

Global names declared in seg06.inc (could clash in a full build): inline procedures
`CopyDigit`, `OrGlyph`, `AndGlyph`; `CrsrStatePtr` is local to ACTIVEEX.

## Findings (Turbo 1.1)

- `SetEventMask` (OSIntf inline `move.w (sp)+,$144`), `GetFNum`, `DrawMenuBar` are available as is.
- QuickDraw `white` = A5-12, `black` = A5-20.
- Indexing a longint table with `SignedByte(wordVar)` gives the `ext.w` seen in REFRESHS
  (`gObjPic[SignedByte(obj)]`); a plain word index into `array[1..31]` gives none.
- `case` on a SignedByte parameter compiles to `move.b; cmpi.b` per label; `11, 12, ..., 16` is a
  `beq` chain, not a range.
- Unused locals (4-byte gaps between Str255 and Rect in INTROSCR/TLINTRO/TLAFTER, an extra
  word/Rect in LOADWALL/LOADFLOO/ACTIVEEN/ACTIVEEX/REQUESTS/DRAWITEM/ERASEITE) are declared as `unused`.
- Original bugs kept: INTROSCR and SPLASHSC call `DRAW4DIG(level, g5E32 + 20792)` for levels >= 100,
  but DRAW4DIG adds g5E32 itself.

## Merge status (integration pass)
The requests above are merged into src/Gauntlet.pas (or deliberately not applied). The file now compiles
against it unchanged in bytes, and its copy in research/recreation/bw/stubs/ is the real file. See docs/notes/merge_renames.md
(renames g5E32 -> gOffscreen, g5E36 -> gScreenBase, g5E2E -> gWindow, g5E53 -> gDirectScreen, g5404 -> gFrameCount,
g5C80 -> gCurSound, g5C84 -> gCurPrio; gDirProbes; booleans g5CFD/g5CFE; MoveActor var params).
