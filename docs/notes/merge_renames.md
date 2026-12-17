# Globals merge: renamed and retyped names

The merge folded the global requests of CODE 2, 6, 7, 8, 9, 10 and 11 into `src/Gauntlet.pas`.
The total size of the globals is unchanged (24152 bytes).

**Verified:** one build (`tools/build_gauntlet.sh --slot 1 --mine 08`, with every other segment taken from
`research/recreation/bw/stubs/`) is byte-identical for CODE 1, 2, 4, 6, 7, 8, 9, 10 and 11.

**Owners:**
- The finished include files (seg02, 04, 06, 07, 08, 09, 10, 11) are now owned by the coordinator or integrator.
- Their copies in `research/recreation/bw/stubs/` are the real files.
- `build/work_seg04/gen.py` was updated too, so regenerate seg04.inc with it.

**Obsolete builders:** these private builders patch a copy of Gauntlet.pas with requests that are now merged. They are obsolete, so use `tools/build_gauntlet.sh --mine NN`.
- `build/work_seg02/build.sh`, `patch_globals.py`
- `build/work_seg06/b.sh`, `fixstubs.py`
- `build/work_seg09/build.sh`, `patch_globals.py`

The backups from before the merge are in `build/merge/`.

## Impact on the unfinished files (checked against the merged Gauntlet.pas)

| File | State |
|---|---|
| `src/seg03.inc` | Compiles. CODE 3 is byte-identical (4910/4910, `--mine 03`, slot 3). Nothing to change. |
| `src/seg05.inc` | Compiles. CODE 5 is byte-identical (2120/2120, `--mine 05`, slot 4). Nothing to change. |
| `src/seg12.inc` | **Does not compile.** The first error is "Unknown identifier" at `g5C80`. Change these lines: `g5404` (lines 395, 406, 425, 480, 500, 556), `g5C80` (333, 341, 342), `g5C84` (335, 336, 459), `g5CFD`/`g5CFE` integer uses (437, 444, 482, 486, 591, 593). The casts `boolean(g5CFD)`/`boolean(S08_13E2(..))` at lines 36-38, 129 and 256 still compile; dropping them gives the same bytes in seg06/08/11. |

## Renames (old name -> replacement expression)

### Merged in this pass (after the CODE 2/9 proposals)

| Old | New | Note |
|---|---|---|
| `g5E32` (longint) | `gOffscreen` (longint) | Offscreen buffer base. **Decision:** renamed everywhere (seg02/03/04/05/06 already used or now use `gOffscreen`). The type stays `longint` because seg03/04/05/06 do arithmetic on it. |
| `g5E36` | `gScreenBase` (longint) | |
| `g5E2E` (Ptr) | `gWindow` (WindowPtr) | `GrafPtr(gWindow)` casts still compile. |
| `g5E53` | `gDirectScreen` (SignedByte) | Kept a byte, because seg05 tests `gDirectScreen <> 0`. |
| `g5404` | `gFrameCount` | Frame counter. |
| `g5C80` | `gCurSound` | Sound slot to play; the VBL task counts it down. |
| `g5C84` | `gCurPrio` | Priority of the sound that is playing. |
| `g5CFD`, `g5CFE` (SignedByte) | **same names, now `boolean`** | `:= 0`/`:= 1` become `:= false`/`:= true`. `x <> 0` becomes `x`, and `x = 0` becomes `not x`. Both give the same `tst.b`. |
| `g42C6` + `g_DirRotations` | `g_DirRotations: array[0..12, 0..7] of SignedByte` | `RT10(g42C6).rows[d, 0]` becomes `g_DirRotations[d, 2]`. |
| `g5008`, `g508E`..`g509C` | `gDirProbes: array[0..12, 1..3] of DirProbe` (`DirProbe = record dy, dx: integer end`) at A5-20632, virtual origin A5-20636, plus the pad `x509C` | `Probes(g5008)[d, k].dx` becomes `gDirProbes[d, k].dx`. `PB8(g5008)[d].dx0/dy0/dx1/dy1/dx2/dy2` becomes `gDirProbes[d, 1].dx` / `[d, 1].dy` / `[d, 2].dx` and so on. `@g5098` becomes `@gDirProbes[0, 1]`, and `@g5008` becomes `@gDirProbes[12, 1]`. |

### From the CODE 2 proposal (docs/notes/seg02.md section 2)

