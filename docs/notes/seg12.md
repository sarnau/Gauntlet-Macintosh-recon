# CODE 3, 5, 12 notes (seg03/seg05/seg12 agent, slot 2)

Status: every procedure `same` with `tools/build_gauntlet.sh --slot 2 --mine NN` against the
current src/Gauntlet.pas: CODE 3 4910/4910, CODE 5 2120/2120, CODE 12 8064/8064.

## Requests to coordinator

None open. (g_DirRotations as `array[0..12, 0..7] of SignedByte` and ShotRec.sTarget, which
CODE 12 needed, are merged.) Optional, types only: S08_13E2 returns `boolean` (seg12 uses
`not boolean(S08_13E2(sx, sy))`); g5CF3 (treasure room active), g5E1C (pointer shown),
g5CFB/g5CFC/g5CFF/g5D00/g5D0F/g5D10 are flags; seg12 uses `boolean(...)` casts where they
are combined with `and`/assigned a comparison, and `<> 0`/`:= 1` elsewhere.

## Findings
- INLINE procedures with arguments: Turbo pushes the arguments and emits the words; the blitters
  in CODE 3 (9 variants, `CopyTileWxH(dst, src)`) and CODE 5 (3 variants,
  `ShiftRowsN(src, dst, rows)`) pop their own arguments (`ADDA.L #8/#12,SP` inside the inline).
- `SignedByte(expr)` (a value cast to a byte type) gives `ext.w`: that is the `ext.w` before
  `g_TilePtrByCell`/`gObjPic` indexing in GameLoop.
- Only *variable* type casts with equal sizes work (`GrafPtr(p)^`, `boolean(b)`); `T(@x)^` is a
  type mismatch and differently sized casts are "Invalid type cast argument". `absolute` only
  takes constant addresses.
- `while t > TickCount` calls TickCount first and then `move.l t,d0; cmp.l (sp)+,d0`;
  `TickCount < t` gives a different sequence.
- `with gPlayers[1] do` loads A2 even for a constant index; plain `gPlayers[1].f` addresses
  the field directly (GameLoop uses both).
- `for i := a + 14 downto a` gives the `sub; bgt; neg d7` loop; boolean `and` of a function
  result keeps the left operand in D3 (saved with MOVEM).
- Unused locals still take frame space (GeneratorSpawn, MoveShots and GameLoop have some).
