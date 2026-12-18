{ seg03.inc: Gauntlet (Color) CODE 3 (5768 bytes): the 24x24 4-bit tile blitter.
  The tile copies' machine code comes from asm/tilecopy.s (tools/asm2inc.py). }
{ Offsets: segment offset after the 4-byte CODE header (of the LINK; a zero slot precedes it unless
  the procedure saves registers). JT[n] = Color jump-table index. Bodies are in original order. }
{$S Seg03}
{$D-}

{ forward declarations: they fix the jump-table order of this segment (do not reorder) }
procedure DRAWBLOC(x, y, tile: longint); forward;   { JT[59] }

{ Tile copy primitives.  A colour tile is 24x24 pixels, 4 bits deep: 12 bytes per row, 288 bytes.
  The offscreen pixmap has 256 bytes per row, so a screen cell of 8x8 pixels is 4 bytes wide and
  2048 bytes high.  CopyTileWxH(off, src, base) copies W longs of each of H rows from src to
  base + off; it saves D0/A0/A1 and pops its own three arguments. }
{ The INLINE word lists between the asm markers are assembled from asm/tilecopy.s by
  tools/asm2inc.py: edit the .s file, not the words. }
procedure CopyTile3x24(off, src: longint; base: Ptr);
  { asm: tilecopy.s CopyTile3x24 begin }
  inline
    $48E7, $80C0, $206F, $000C, $226F, $0010, { movem.l d0/a0-a1,-(sp); movea.l 12(sp),a0; movea.l 16(sp),a1 }
    $D1EF, $0014,                      { adda.l 20(sp),a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $4CDF, $0301, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a1; adda.l #12,sp }
  { asm: tilecopy.s CopyTile3x24 end }

{ CopyTile3x8: all 24 pixels of 8 rows: a tile clipped to its bottom (row 94) or top (row 41) 3rd. }
procedure CopyTile3x8(off, src: longint; base: Ptr);
  { asm: tilecopy.s CopyTile3x8 begin }
  inline
    $48E7, $80C0, $206F, $000C, $226F, $0010, { movem.l d0/a0-a1,-(sp); movea.l 12(sp),a0; movea.l 16(sp),a1 }
    $D1EF, $0014,                      { adda.l 20(sp),a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $4CDF, $0301, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a1; adda.l #12,sp }
  { asm: tilecopy.s CopyTile3x8 end }

{ CopyTile3x16: all 24 pixels of 16 rows: a tile clipped at the top (row 95) or bottom (row 40). }
procedure CopyTile3x16(off, src: longint; base: Ptr);
  { asm: tilecopy.s CopyTile3x16 begin }
  inline
    $48E7, $80C0, $206F, $000C, $226F, $0010, { movem.l d0/a0-a1,-(sp); movea.l 12(sp),a0; movea.l 16(sp),a1 }
    $D1EF, $0014,                      { adda.l 20(sp),a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $20D9, $20D9, $20D9, $D1FC, $0000, $00F4, { 3x move.l (a1)+,(a0)+; adda.l #ROWBYTES-12,a0 }
    $4CDF, $0301, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a1; adda.l #12,sp }
  { asm: tilecopy.s CopyTile3x16 end }

{ CopyTile1x24: one 8-pixel column of all 24 rows: a tile clipped at the left (col 94, its last
  third) or right edge (col 41, its first third). }
procedure CopyTile1x24(off, src: longint; base: Ptr);
  { asm: tilecopy.s CopyTile1x24 begin }
  inline
    $48E7, $80C0, $206F, $000C, $226F, $0010, { movem.l d0/a0-a1,-(sp); movea.l 12(sp),a0; movea.l 16(sp),a1 }
    $D1EF, $0014,                      { adda.l 20(sp),a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $4CDF, $0301, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a1; adda.l #12,sp }
  { asm: tilecopy.s CopyTile1x24 end }

{ CopyTile1x8: one 8-pixel column of 8 rows: a tile clipped in both directions (corner cell). }
procedure CopyTile1x8(off, src: longint; base: Ptr);
  { asm: tilecopy.s CopyTile1x8 begin }
  inline
    $48E7, $80C0, $206F, $000C, $226F, $0010, { movem.l d0/a0-a1,-(sp); movea.l 12(sp),a0; movea.l 16(sp),a1 }
    $D1EF, $0014,                      { adda.l 20(sp),a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $4CDF, $0301, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a1; adda.l #12,sp }
  { asm: tilecopy.s CopyTile1x8 end }

{ CopyTile1x16: one 8-pixel column of 16 rows: a tile clipped in both directions (corner cell). }
procedure CopyTile1x16(off, src: longint; base: Ptr);
  { asm: tilecopy.s CopyTile1x16 begin }
  inline
    $48E7, $80C0, $206F, $000C, $226F, $0010, { movem.l d0/a0-a1,-(sp); movea.l 12(sp),a0; movea.l 16(sp),a1 }
    $D1EF, $0014,                      { adda.l 20(sp),a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $20D9, $5089, $D1FC, $0000, $00FC, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-4,a1; adda.l #ROWBYTES-4,a0 }
    $4CDF, $0301, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a1; adda.l #12,sp }
  { asm: tilecopy.s CopyTile1x16 end }

{ CopyTile2x24: two 8-pixel columns of all 24 rows: a tile clipped at the left (col 95, its last
  two thirds) or right edge (col 40, its first two thirds). }
procedure CopyTile2x24(off, src: longint; base: Ptr);
  { asm: tilecopy.s CopyTile2x24 begin }
  inline
    $48E7, $80C0, $206F, $000C, $226F, $0010, { movem.l d0/a0-a1,-(sp); movea.l 12(sp),a0; movea.l 16(sp),a1 }
    $D1EF, $0014,                      { adda.l 20(sp),a0 }
    $20D9, $20D9, $5889,               { 2x move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1 }
    $D1FC, $0000, $00F8, $20D9, $20D9, { adda.l #ROWBYTES-8,a0; 2x move.l (a1)+,(a0)+ }
    $5889, $D1FC, $0000, $00F8, $20D9, { addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0; move.l (a1)+,(a0)+ }
    $20D9, $5889, $D1FC, $0000, $00F8, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0 }
    $20D9, $20D9, $5889,               { 2x move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1 }
    $D1FC, $0000, $00F8, $20D9, $20D9, { adda.l #ROWBYTES-8,a0; 2x move.l (a1)+,(a0)+ }
    $5889, $D1FC, $0000, $00F8, $20D9, { addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0; move.l (a1)+,(a0)+ }
    $20D9, $5889, $D1FC, $0000, $00F8, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0 }
    $20D9, $20D9, $5889,               { 2x move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1 }
    $D1FC, $0000, $00F8, $20D9, $20D9, { adda.l #ROWBYTES-8,a0; 2x move.l (a1)+,(a0)+ }
    $5889, $D1FC, $0000, $00F8, $20D9, { addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0; move.l (a1)+,(a0)+ }
    $20D9, $5889, $D1FC, $0000, $00F8, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0 }
    $20D9, $20D9, $5889,               { 2x move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1 }
    $D1FC, $0000, $00F8, $20D9, $20D9, { adda.l #ROWBYTES-8,a0; 2x move.l (a1)+,(a0)+ }
    $5889, $D1FC, $0000, $00F8, $20D9, { addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0; move.l (a1)+,(a0)+ }
    $20D9, $5889, $D1FC, $0000, $00F8, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0 }
    $20D9, $20D9, $5889,               { 2x move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1 }
    $D1FC, $0000, $00F8, $20D9, $20D9, { adda.l #ROWBYTES-8,a0; 2x move.l (a1)+,(a0)+ }
    $5889, $D1FC, $0000, $00F8, $20D9, { addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0; move.l (a1)+,(a0)+ }
    $20D9, $5889, $D1FC, $0000, $00F8, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0 }
    $20D9, $20D9, $5889,               { 2x move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1 }
    $D1FC, $0000, $00F8, $20D9, $20D9, { adda.l #ROWBYTES-8,a0; 2x move.l (a1)+,(a0)+ }
    $5889, $D1FC, $0000, $00F8, $20D9, { addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0; move.l (a1)+,(a0)+ }
    $20D9, $5889, $D1FC, $0000, $00F8, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0 }
    $20D9, $20D9, $5889,               { 2x move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1 }
    $D1FC, $0000, $00F8, $20D9, $20D9, { adda.l #ROWBYTES-8,a0; 2x move.l (a1)+,(a0)+ }
    $5889, $D1FC, $0000, $00F8, $20D9, { addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0; move.l (a1)+,(a0)+ }
    $20D9, $5889, $D1FC, $0000, $00F8, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0 }
    $20D9, $20D9, $5889,               { 2x move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1 }
    $D1FC, $0000, $00F8, $20D9, $20D9, { adda.l #ROWBYTES-8,a0; 2x move.l (a1)+,(a0)+ }
    $5889, $D1FC, $0000, $00F8, $20D9, { addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0; move.l (a1)+,(a0)+ }
    $20D9, $5889, $D1FC, $0000, $00F8, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0 }
    $4CDF, $0301, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a1; adda.l #12,sp }
  { asm: tilecopy.s CopyTile2x24 end }

{ CopyTile2x8: two 8-pixel columns of 8 rows: a tile clipped in both directions (corner cell). }
procedure CopyTile2x8(off, src: longint; base: Ptr);
  { asm: tilecopy.s CopyTile2x8 begin }
  inline
    $48E7, $80C0, $206F, $000C, $226F, $0010, { movem.l d0/a0-a1,-(sp); movea.l 12(sp),a0; movea.l 16(sp),a1 }
    $D1EF, $0014,                      { adda.l 20(sp),a0 }
    $20D9, $20D9, $5889,               { 2x move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1 }
    $D1FC, $0000, $00F8, $20D9, $20D9, { adda.l #ROWBYTES-8,a0; 2x move.l (a1)+,(a0)+ }
    $5889, $D1FC, $0000, $00F8, $20D9, { addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0; move.l (a1)+,(a0)+ }
    $20D9, $5889, $D1FC, $0000, $00F8, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0 }
    $20D9, $20D9, $5889,               { 2x move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1 }
    $D1FC, $0000, $00F8, $20D9, $20D9, { adda.l #ROWBYTES-8,a0; 2x move.l (a1)+,(a0)+ }
    $5889, $D1FC, $0000, $00F8, $20D9, { addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0; move.l (a1)+,(a0)+ }
    $20D9, $5889, $D1FC, $0000, $00F8, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0 }
    $20D9, $20D9, $5889,               { 2x move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1 }
    $D1FC, $0000, $00F8, $20D9, $20D9, { adda.l #ROWBYTES-8,a0; 2x move.l (a1)+,(a0)+ }
    $5889, $D1FC, $0000, $00F8,        { addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0 }
    $4CDF, $0301, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a1; adda.l #12,sp }
  { asm: tilecopy.s CopyTile2x8 end }

{ CopyTile2x16: two 8-pixel columns of 16 rows: a tile clipped in both directions (corner cell). }
procedure CopyTile2x16(off, src: longint; base: Ptr);
  { asm: tilecopy.s CopyTile2x16 begin }
  inline
    $48E7, $80C0, $206F, $000C, $226F, $0010, { movem.l d0/a0-a1,-(sp); movea.l 12(sp),a0; movea.l 16(sp),a1 }
    $D1EF, $0014,                      { adda.l 20(sp),a0 }
    $20D9, $20D9, $5889,               { 2x move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1 }
    $D1FC, $0000, $00F8, $20D9, $20D9, { adda.l #ROWBYTES-8,a0; 2x move.l (a1)+,(a0)+ }
    $5889, $D1FC, $0000, $00F8, $20D9, { addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0; move.l (a1)+,(a0)+ }
    $20D9, $5889, $D1FC, $0000, $00F8, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0 }
    $20D9, $20D9, $5889,               { 2x move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1 }
    $D1FC, $0000, $00F8, $20D9, $20D9, { adda.l #ROWBYTES-8,a0; 2x move.l (a1)+,(a0)+ }
    $5889, $D1FC, $0000, $00F8, $20D9, { addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0; move.l (a1)+,(a0)+ }
    $20D9, $5889, $D1FC, $0000, $00F8, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0 }
    $20D9, $20D9, $5889,               { 2x move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1 }
    $D1FC, $0000, $00F8, $20D9, $20D9, { adda.l #ROWBYTES-8,a0; 2x move.l (a1)+,(a0)+ }
    $5889, $D1FC, $0000, $00F8, $20D9, { addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0; move.l (a1)+,(a0)+ }
    $20D9, $5889, $D1FC, $0000, $00F8, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0 }
    $20D9, $20D9, $5889,               { 2x move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1 }
    $D1FC, $0000, $00F8, $20D9, $20D9, { adda.l #ROWBYTES-8,a0; 2x move.l (a1)+,(a0)+ }
    $5889, $D1FC, $0000, $00F8, $20D9, { addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0; move.l (a1)+,(a0)+ }
    $20D9, $5889, $D1FC, $0000, $00F8, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0 }
    $20D9, $20D9, $5889,               { 2x move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1 }
    $D1FC, $0000, $00F8, $20D9, $20D9, { adda.l #ROWBYTES-8,a0; 2x move.l (a1)+,(a0)+ }
    $5889, $D1FC, $0000, $00F8, $20D9, { addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0; move.l (a1)+,(a0)+ }
    $20D9, $5889, $D1FC, $0000, $00F8, { move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1; adda.l #ROWBYTES-8,a0 }
    $20D9, $20D9, $5889,               { 2x move.l (a1)+,(a0)+; addq.l #TILEBYTES-8,a1 }
    $D1FC, $0000, $00F8,               { adda.l #ROWBYTES-8,a0 }
    $4CDF, $0301, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a1; adda.l #12,sp }
  { asm: tilecopy.s CopyTile2x16 end }

{ $0004 JT[60] 12 bytes, frame 0 (B&W LOADBLOC) }
{ Called by the segment preloader in CODE 12 to bring this segment into memory. }
procedure LOADBLOC;
begin
end;

{ $0010 JT[59] 5756 bytes, frame 4 (B&W DRAWBLOC) }
{ Draw tile 'tile' (address of its 288 bytes) at map cell (x, y) into the colour offscreen pixmap.
  gColTable maps a map coordinate relative to the scroll position (+96) to a screen cell:
  0..39 fully visible; 94, 95 = clipped at the left/top edge (only the last 1 or 2 thirds
  show); 40, 41 = clipped at the right/bottom edge. }
procedure DRAWBLOC;
var base: Ptr;
begin
  { position relative to the view in units of 8 pixels, wrapped to 0..95: 0..41 is on screen,
    94/95 means 2/1 units off the left or top edge }
  x := gColTable[x - gScroll.h + 96];
  y := gColTable[y - gScroll.v + 96];
  base := PixMapHandle(gOffPort.portBits.baseAddr)^^.baseAddr;
  { a tile is 3 units square at 4 bits a pixel (12 bytes x 24 lines; +96 skips 8 lines); the
    offscreen pixmap has 4 bytes per unit column and 2048 bytes per unit row. Clip it at the edges
    of the 42x42-unit view }
  case x of
    0..39:  { all three columns visible }
      case y of
        0..39: CopyTile3x24(y * 2048 + x * 4, tile, base);  { all 24 lines visible }
        { 2 units above the view: only the bottom 8 lines (tile + 192) }
        94: CopyTile3x8(x * 4, tile + 192, base);
        95: CopyTile3x16(x * 4, tile + 96, base);  { 1 unit above: the bottom 16 lines (tile + 96) }
        { at the bottom edge: the top 16 lines at unit row 40 }
        40: CopyTile3x16(x * 4 + 81920, tile, base);
        41: CopyTile3x8(x * 4 + 83968, tile, base);  { the top 8 lines at unit row 41 }
      end;
    94:  { 2 units left of the view: only the right column (tile + 8), at column 0 }
      case y of
        0..39: CopyTile1x24(y * 2048, tile + 8, base);
        94: CopyTile1x8(0, tile + 200, base);
        95: CopyTile1x16(0, tile + 104, base);
        40: CopyTile1x16(81920, tile + 8, base);
        41: CopyTile1x8(83968, tile + 8, base);
      end;
    95:  { 1 unit left: the right two columns (tile + 4), at column 0 }
      case y of
        0..39: CopyTile2x24(y * 2048, tile + 4, base);
        94: CopyTile2x8(0, tile + 196, base);
        95: CopyTile2x16(0, tile + 100, base);
        40: CopyTile2x16(81920, tile + 4, base);
        41: CopyTile2x8(83968, tile + 4, base);
      end;
    40:  { at the right edge: the left two columns, at column 40 (byte 160) }
      case y of
        0..39: CopyTile2x24(y * 2048 + 160, tile, base);
        94: CopyTile2x8(160, tile + 192, base);
        95: CopyTile2x16(160, tile + 96, base);
        40: CopyTile2x16(82080, tile, base);
        41: CopyTile2x8(84128, tile, base);
      end;
    41:  { the left column only, at column 41 (byte 164) }
      case y of
        0..39: CopyTile1x24(y * 2048 + 164, tile, base);
        94: CopyTile1x8(164, tile + 192, base);
        95: CopyTile1x16(164, tile + 96, base);
        40: CopyTile1x16(82084, tile, base);
        41: CopyTile1x8(84132, tile, base);
      end;
  end;
end;