| Old | New |
|---|---|
| `g_TilePtrByCell` (88 bytes) | `g_TilePtrByCell: array[0..64] of longint`. Same-size casts such as `TP8(...)`/`LongTable(...)` no longer compile, so drop them. |
| `g540A`, `g540E`, `g5426`, `g546A`, `g54B2` | `g_TilePtrByCell[64]`, `[63]`, `[57]`, `[40]`, `[22]` |
| `g51B4` (bytes) | `g51B4: array[0..95] of integer` (same name). `WT8(..)`/`PixTable(..)` casts are no longer needed. |
| `g29F6`, `g2A2A` | `gPointerPic[0]`, `gPointerShd[0]` |
| `g2B92`, `g2BCA` | `gShotPic[1, 1]`, `gShotPic` (virtual origin) |
| `g2D32`, `g2D6A` | `gShotShd[1, 1]`, `gShotShd` |
| `g2EBA`, `g3026`, `g3192`, `g32FE`, `g346A`, `g35D6`, `g3742` | `gMonPic[6..0][1, 0]` (in that order) |
| `g374A`, `g374E`, `g3752`, `g3756`, `g375A`, `g375E` | `gMonPic[0][0, 5..0]` |
| `g38AE`..`g4136`, `g413E`..`g4152` | The same pattern in `gMonShd` |
| `g4182`, `g41CE`, `g41D2` | `gObjPic[20]`, `gObjPic[1]`, `gObjPic[0]` |
| `g4202`, `g424E`, `g4252` | `gObjShd[20]`, `[1]`, `[0]` |
| `g57E2`, `g5676` | `gHeroPic[1]`, `gHeroPic[2]` (`SpriteSet = array[0..12, 0..6] of longint`) |
| `g5ABA`, `g5932`..`g594E` | `gHeroShd[1]`, and `gHeroShd[2][1, 0]` .. `gHeroShd[2][0, 0]` |
| `g5B08` | `gResRef` |
| `g5B84`, `g5B10`, `g5B0C` | `gSoundBufs[0]` (or the whole array), `gSoundBufs[29]`, `gSoundBufs[30]`. `SH8(g5B84).h[n]` becomes `gSoundBufs[n]`. |
| `g5C00`, `g5B8C`, `g5B88` | `gSoundPrio[0]` (or the whole array), `[29]`, `[30]`. `SP8(g5C00)[n]` becomes `gSoundPrio[n]`. |
| `g5C7C`, `g5C08`, `g5C04` | `gSoundLen[0]` (or the whole array), `[29]`, `[30]` |
| `g5C86` | `gOldSoundVol` |
| `g5CD6` | `gSoundPB` (ParamBlockRec) |
| `g5CE4` | `gSoundVBL` (VBLTask) |
| `g5CF2`, `g5CE8` | `gMouseVBL`, `gMouseVBL.vblCount` |
| `g5E14` | `gSaveName` (Str255) |
| `g5E16`, `g5E18` | `gMousePt.h`, `gMousePt.v` |
| `g5E44`, `g5E40`, `g5E3E` | `gOffBits`, `gOffBits.rowBytes`, `gOffBits.bounds` |
| `g5E52`, `g5E4E` | `gScreenBits`, `gScreenBits.rowBytes` |
| `g5C0A`..`g5C26`, `g509A`, `g509C` etc. | These were only virtual origins of the arrays above, not variables. |

The CODE 9 merge (already in place before this pass) brought in:
- `gScroll` (Point; `gScrollY`/`gScrollX` become `.v`/`.h`)
- `gStartCell` (Point)
- `gTopWall`/`gLeftWall` (boolean)
- `gColTable: array[-96..192]`
- `g_CellToPixel: array[0..43] of integer`
- `g_DirVectors: array[0..7] of Point`
- `PlayerRec.pPos`

## Record types

**ShotRec** (12 bytes) is a variant record:
- `sF: array[0..11]` (kept for compatibility)
- or `sKind` (+0), `sTarget: Point` (+2), `sPos: Point` (+6), `sDir` (+10), `sStep` (+11)

Old cast views map to it as follows:
- `ShotView(..).kind/pos/dir/f11` and `SR8` become `sKind`/`sPos`/`sDir`/`sStep`.
- `SR8.owner` (longint) becomes `sTarget` (Point).

**MonsterRec** has these fields:
- `mType`, `mState`, `mStrength`
- `case integer of 0: (mY, mX: integer; mDir, mTimer: SignedByte; mStamp: longint); 1: (mPos: Point)`

The old `mF10`, `mFrame` and `mF12` were removed (unused). `MR8(..).pos`/`MR10(..).pos` become `mPos`.

## Procedure signature changes (CODE 8)

| Procedure | New | Callers |
|---|---|---|
| `MoveActor` (JT[129]) | `procedure MoveActor(var x, y: integer; dir: SignedByte; id: integer)` | `MoveActor(@mX, @mY, ..)` becomes `MoveActor(mX, mY, ..)` (same bytes). Stubs must pass variables, not `nil`. |
| `LaunchProjectile` (JT[132]) | Last parameter is `aTarget: Point` (was `aOwner: longint`) | `longint(pPos)` becomes `pPos` |
| `S08_13E2` (JT[133]) | Returns `boolean` (was SignedByte) | `boolean(S08_13E2(..))` becomes `S08_13E2(..)`. A stub's `sL := S08_13E2(0, 0)` becomes `sL := ord(S08_13E2(0, 0))` (fixed in `research/recreation/bw/stubs/seg12.inc`). |

## Not applied (suggestions only, names unchanged)

- `g51B4` -> `gUnitToCell`/`gPixelToCell`.
- `gColTable` -> `gScreenPos`.
- `g5E2A` -> `gVRefNum`.
- `g5E1A`/`g5E1B`/`g5E1C`, `g5D13`, `g5E56`/`g5E58` (queued sounds) and the procedure renames suggested in the seg02/06/07/11 notes. The jump-table names are unchanged.
