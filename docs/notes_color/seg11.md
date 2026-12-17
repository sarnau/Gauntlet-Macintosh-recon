# Color CODE 11 notes (seg11 agent, slot 7)

Status: all 8 procedures `same` (7238/7238) with
`sh tools/build_gauntlet.sh --slot 7 --color --mine 11 --seg 11 --procs`.

## Requests to coordinator

None.

## Findings
- MoveShots = B&W CODE 12 MoveShots without the 4-DRAWBLOC "erase the shot" block at the top
  of both shot loops and without the four ERASESPR calls (the mapCol2/mapRow2 locals stay: frame 56).
- GameLoop = B&W GameLoop with: `SelectWindow(gWindow)` and a local `crsrState := CrsrStatePtr($8D0)`
  (declared after unused3, frame 318) at the start, `if crsrState^ = 0 then HideCursor` after the
  frame timer; C05_0D4E before Tlintro; DRAWCODE(g5D04) before INTROSCR instead of the UnloadSeg
  calls; COPYFROM replaced by `if g5CF3 = 0 then DRAWCODE(g5D02)` plus the clockTick/frameEnd
  setup (moved up from after S12_1436); an extra DRAWSCRE before UpdateMonsters; no HIDEPOIN
  before the draw loop; C05_170C for REQUESTS; HIDEPOIN for ERASECLO; and
  `while gCurSound > 0 do ; while gCurPrio > 0 do ;` at the end of the outer loop.
