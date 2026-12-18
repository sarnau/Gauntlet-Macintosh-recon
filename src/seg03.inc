{ seg03.inc: Gauntlet CODE 3 (4910 bytes): the 24x24 tile blitter.
  The tile copies' machine code comes from asm/tilecopy.s (tools/asm2inc.py). }
{ Offsets: segment offset after the 4-byte CODE header (of the LINK; a zero slot precedes it unless
  the procedure saves registers). JT[n] = jump-table index. Bodies are in original order. }
{$S Seg03}
{$D+}

{ forward declarations: they fix the jump-table order of this segment (do not reorder) }
procedure DRAWBLOC(x: integer; y: integer; tile: longint); forward;   { JT[61] }

{ Tile copy primitives.  A tile is 24x24 pixels, 1 bit deep: 3 bytes per row, 72 bytes.
  The offscreen buffer has 64 bytes per row, so a screen cell of 8x8 pixels is 1 byte wide
  and 512 bytes high.  CopyTileWxH copies W bytes of each of H rows from src to dst; each
  procedure saves A0/A1 and pops its own two arguments. }
{ The INLINE word lists between the asm markers are assembled from asm/tilecopy.s by
  tools/asm2inc.py: edit the .s file, not the words. }
{ A whole tile: 3 bytes x 24 rows (cell fully on screen). }
procedure CopyTile3x24(dst, src: longint);
  { asm: tilecopy.s CopyTile3x24 begin }
  inline
    $48E7, $00C0, $226F, $0008, $206F, $000C, { movem.l a0-a1,-(sp); movea.l 8(sp),a1; movea.l 12(sp),a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $4CDF, $0300, $DFFC, $0000, $0008; { movem.l (sp)+,a0-a1; adda.l #8,sp }
  { asm: tilecopy.s CopyTile3x24 end }

{ Full width, 8 rows: a tile clipped at the top or bottom edge (one third shows). }
procedure CopyTile3x8(dst, src: longint);
  { asm: tilecopy.s CopyTile3x8 begin }
  inline
    $48E7, $00C0, $226F, $0008, $206F, $000C, { movem.l a0-a1,-(sp); movea.l 8(sp),a1; movea.l 12(sp),a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $4CDF, $0300, $DFFC, $0000, $0008; { movem.l (sp)+,a0-a1; adda.l #8,sp }
  { asm: tilecopy.s CopyTile3x8 end }

{ Full width, 16 rows: a tile clipped at the top or bottom edge (two thirds show). }
procedure CopyTile3x16(dst, src: longint);
  { asm: tilecopy.s CopyTile3x16 begin }
  inline
    $48E7, $00C0, $226F, $0008, $206F, $000C, { movem.l a0-a1,-(sp); movea.l 8(sp),a1; movea.l 12(sp),a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $10D9, $10D9, $10D9, $D0FC, $003D, { 3x move.b (a1)+,(a0)+; adda.w #ROWBYTES-3,a0 }
    $4CDF, $0300, $DFFC, $0000, $0008; { movem.l (sp)+,a0-a1; adda.l #8,sp }
  { asm: tilecopy.s CopyTile3x16 end }

{ 1 byte x 24 rows: a tile clipped at the left or right edge (one third shows). }
procedure CopyTile1x24(dst, src: longint);
  { asm: tilecopy.s CopyTile1x24 begin }
  inline
    $48E7, $00C0, $226F, $0008, $206F, $000C, { movem.l a0-a1,-(sp); movea.l 8(sp),a1; movea.l 12(sp),a0 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $4CDF, $0300, $DFFC, $0000, $0008; { movem.l (sp)+,a0-a1; adda.l #8,sp }
  { asm: tilecopy.s CopyTile1x24 end }

{ 1 byte x 8 rows: a corner tile clipped at a side and the top or bottom. }
procedure CopyTile1x8(dst, src: longint);
  { asm: tilecopy.s CopyTile1x8 begin }
  inline
    $48E7, $00C0, $226F, $0008, $206F, $000C, { movem.l a0-a1,-(sp); movea.l 8(sp),a1; movea.l 12(sp),a0 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $4CDF, $0300, $DFFC, $0000, $0008; { movem.l (sp)+,a0-a1; adda.l #8,sp }
  { asm: tilecopy.s CopyTile1x8 end }

{ 1 byte x 16 rows: a corner tile clipped at a side and the top or bottom. }
procedure CopyTile1x16(dst, src: longint);
  { asm: tilecopy.s CopyTile1x16 begin }
  inline
    $48E7, $00C0, $226F, $0008, $206F, $000C, { movem.l a0-a1,-(sp); movea.l 8(sp),a1; movea.l 12(sp),a0 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $10D9, $D0FC, $003F, $5489,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-1,a0; addq.l #TILEBYTES-1,a1 }
    $4CDF, $0300, $DFFC, $0000, $0008; { movem.l (sp)+,a0-a1; adda.l #8,sp }
  { asm: tilecopy.s CopyTile1x16 end }

{ 2 bytes x 24 rows: a tile clipped at the left or right edge (two thirds show). }
procedure CopyTile2x24(dst, src: longint);
  { asm: tilecopy.s CopyTile2x24 begin }
  inline
    $48E7, $00C0, $226F, $0008, $206F, $000C, { movem.l a0-a1,-(sp); movea.l 8(sp),a1; movea.l 12(sp),a0 }
    $10D9, $10D9, $D0FC, $003E,        { 2x move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0 }
    $5289, $10D9, $10D9,               { addq.l #TILEBYTES-2,a1; 2x move.b (a1)+,(a0)+ }
    $D0FC, $003E, $5289, $10D9,        { adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1; move.b (a1)+,(a0)+ }
    $10D9, $D0FC, $003E, $5289,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1 }
    $10D9, $10D9, $D0FC, $003E,        { 2x move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0 }
    $5289, $10D9, $10D9,               { addq.l #TILEBYTES-2,a1; 2x move.b (a1)+,(a0)+ }
    $D0FC, $003E, $5289, $10D9,        { adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1; move.b (a1)+,(a0)+ }
    $10D9, $D0FC, $003E, $5289,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1 }
    $10D9, $10D9, $D0FC, $003E,        { 2x move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0 }
    $5289, $10D9, $10D9,               { addq.l #TILEBYTES-2,a1; 2x move.b (a1)+,(a0)+ }
    $D0FC, $003E, $5289, $10D9,        { adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1; move.b (a1)+,(a0)+ }
    $10D9, $D0FC, $003E, $5289,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1 }
    $10D9, $10D9, $D0FC, $003E,        { 2x move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0 }
    $5289, $10D9, $10D9,               { addq.l #TILEBYTES-2,a1; 2x move.b (a1)+,(a0)+ }
    $D0FC, $003E, $5289, $10D9,        { adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1; move.b (a1)+,(a0)+ }
    $10D9, $D0FC, $003E, $5289,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1 }
    $10D9, $10D9, $D0FC, $003E,        { 2x move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0 }
    $5289, $10D9, $10D9,               { addq.l #TILEBYTES-2,a1; 2x move.b (a1)+,(a0)+ }
    $D0FC, $003E, $5289, $10D9,        { adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1; move.b (a1)+,(a0)+ }
    $10D9, $D0FC, $003E, $5289,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1 }
    $10D9, $10D9, $D0FC, $003E,        { 2x move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0 }
    $5289, $10D9, $10D9,               { addq.l #TILEBYTES-2,a1; 2x move.b (a1)+,(a0)+ }
    $D0FC, $003E, $5289, $10D9,        { adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1; move.b (a1)+,(a0)+ }
    $10D9, $D0FC, $003E, $5289,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1 }
    $10D9, $10D9, $D0FC, $003E,        { 2x move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0 }
    $5289, $10D9, $10D9,               { addq.l #TILEBYTES-2,a1; 2x move.b (a1)+,(a0)+ }
    $D0FC, $003E, $5289, $10D9,        { adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1; move.b (a1)+,(a0)+ }
    $10D9, $D0FC, $003E, $5289,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1 }
    $10D9, $10D9, $D0FC, $003E,        { 2x move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0 }
    $5289, $10D9, $10D9,               { addq.l #TILEBYTES-2,a1; 2x move.b (a1)+,(a0)+ }
    $D0FC, $003E, $5289, $10D9,        { adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1; move.b (a1)+,(a0)+ }
    $10D9, $D0FC, $003E, $5289,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1 }
    $4CDF, $0300, $DFFC, $0000, $0008; { movem.l (sp)+,a0-a1; adda.l #8,sp }
  { asm: tilecopy.s CopyTile2x24 end }

{ 2 bytes x 8 rows: a corner tile clipped at a side and the top or bottom. }
procedure CopyTile2x8(dst, src: longint);
  { asm: tilecopy.s CopyTile2x8 begin }
  inline
    $48E7, $00C0, $226F, $0008, $206F, $000C, { movem.l a0-a1,-(sp); movea.l 8(sp),a1; movea.l 12(sp),a0 }
    $10D9, $10D9, $D0FC, $003E,        { 2x move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0 }
    $5289, $10D9, $10D9,               { addq.l #TILEBYTES-2,a1; 2x move.b (a1)+,(a0)+ }
    $D0FC, $003E, $5289, $10D9,        { adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1; move.b (a1)+,(a0)+ }
    $10D9, $D0FC, $003E, $5289,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1 }
    $10D9, $10D9, $D0FC, $003E,        { 2x move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0 }
    $5289, $10D9, $10D9,               { addq.l #TILEBYTES-2,a1; 2x move.b (a1)+,(a0)+ }
    $D0FC, $003E, $5289, $10D9,        { adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1; move.b (a1)+,(a0)+ }
    $10D9, $D0FC, $003E, $5289,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1 }
    $10D9, $10D9, $D0FC, $003E,        { 2x move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0 }
    $5289, $10D9, $10D9,               { addq.l #TILEBYTES-2,a1; 2x move.b (a1)+,(a0)+ }
    $D0FC, $003E, $5289,               { adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1 }
    $4CDF, $0300, $DFFC, $0000, $0008; { movem.l (sp)+,a0-a1; adda.l #8,sp }
  { asm: tilecopy.s CopyTile2x8 end }

{ 2 bytes x 16 rows: a corner tile clipped at a side and the top or bottom. }
procedure CopyTile2x16(dst, src: longint);
  { asm: tilecopy.s CopyTile2x16 begin }
  inline
    $48E7, $00C0, $226F, $0008, $206F, $000C, { movem.l a0-a1,-(sp); movea.l 8(sp),a1; movea.l 12(sp),a0 }
    $10D9, $10D9, $D0FC, $003E,        { 2x move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0 }
    $5289, $10D9, $10D9,               { addq.l #TILEBYTES-2,a1; 2x move.b (a1)+,(a0)+ }
    $D0FC, $003E, $5289, $10D9,        { adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1; move.b (a1)+,(a0)+ }
    $10D9, $D0FC, $003E, $5289,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1 }
    $10D9, $10D9, $D0FC, $003E,        { 2x move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0 }
    $5289, $10D9, $10D9,               { addq.l #TILEBYTES-2,a1; 2x move.b (a1)+,(a0)+ }
    $D0FC, $003E, $5289, $10D9,        { adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1; move.b (a1)+,(a0)+ }
    $10D9, $D0FC, $003E, $5289,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1 }
    $10D9, $10D9, $D0FC, $003E,        { 2x move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0 }
    $5289, $10D9, $10D9,               { addq.l #TILEBYTES-2,a1; 2x move.b (a1)+,(a0)+ }
    $D0FC, $003E, $5289, $10D9,        { adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1; move.b (a1)+,(a0)+ }
    $10D9, $D0FC, $003E, $5289,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1 }
    $10D9, $10D9, $D0FC, $003E,        { 2x move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0 }
    $5289, $10D9, $10D9,               { addq.l #TILEBYTES-2,a1; 2x move.b (a1)+,(a0)+ }
    $D0FC, $003E, $5289, $10D9,        { adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1; move.b (a1)+,(a0)+ }
    $10D9, $D0FC, $003E, $5289,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1 }
    $10D9, $10D9, $D0FC, $003E,        { 2x move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0 }
    $5289, $10D9, $10D9,               { addq.l #TILEBYTES-2,a1; 2x move.b (a1)+,(a0)+ }
    $D0FC, $003E, $5289, $10D9,        { adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1; move.b (a1)+,(a0)+ }
    $10D9, $D0FC, $003E, $5289,        { move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0; addq.l #TILEBYTES-2,a1 }
    $10D9, $10D9, $D0FC, $003E,        { 2x move.b (a1)+,(a0)+; adda.w #ROWBYTES-2,a0 }
    $5289, $4CDF, $0300, $DFFC, $0000, $0008; { addq.l #TILEBYTES-2,a1; movem.l (sp)+,a0-a1; adda.l #8,sp }
  { asm: tilecopy.s CopyTile2x16 end }

{ $0004 JT[62] 20 bytes, frame 0, MacsBug LOADBLOC }
{ Called by the segment preloader in CODE 12 to bring this segment into memory. }
procedure LOADBLOC;
begin
end;

{ $0018 JT[61] 4890 bytes, frame 4, MacsBug DRAWBLOC }
{ Draw tile 'tile' (address of its 72 bytes) at map cell (x, y) into the offscreen buffer.
  gColTable maps a map coordinate relative to the scroll position to a screen cell:
  0..39 fully visible; 94, 95 = clipped at the left/top edge (only the last 1 or 2 thirds
  show); 40, 41 = clipped at the right/bottom edge. }
procedure DRAWBLOC;
var cx, cy: integer;
begin
  { position relative to the view in units of 8 pixels, wrapped to 0..95: 0..41 is on screen,
    94/95 means 2/1 units off the left or top edge }
  cx := gColTable[x - gScroll.h];
  cy := gColTable[y - gScroll.v];
  { a tile is 3 units square (3 bytes x 24 lines, 72 bytes); the offscreen buffer has 512 bytes
    per unit row. Clip it at the edges of the 42x42-unit view }
  case cx of
    0..39:  { all three columns visible }
      case cy of
        0..39: CopyTile3x24(cy * 512 + gOffscreen + cx, tile);  { all 24 lines visible }
        { 2 units above the view: only the bottom 8 lines (tile + 48) }
        94: CopyTile3x8(cx + gOffscreen, tile + 48);
        { 1 unit above: the bottom 16 lines (tile + 24) }
        95: CopyTile3x16(cx + gOffscreen, tile + 24);
        { at the bottom edge: the top 16 lines at unit row 40 }
        40: CopyTile3x16(gOffscreen + 20480 + cx, tile);
        41: CopyTile3x8(gOffscreen + 20992 + cx, tile);  { the top 8 lines at unit row 41 }
      end;
    94:  { 2 units left of the view: only the right column (tile + 2), at column 0 }
      case cy of
        0..39: CopyTile1x24(cy * 512 + gOffscreen, tile + 2);
        94: CopyTile1x8(gOffscreen, tile + 50);
        95: CopyTile1x16(gOffscreen, tile + 26);
        40: CopyTile1x16(gOffscreen + 20480, tile + 2);
        41: CopyTile1x8(gOffscreen + 20992, tile + 2);
      end;
    95:  { 1 unit left: the right two columns (tile + 1), at column 0 }
      case cy of
        0..39: CopyTile2x24(cy * 512 + gOffscreen, tile + 1);
        94: CopyTile2x8(gOffscreen, tile + 49);
        95: CopyTile2x16(gOffscreen, tile + 25);
        40: CopyTile2x16(gOffscreen + 20480, tile + 1);
        41: CopyTile2x8(gOffscreen + 20992, tile + 1);
      end;
    40:  { at the right edge: the left two columns, at column 40 }
      case cy of
        0..39: CopyTile2x24(gOffscreen + 40 + cy * 512, tile);
        94: CopyTile2x8(gOffscreen + 40, tile + 48);
        95: CopyTile2x16(gOffscreen + 40, tile + 24);
        40: CopyTile2x16(gOffscreen + 20480 + 40, tile);
        41: CopyTile2x8(gOffscreen + 20992 + 40, tile);
      end;
    41:  { the left column only, at column 41 }
      case cy of
        0..39: CopyTile1x24(gOffscreen + 41 + cy * 512, tile);
        94: CopyTile1x8(gOffscreen + 41, tile + 48);
        95: CopyTile1x16(gOffscreen + 41, tile + 24);
        40: CopyTile1x16(gOffscreen + 20480 + 41, tile);
        41: CopyTile1x8(gOffscreen + 20992 + 41, tile);
      end;
  end;
end;
