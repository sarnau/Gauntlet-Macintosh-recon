# CODE 8 / CODE 10 notes (seg08/seg10 agent, slot 6)

Status: CODE 8 (20 procedures) and CODE 10 (5 procedures) byte-identical against the current
src/Gauntlet.pas (`--mine 08` and `--mine 10`; also both together).

## Requests to coordinator

All are size-neutral; each is meanwhile done with a local cast in my include files (same bytes),
which can be dropped after the merge.

1. **g_DirRotations** (A5-17096) is `array[0..12, 0..7] of SignedByte` (104 bytes, replacing
   `g42C6` + `g_DirRotations`; CODE 2 StuffHex fills it: row = direction mask, column k = turned by
   k*90 degrees). MonsterStepFlee reads `g_DirRotations[dir, 2]` (`lea -17094(A5)` + dir*8).
   Meanwhile seg10 casts `RT10(g42C6).rows[dir, 0]`.
2. **MonsterRec**: +4/+6 is also a Point (`SetPt(pos, x, y)` with `pea 4(A2)` in SpawnMonster;
   `move.l 4(A2),-(SP)` passes it by value in UpdateMonsters) and +10 is a longint
   (`move.l g5404,10(A2)` in SpawnMonster: frame stamp). Proposal, like PlayerRec:
   `mType, mState: SignedByte; mStrength: integer; case integer of
    0: (mY, mX: integer; mDir, mTimer: SignedByte; mStamp: longint); 1: (mPos: Point);`
   (check CODE 11 for byte uses of +10..+13 first). Meanwhile casts MR8 / MR10.
3. **LaunchProjectile** (JT[132]) last parameter is a `Point` (target / start position, stored into
   ShotRec.sOwner(+2)); callers pass `gPlayers[n].pPos` / monster pos. Kept `longint` so the stub
   callers compile; seg10 passes `longint(pPos)` (same bytes). ShotRec +2 is then probably a Point too.
4. **MoveActor** (JT[129]): `procedure MoveActor(var x, y: integer; dir: SignedByte; id: integer)`
   (callers pass `@mX, @mY`). Kept `Ptr` + `IP8(px)^` so the stub callers `MoveActor(nil, nil, 0, 0)` compile.
5. **S08_13E2** (JT[133], "IsCellOnScreen") returns boolean; kept SignedByte with `SignedByte(bool)`.
6. **g5CFD / g5CFE** (A5-23805/-23806) are booleans (`not (a or b)` compiles to `move.b; or.b; bne`
   with no `tst.b`; seg08 uses `boolean(g5CFD)`). They are cleared when player 1/2 dies.
7. Names (optional): g5C80 = current sound slot (longint), g5C84 = priority playing,
   g5E56/g5E58 = queued sounds (S08_19FA queues, S08_1A48 plays), g5D0E = 384 after a monster hit
   a player, g51B4 = pixel->cell (already commented), g5404 = frame counter.

## Findings (Turbo 1.1)

- `SignedByte(intExpr)` (type cast) as an array index emits `ext.w` (SetFloorShadow).
- `if b = 0` (SignedByte) and `if not boolVar` give the same `tst.b; bne`.
- `exit` inside a FOR loop: `bra` to a stub that pops D7, then `bra` to the exit (LaunchProjectile, SpawnMonster).
- A typecast `T(x)` of a variable works for equal sizes and gives identical code (also as a
  `with` target); `T(@x)` does not compile. Casting a variable to an array type with a different
  low bound moves the virtual origin, e.g. `array[12..12] of R` on element 12.
- `ord(byteFunc(...)) and Random` gives `ext.w` before the Random trap; without `ord` the
  `ext.w` comes after it.
- A case selector of type SignedByte uses `cmpi.b`; integer `Random and 7` uses `cmpi.w #0`.

## Merge status (integration pass)
The requests above are merged into src/Gauntlet.pas (or deliberately not applied). The file now compiles
against it unchanged in bytes, and its copy in research/recreation/bw/stubs/ is the real file. See docs/notes/merge_renames.md
(renames g5E32 -> gOffscreen, g5E36 -> gScreenBase, g5E2E -> gWindow, g5E53 -> gDirectScreen, g5404 -> gFrameCount,
g5C80 -> gCurSound, g5C84 -> gCurPrio; gDirProbes; booleans g5CFD/g5CFE; MoveActor var params).
