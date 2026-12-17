# Color CODE 5 (src_color/seg05.inc)

Status: all 31 procedures `same`; CODE_5.bin byte-identical to resources/d2_Gauntlet_(Color)/CODE_5.bin
(5944/5944), built with `sh tools/build_gauntlet.sh --slot 4 --color --mine 05 --seg 05 --procs`.

## Requests to coordinator

None. No global, type or forward declaration changes were needed.

## Renames inside the segment (not referenced by any other segment)

| JT | Skeleton name | Now | Signature |
|---|---|---|---|
| 84 | ERASESPR(p1, p2: integer; p3: SignedByte) | ERASESPR | (h, v: integer; wide: boolean) |
| 85 | C05_0896 | CopyGlyph16 | (h, v: integer; src: longint) |
| 86 | C05_08FA | CopyGlyph12 | (h, v: integer; src: longint) |
| 88 | C05_09BC | DRAWNUM (recursive, never called from outside) | (h, v: integer; n: longint) |
| 89-91 | DRAW2DIG/4DIG/6DIG(value, offset: longint) | same names | (h, v: integer; value: longint) |

Forward-declared names kept. Meaning of some of them in the Color build: DRAWCODE(p1) draws the level
panel (picture 9008 + level number p1), C05_0D4E blacks the level panel, HIDEPOIN blanks the clock,
COPYTOSC (JT63) and C05_170C (JT81) copy gOffPort to the window, C05_0010 (JT83) the window to gOffPort.

## Findings (Turbo 1.1)

- `CopyBits(GrafPort(gPort6034).portBits, ...)` (variable type cast of a same-size CGrafPort) gives
  `pea -24626(a5)`; `gPort6034.portPixMap^^.baseAddr := Ptr(src)` gives `movea.l; movea.l (a1),a1; move.l ..,(a1)`.
- `n mod 10 shl 7 + g_TilePtrByCell[63]` on a longint gives `lsl.l #7; add.l`.
- `if seconds < 0 then exit;` gives `tst.w; bge +6; bra end`.
