# CODE 7 notes (seg07 agent)

Status: all 35 procedures `same`. CODE_7.bin is byte-identical to the original (12726/12726), built with
`tools/build_gauntlet.sh --slot 5 --mine 07 --seg 07 --procs` against the current `src/Gauntlet.pas`,
which now includes the merged seg02 and seg09 globals.

## Requests to coordinator

No global changes are needed any more: the seg02 requests merged into Gauntlet.pas cover everything
CODE 7 uses (gSoundBufs, gSoundPrio, gSoundLen, gSaveName, gOffBits, g5E2E: WindowPtr, g51B4: array of integer).

Optional renames. CODE 7 refers to these by their current names, so a rename means changing seg07.inc too:
- `g5E2E` -> `gWindow`, `g5E2A` -> `gVRefNum` (seg02 suggested these names too).
- `g51B4` -> `gPixelToCell` (used as `g_CellToPixel[g51B4[x]]` to snap a unit to its cell).
- `g5E1A`/`g5E1B`: the classes chosen for player 1/2 (4 = none). Suggested names `gP1Class`/`gP2Class`.
- `g5E1C`: boolean, true while a living player has class 0 (Elf), recomputed after every class change.
- `g5D13`: boolean, true for a two-player game (`gTwoPlayers`).
- `g4260` (A5-16992): the direction rotation table, `array[0..12] of SignedByte`; CODE 7 does `dir := g4260[dir]`.
- `g5CFD`/`g5CFE`: per-player "resurrected / in play" flags (set to 1 by Resurrect, cleared by InitNewGame).
- `g5C80`/`g5C84`: sound VBL countdowns. CODE 7 busy-waits on them after starting a tune.

Suggested procedure names (JT index: name). The names are only used in CODE 7, except where noted:
- 93 S07_30FC `MenuEventLoop` (called from main)
- 94 S07_0308 `OpeningScreen` (main), 95 S07_0484 `LoadSeg07` (main; calls S02_337E)
- 96 S07_0004 `RedrawWindowAndMenus`, 97 S07_001A `CloseDeskAccessories`
- 98 S07_005E `SetNthCtlValue`, 99 S07_00B2 `HiliteNthCtl`, 100 S07_0106 `NumberControls`
- 101 S07_0142 `TitleScreen` (About) — final name ShowAboutBox; the dialogs below are the four help screens, see docs/NAMES.md, 102 S07_0494 `InfoDialog` (DLOG 1005), 103 S07_04CC `IntroDialog` (DLOG 1004)
- 104 S07_079A `ClassDialog` (DLOG 1002) with 105 S07_0668 `ShowClassButtons`
- 106 S07_0C06 `PlayersDialog` (DLOG 1003) with 107 S07_0A92 `ShowPlayerButtons`
- 110 S07_171E `MarkUnits3x3`, 111 S07_18A8 `UnitsFree`, 112 S07_1A4C `RemoveMonster`,
  113 S07_1A84 `SnapPlayerToCell`, 114 S07_1D02 `PlaceBesidePartner`
- 118 S07_2228 `ReadBlock` (in LoadGame), 121 S07_2848 `WriteBlock` (in SaveGame), 119 S07_2802 `DiskFullDialog`
- 122 S07_2E34 `DoMenuCommand`, 123 S07_2F74 `DoKeyDown`, 124 S07_2FBA `DoMouseDown`,
  125 S07_303A `DoUpdate`, 126 S07_30B2 `DoActivate`

## Findings
- The file-error checks are written `if not err in [0] then ...`. Pascal reads this as `(not err) in [0]`
  (`not.w`, then a set test), so the checks only catch err = -1. The bytes require this form.
  SaveGame checks FSDelete with `[0, -43]`.
- Correction for ANALYSIS.md: the 240-byte block at A5-446 in a saved game is `gLevelOrder`
  (120 integers). The shuffled level order **is** saved and loaded.
- The dead procedure at $0A62 does `DisableItem(MenuHandle(2), n)`, with the menu ID passed as the handle.
  This is a bug in a leftover routine. The live code uses `GetMHandle(2)`.
- `boolean(byteGlobal)` works both as a value cast and as an assignment target, and gives the plain
  `tst.b`/`and.b mem` and `move.b d0,mem` code.
- `while not GetNextEvent(...) do ;` gives `bne +6; bra back`. `repeat until GetNextEvent` gives `beq back`.
- The tile/unit grid procedures use `gColTable[x + 1]` and `[x + 2]` to wrap at 96. `S07_18A8` does not wrap.

## Merge status (integration pass)
The requests above are merged into src/Gauntlet.pas (or deliberately not applied). The file now compiles
against it unchanged in bytes, and its copy in research/recreation/bw/stubs/ is the real file. See docs/notes/merge_renames.md
(renames g5E32 -> gOffscreen, g5E36 -> gScreenBase, g5E2E -> gWindow, g5E53 -> gDirectScreen, g5404 -> gFrameCount,
g5C80 -> gCurSound, g5C84 -> gCurPrio; gDirProbes; booleans g5CFD/g5CFE; MoveActor var params).
