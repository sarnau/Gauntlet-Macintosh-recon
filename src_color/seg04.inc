{ seg04.inc: Gauntlet (Color) CODE 4 (9428 bytes): the 4-bit masked sprite blitter. }
{ Offsets: segment offset after the 4-byte CODE header (of the LINK; a zero slot precedes it unless
  the procedure saves registers). JT[n] = Color jump-table index. Bodies are in original order.
  The blitters' machine code comes from asm/sprblit.s (tools/asm2inc.py). }
{$S Seg04}
{$D-}

{ forward declarations: they fix the jump-table order of this segment (do not reorder) }
procedure DRAWSPRI(col, row: integer; image, mask: longint); forward;   { JT[61] }

{ $0004 JT[62] 12 bytes, frame 0; B&W CODE 4 $0000 JT[64] LOADSPRI: empty; calling it loads this segment }
{ Called by the segment preloader in CODE 12 to bring this segment into memory. }
procedure LOADSPRI;
begin
end;

{ The INLINE word lists between the asm markers are assembled from asm/sprblit.s by
  tools/asm2inc.py: edit the .s file, not the words. }

{ SprBlit16x32: copy 16 bytes (32 pixels) x 32 lines of image to base + offset, skipping colour 7;
  the image is 16 bytes per line, the destination 256 bytes per line }
procedure SprBlit16x32(offset, image, base: longint);
  { asm: sprblit.s SprBlit16x32 begin }
  inline
    $48E7, $C0C0, $206F, $0010,        { movem.l d0-d1/a0-a1,-(sp); movea.l 16(sp),a0 }
    $226F, $0014, $D1EF, $0018, $323C, $0020, { movea.l 20(sp),a1; adda.l 24(sp),a0; move.w #32,d1 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $D1FC, $0000, $00F0, $5341, $6600, $FF36, { adda.l #ROWBYTES-16,a0; subq.w #1,d1; bne.w .line }
    $4CDF, $0303, $DFFC, $0000, $000C; { movem.l (sp)+,d0-d1/a0-a1; adda.l #12,sp }
  { asm: sprblit.s SprBlit16x32 end }

{ SprBlit16x8: copy 16 bytes (32 pixels) x 8 lines of image to base + offset, skipping colour 7;
  the image is 16 bytes per line, the destination 256 bytes per line }
procedure SprBlit16x8(offset, image, base: longint);
  { asm: sprblit.s SprBlit16x8 begin }
  inline
    $48E7, $C0C0, $206F, $0010,        { movem.l d0-d1/a0-a1,-(sp); movea.l 16(sp),a0 }
    $226F, $0014, $D1EF, $0018, $323C, $0008, { movea.l 20(sp),a1; adda.l 24(sp),a0; move.w #8,d1 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $D1FC, $0000, $00F0, $5341, $6600, $FF36, { adda.l #ROWBYTES-16,a0; subq.w #1,d1; bne.w .line }
    $4CDF, $0303, $DFFC, $0000, $000C; { movem.l (sp)+,d0-d1/a0-a1; adda.l #12,sp }
  { asm: sprblit.s SprBlit16x8 end }

{ SprBlit16x16: copy 16 bytes (32 pixels) x 16 lines of image to base + offset, skipping colour 7;
  the image is 16 bytes per line, the destination 256 bytes per line }
procedure SprBlit16x16(offset, image, base: longint);
  { asm: sprblit.s SprBlit16x16 begin }
  inline
    $48E7, $C0C0, $206F, $0010,        { movem.l d0-d1/a0-a1,-(sp); movea.l 16(sp),a0 }
    $226F, $0014, $D1EF, $0018, $323C, $0010, { movea.l 20(sp),a1; adda.l 24(sp),a0; move.w #16,d1 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $D1FC, $0000, $00F0, $5341, $6600, $FF36, { adda.l #ROWBYTES-16,a0; subq.w #1,d1; bne.w .line }
    $4CDF, $0303, $DFFC, $0000, $000C; { movem.l (sp)+,d0-d1/a0-a1; adda.l #12,sp }
  { asm: sprblit.s SprBlit16x16 end }

{ SprBlit16x24: copy 16 bytes (32 pixels) x 24 lines of image to base + offset, skipping colour 7;
  the image is 16 bytes per line, the destination 256 bytes per line }
procedure SprBlit16x24(offset, image, base: longint);
  { asm: sprblit.s SprBlit16x24 begin }
  inline
    $48E7, $C0C0, $206F, $0010,        { movem.l d0-d1/a0-a1,-(sp); movea.l 16(sp),a0 }
    $226F, $0014, $D1EF, $0018, $323C, $0018, { movea.l 20(sp),a1; adda.l 24(sp),a0; move.w #24,d1 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $D1FC, $0000, $00F0, $5341, $6600, $FF36, { adda.l #ROWBYTES-16,a0; subq.w #1,d1; bne.w .line }
    $4CDF, $0303, $DFFC, $0000, $000C; { movem.l (sp)+,d0-d1/a0-a1; adda.l #12,sp }
  { asm: sprblit.s SprBlit16x24 end }

{ SprBlit4x32: copy 4 bytes (8 pixels) x 32 lines of image to base + offset, skipping colour 7;
  the image is 16 bytes per line, the destination 256 bytes per line }
procedure SprBlit4x32(offset, image, base: longint);
  { asm: sprblit.s SprBlit4x32 begin }
  inline
    $48E7, $C0C0, $206F, $0010,        { movem.l d0-d1/a0-a1,-(sp); movea.l 16(sp),a0 }
    $226F, $0014, $D1EF, $0018, $323C, $0020, { movea.l 20(sp),a1; adda.l 24(sp),a0; move.w #32,d1 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $D3FC, $0000, $000C,               { adda.l #SPRBYTES-4,a1 }
    $D1FC, $0000, $00FC, $5341, $6600, $FFC0, { adda.l #ROWBYTES-4,a0; subq.w #1,d1; bne.w .line }
    $4CDF, $0303, $DFFC, $0000, $000C; { movem.l (sp)+,d0-d1/a0-a1; adda.l #12,sp }
  { asm: sprblit.s SprBlit4x32 end }

{ SprBlit4x8: copy 4 bytes (8 pixels) x 8 lines of image to base + offset, skipping colour 7;
  the image is 16 bytes per line, the destination 256 bytes per line }
procedure SprBlit4x8(offset, image, base: longint);
  { asm: sprblit.s SprBlit4x8 begin }
  inline
    $48E7, $C0C0, $206F, $0010,        { movem.l d0-d1/a0-a1,-(sp); movea.l 16(sp),a0 }
    $226F, $0014, $D1EF, $0018, $323C, $0008, { movea.l 20(sp),a1; adda.l 24(sp),a0; move.w #8,d1 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $D3FC, $0000, $000C,               { adda.l #SPRBYTES-4,a1 }
    $D1FC, $0000, $00FC, $5341, $6600, $FFC0, { adda.l #ROWBYTES-4,a0; subq.w #1,d1; bne.w .line }
    $4CDF, $0303, $DFFC, $0000, $000C; { movem.l (sp)+,d0-d1/a0-a1; adda.l #12,sp }
  { asm: sprblit.s SprBlit4x8 end }

{ SprBlit4x16: copy 4 bytes (8 pixels) x 16 lines of image to base + offset, skipping colour 7;
  the image is 16 bytes per line, the destination 256 bytes per line }
procedure SprBlit4x16(offset, image, base: longint);
  { asm: sprblit.s SprBlit4x16 begin }
  inline
    $48E7, $C0C0, $206F, $0010,        { movem.l d0-d1/a0-a1,-(sp); movea.l 16(sp),a0 }
    $226F, $0014, $D1EF, $0018, $323C, $0010, { movea.l 20(sp),a1; adda.l 24(sp),a0; move.w #16,d1 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $D3FC, $0000, $000C,               { adda.l #SPRBYTES-4,a1 }
    $D1FC, $0000, $00FC, $5341, $6600, $FFC0, { adda.l #ROWBYTES-4,a0; subq.w #1,d1; bne.w .line }
    $4CDF, $0303, $DFFC, $0000, $000C; { movem.l (sp)+,d0-d1/a0-a1; adda.l #12,sp }
  { asm: sprblit.s SprBlit4x16 end }

{ SprBlit4x24: copy 4 bytes (8 pixels) x 24 lines of image to base + offset, skipping colour 7;
  the image is 16 bytes per line, the destination 256 bytes per line }
procedure SprBlit4x24(offset, image, base: longint);
  { asm: sprblit.s SprBlit4x24 begin }
  inline
    $48E7, $C0C0, $206F, $0010,        { movem.l d0-d1/a0-a1,-(sp); movea.l 16(sp),a0 }
    $226F, $0014, $D1EF, $0018, $323C, $0018, { movea.l 20(sp),a1; adda.l 24(sp),a0; move.w #24,d1 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $D3FC, $0000, $000C,               { adda.l #SPRBYTES-4,a1 }
    $D1FC, $0000, $00FC, $5341, $6600, $FFC0, { adda.l #ROWBYTES-4,a0; subq.w #1,d1; bne.w .line }
    $4CDF, $0303, $DFFC, $0000, $000C; { movem.l (sp)+,d0-d1/a0-a1; adda.l #12,sp }
  { asm: sprblit.s SprBlit4x24 end }

{ SprBlit8x32: copy 8 bytes (16 pixels) x 32 lines of image to base + offset, skipping colour 7;
  the image is 16 bytes per line, the destination 256 bytes per line }
procedure SprBlit8x32(offset, image, base: longint);
  { asm: sprblit.s SprBlit8x32 begin }
  inline
    $48E7, $C0C0, $206F, $0010,        { movem.l d0-d1/a0-a1,-(sp); movea.l 16(sp),a0 }
    $226F, $0014, $D1EF, $0018, $323C, $0020, { movea.l 20(sp),a1; adda.l 24(sp),a0; move.w #32,d1 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $5089,                             { addq.l #SPRBYTES-8,a1 }
    $D1FC, $0000, $00F8, $5341, $6600, $FF94, { adda.l #ROWBYTES-8,a0; subq.w #1,d1; bne.w .line }
    $4CDF, $0303, $DFFC, $0000, $000C; { movem.l (sp)+,d0-d1/a0-a1; adda.l #12,sp }
  { asm: sprblit.s SprBlit8x32 end }

{ SprBlit8x8: copy 8 bytes (16 pixels) x 8 lines of image to base + offset, skipping colour 7;
  the image is 16 bytes per line, the destination 256 bytes per line }
procedure SprBlit8x8(offset, image, base: longint);
  { asm: sprblit.s SprBlit8x8 begin }
  inline
    $48E7, $C0C0, $206F, $0010,        { movem.l d0-d1/a0-a1,-(sp); movea.l 16(sp),a0 }
    $226F, $0014, $D1EF, $0018, $323C, $0008, { movea.l 20(sp),a1; adda.l 24(sp),a0; move.w #8,d1 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $5089,                             { addq.l #SPRBYTES-8,a1 }
    $D1FC, $0000, $00F8, $5341, $6600, $FF94, { adda.l #ROWBYTES-8,a0; subq.w #1,d1; bne.w .line }
    $4CDF, $0303, $DFFC, $0000, $000C; { movem.l (sp)+,d0-d1/a0-a1; adda.l #12,sp }
  { asm: sprblit.s SprBlit8x8 end }

{ SprBlit8x16: copy 8 bytes (16 pixels) x 16 lines of image to base + offset, skipping colour 7;
  the image is 16 bytes per line, the destination 256 bytes per line }
procedure SprBlit8x16(offset, image, base: longint);
  { asm: sprblit.s SprBlit8x16 begin }
  inline
    $48E7, $C0C0, $206F, $0010,        { movem.l d0-d1/a0-a1,-(sp); movea.l 16(sp),a0 }
    $226F, $0014, $D1EF, $0018, $323C, $0010, { movea.l 20(sp),a1; adda.l 24(sp),a0; move.w #16,d1 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $5089,                             { addq.l #SPRBYTES-8,a1 }
    $D1FC, $0000, $00F8, $5341, $6600, $FF94, { adda.l #ROWBYTES-8,a0; subq.w #1,d1; bne.w .line }
    $4CDF, $0303, $DFFC, $0000, $000C; { movem.l (sp)+,d0-d1/a0-a1; adda.l #12,sp }
  { asm: sprblit.s SprBlit8x16 end }

{ SprBlit8x24: copy 8 bytes (16 pixels) x 24 lines of image to base + offset, skipping colour 7;
  the image is 16 bytes per line, the destination 256 bytes per line }
procedure SprBlit8x24(offset, image, base: longint);
  { asm: sprblit.s SprBlit8x24 begin }
  inline
    $48E7, $C0C0, $206F, $0010,        { movem.l d0-d1/a0-a1,-(sp); movea.l 16(sp),a0 }
    $226F, $0014, $D1EF, $0018, $323C, $0018, { movea.l 20(sp),a1; adda.l 24(sp),a0; move.w #24,d1 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $5089,                             { addq.l #SPRBYTES-8,a1 }
    $D1FC, $0000, $00F8, $5341, $6600, $FF94, { adda.l #ROWBYTES-8,a0; subq.w #1,d1; bne.w .line }
    $4CDF, $0303, $DFFC, $0000, $000C; { movem.l (sp)+,d0-d1/a0-a1; adda.l #12,sp }
  { asm: sprblit.s SprBlit8x24 end }

{ SprBlit12x32: copy 12 bytes (24 pixels) x 32 lines of image to base + offset, skipping colour 7;
  the image is 16 bytes per line, the destination 256 bytes per line }
procedure SprBlit12x32(offset, image, base: longint);
  { asm: sprblit.s SprBlit12x32 begin }
  inline
    $48E7, $C0C0, $206F, $0010,        { movem.l d0-d1/a0-a1,-(sp); movea.l 16(sp),a0 }
    $226F, $0014, $D1EF, $0018, $323C, $0020, { movea.l 20(sp),a1; adda.l 24(sp),a0; move.w #32,d1 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $5889,                             { addq.l #SPRBYTES-12,a1 }
    $D1FC, $0000, $00F4, $5341, $6600, $FF64, { adda.l #ROWBYTES-12,a0; subq.w #1,d1; bne.w .line }
    $4CDF, $0303, $DFFC, $0000, $000C; { movem.l (sp)+,d0-d1/a0-a1; adda.l #12,sp }
  { asm: sprblit.s SprBlit12x32 end }

{ SprBlit12x8: copy 12 bytes (24 pixels) x 8 lines of image to base + offset, skipping colour 7;
  the image is 16 bytes per line, the destination 256 bytes per line }
procedure SprBlit12x8(offset, image, base: longint);
  { asm: sprblit.s SprBlit12x8 begin }
  inline
    $48E7, $C0C0, $206F, $0010,        { movem.l d0-d1/a0-a1,-(sp); movea.l 16(sp),a0 }
    $226F, $0014, $D1EF, $0018, $323C, $0008, { movea.l 20(sp),a1; adda.l 24(sp),a0; move.w #8,d1 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $5889,                             { addq.l #SPRBYTES-12,a1 }
    $D1FC, $0000, $00F4, $5341, $6600, $FF64, { adda.l #ROWBYTES-12,a0; subq.w #1,d1; bne.w .line }
    $4CDF, $0303, $DFFC, $0000, $000C; { movem.l (sp)+,d0-d1/a0-a1; adda.l #12,sp }
  { asm: sprblit.s SprBlit12x8 end }

{ SprBlit12x16: copy 12 bytes (24 pixels) x 16 lines of image to base + offset, skipping colour 7;
  the image is 16 bytes per line, the destination 256 bytes per line }
procedure SprBlit12x16(offset, image, base: longint);
  { asm: sprblit.s SprBlit12x16 begin }
  inline
    $48E7, $C0C0, $206F, $0010,        { movem.l d0-d1/a0-a1,-(sp); movea.l 16(sp),a0 }
    $226F, $0014, $D1EF, $0018, $323C, $0010, { movea.l 20(sp),a1; adda.l 24(sp),a0; move.w #16,d1 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $5889,                             { addq.l #SPRBYTES-12,a1 }
    $D1FC, $0000, $00F4, $5341, $6600, $FF64, { adda.l #ROWBYTES-12,a0; subq.w #1,d1; bne.w .line }
    $4CDF, $0303, $DFFC, $0000, $000C; { movem.l (sp)+,d0-d1/a0-a1; adda.l #12,sp }
  { asm: sprblit.s SprBlit12x16 end }

{ SprBlit12x24: copy 12 bytes (24 pixels) x 24 lines of image to base + offset, skipping colour 7;
  the image is 16 bytes per line, the destination 256 bytes per line }
procedure SprBlit12x24(offset, image, base: longint);
  { asm: sprblit.s SprBlit12x24 begin }
  inline
    $48E7, $C0C0, $206F, $0010,        { movem.l d0-d1/a0-a1,-(sp); movea.l 16(sp),a0 }
    $226F, $0014, $D1EF, $0018, $323C, $0018, { movea.l 20(sp),a1; adda.l 24(sp),a0; move.w #24,d1 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $1019, $B03C, $7777, $6702, $1080, { move.b (a1)+,d0; cmp.b #CLEAR,d0; beq.s *+4; move.b d0,(a0) }
    $5288,                             { addq.l #1,a0 }
    $5889,                             { addq.l #SPRBYTES-12,a1 }
    $D1FC, $0000, $00F4, $5341, $6600, $FF64, { adda.l #ROWBYTES-12,a0; subq.w #1,d1; bne.w .line }
    $4CDF, $0303, $DFFC, $0000, $000C; { movem.l (sp)+,d0-d1/a0-a1; adda.l #12,sp }
  { asm: sprblit.s SprBlit12x24 end }

{ $0010 JT[61] 9416 bytes, frame 4
  Draws a 32x32 sprite (image: 16 bytes x 32 lines, 4 bits per pixel, colour 7 = transparent) into
  the offscreen pixmap of gOffPort (rowBytes 256, 8-line rows of 2048 bytes, 4 bytes per column).
  col, row: map position, converted with gColTable into a column 0..41 and an 8-line row 1..42;
  93..95 and 94, 95, 0 are 3..1 units off the left or top edge, rows 40..42 are clipped at the
  bottom.  mask is not used any more (the B&W version needed it).
  Original typo kept: col 39..41 with row 42 use 94124.. instead of 84124.. (= 41 * 2048 + col * 4). }
procedure DRAWSPRI;
var
  base: longint;
begin
  { position relative to the view in units of 8 pixels, wrapped to 0..95 }
  col := gColTable[col - gScroll.h];
  row := gColTable[row - gScroll.v];
  base := ord(PixMapHandle(gOffPort.portBits.baseAddr)^^.baseAddr);
  { a sprite is 32x32 pixels at 4 bits a pixel: 16 bytes x 32 lines (+128 skips 8 lines), colour 7
    transparent. It is drawn from unit row row-1, so row 1..39 shows all of it. The pixmap has 4
    bytes per unit column and 2048 per unit row. Clip it at the edges of the 42x42-unit view }
  case col of
    0..38:  { all four unit columns visible }
      case row of
        1..39: SprBlit16x32(ord4(row - 1) shl 11 + col * 4, image, base);  { all 32 lines visible }
        { starts 3 units above the view: the bottom 8 lines }
        94: SprBlit16x8(col * 4, image + 384, base);
        95: SprBlit16x16(col * 4, image + 256, base);  { 2 units above: the bottom 16 lines }
        0: SprBlit16x24(col * 4, image + 128, base);  { 1 unit above: the bottom 24 lines }
        { at the bottom edge: the top 24 lines from unit row 39 }
        40: SprBlit16x24(col * 4 + 79872, image, base);
        41: SprBlit16x16(col * 4 + 81920, image, base);  { the top 16 lines from row 40 }
        42: SprBlit16x8(col * 4 + 83968, image, base);  { the top 8 lines from row 41 }
      end;
    93:  { 3 units left of the view: only the rightmost unit (+12), at column 0 }
      case row of
        1..39: SprBlit4x32(ord4(row - 1) shl 11, image + 12, base);
        94: SprBlit4x8(0, image + 384 + 12, base);
        95: SprBlit4x16(0, image + 256 + 12, base);
        0: SprBlit4x24(0, image + 128 + 12, base);
        40: SprBlit4x24(79872, image + 12, base);
        41: SprBlit4x16(81920, image + 12, base);
        42: SprBlit4x8(83968, image + 12, base);
      end;
    94:  { 2 units left: the right two units (+8) }
      case row of
        1..39: SprBlit8x32(ord4(row - 1) shl 11, image + 8, base);
        94: SprBlit8x8(0, image + 384 + 8, base);
        95: SprBlit8x16(0, image + 256 + 8, base);
        0: SprBlit8x24(0, image + 128 + 8, base);
        40: SprBlit8x24(79872, image + 8, base);
        41: SprBlit8x16(81920, image + 8, base);
        42: SprBlit8x8(83968, image + 8, base);
      end;
    95:  { 1 unit left: the right three units (+4) }
      case row of
        1..39: SprBlit12x32(ord4(row - 1) shl 11, image + 4, base);
        94: SprBlit12x8(0, image + 384 + 4, base);
        95: SprBlit12x16(0, image + 256 + 4, base);
        0: SprBlit12x24(0, image + 128 + 4, base);
        40: SprBlit12x24(79872, image + 4, base);
        41: SprBlit12x16(81920, image + 4, base);
        42: SprBlit12x8(83968, image + 4, base);
      end;
    39:  { at the right edge: the left three units, at column 39 }
      case row of
        1..39: SprBlit12x32(ord4(row - 1) shl 11 + 156, image, base);
        94: SprBlit12x8(156, image + 384, base);
        95: SprBlit12x16(156, image + 256, base);
        0: SprBlit12x24(156, image + 128, base);
        40: SprBlit12x24(80028, image, base);
        41: SprBlit12x16(82076, image, base);
        42: SprBlit12x8(94124, image, base);  { sic: 94... }
      end;
    40:  { the left two units, at column 40 }
      case row of
        1..39: SprBlit8x32(ord4(row - 1) shl 11 + 160, image, base);
        94: SprBlit8x8(160, image + 384, base);
        95: SprBlit8x16(160, image + 256, base);
        0: SprBlit8x24(160, image + 128, base);
        40: SprBlit8x24(80032, image, base);
        41: SprBlit8x16(82080, image, base);
        42: SprBlit8x8(94128, image, base);  { sic: 94... }
      end;
    41:  { the left unit only, at column 41 }
      case row of
        1..39: SprBlit4x32(ord4(row - 1) shl 11 + 164, image, base);
        94: SprBlit4x8(164, image + 384, base);
        95: SprBlit4x16(164, image + 256, base);
        0: SprBlit4x24(164, image + 128, base);
        40: SprBlit4x24(80036, image, base);
        41: SprBlit4x16(82084, image, base);
        42: SprBlit4x8(94132, image, base);  { sic: 94... }
      end;
  end;
end;
