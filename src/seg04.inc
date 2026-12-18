{ seg04.inc: Gauntlet CODE 4 (26654 bytes): the masked sprite blitter. }
{ Offsets: segment offset after the 4-byte CODE header (of the LINK; a zero slot precedes it unless
  the procedure saves registers). JT[n] = jump-table index. Bodies are in original order.
  The blitters' machine code comes from asm/sprblit.s (tools/asm2inc.py). }
{$S Seg04}
{$D+}

{ forward declarations: they fix the jump-table order of this segment (do not reorder) }
procedure DRAWSPRI(col: integer; row: integer; image: longint; mask: longint); forward;   { JT[63] }

{ $0004 JT[64] 20 bytes, frame 0, MacsBug LOADSPRI: empty; calling it loads this segment }
{ Called by the segment preloader in CODE 12 to bring this segment into memory. }
procedure LOADSPRI;
begin
end;

{ The INLINE word lists between the asm markers are assembled from asm/sprblit.s by
  tools/asm2inc.py: edit the .s file, not the words. }

{ SprBlit4x32: draw 4 bytes x 32 lines: dest := dest and mask or image (64 bytes per line) }
procedure SprBlit4x32(dest, image, mask: longint);
  { asm: sprblit.s SprBlit4x32 begin }
  inline
    $48E7, $80E0, $246F, $0010, $226F, $0014, { movem.l d0/a0-a2,-(sp); movea.l 16(sp),a2; movea.l 20(sp),a1 }
    $206F, $0018,                      { movea.l 24(sp),a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $4CDF, $0701, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a2; adda.l #12,sp }
  { asm: sprblit.s SprBlit4x32 end }

{ SprBlit4x8: draw 4 bytes x 8 lines: dest := dest and mask or image (64 bytes per line) }
procedure SprBlit4x8(dest, image, mask: longint);
  { asm: sprblit.s SprBlit4x8 begin }
  inline
    $48E7, $80E0, $246F, $0010, $226F, $0014, { movem.l d0/a0-a2,-(sp); movea.l 16(sp),a2; movea.l 20(sp),a1 }
    $206F, $0018,                      { movea.l 24(sp),a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $4CDF, $0701, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a2; adda.l #12,sp }
  { asm: sprblit.s SprBlit4x8 end }

{ SprBlit4x16: draw 4 bytes x 16 lines: dest := dest and mask or image (64 bytes per line) }
procedure SprBlit4x16(dest, image, mask: longint);
  { asm: sprblit.s SprBlit4x16 begin }
  inline
    $48E7, $80E0, $246F, $0010, $226F, $0014, { movem.l d0/a0-a2,-(sp); movea.l 16(sp),a2; movea.l 20(sp),a1 }
    $206F, $0018,                      { movea.l 24(sp),a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $4CDF, $0701, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a2; adda.l #12,sp }
  { asm: sprblit.s SprBlit4x16 end }

{ SprBlit4x24: draw 4 bytes x 24 lines: dest := dest and mask or image (64 bytes per line) }
procedure SprBlit4x24(dest, image, mask: longint);
  { asm: sprblit.s SprBlit4x24 begin }
  inline
    $48E7, $80E0, $246F, $0010, $226F, $0014, { movem.l d0/a0-a2,-(sp); movea.l 16(sp),a2; movea.l 20(sp),a1 }
    $206F, $0018,                      { movea.l 24(sp),a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $D0FC, $003C,                      { adda.w #ROWBYTES-4,a0 }
    $4CDF, $0701, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a2; adda.l #12,sp }
  { asm: sprblit.s SprBlit4x24 end }

{ SprBlit3x32: draw 3 bytes x 32 lines: dest := dest and mask or image (64 bytes per line) }
procedure SprBlit3x32(dest, image, mask: longint);
  { asm: sprblit.s SprBlit3x32 begin }
  inline
    $48E7, $80E0, $246F, $0010, $226F, $0014, { movem.l d0/a0-a2,-(sp); movea.l 16(sp),a2; movea.l 20(sp),a1 }
    $206F, $0018,                      { movea.l 24(sp),a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $4CDF, $0701, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a2; adda.l #12,sp }
  { asm: sprblit.s SprBlit3x32 end }

{ SprBlit3x8: draw 3 bytes x 8 lines: dest := dest and mask or image (64 bytes per line) }
procedure SprBlit3x8(dest, image, mask: longint);
  { asm: sprblit.s SprBlit3x8 begin }
  inline
    $48E7, $80E0, $246F, $0010, $226F, $0014, { movem.l d0/a0-a2,-(sp); movea.l 16(sp),a2; movea.l 20(sp),a1 }
    $206F, $0018,                      { movea.l 24(sp),a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $4CDF, $0701, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a2; adda.l #12,sp }
  { asm: sprblit.s SprBlit3x8 end }

{ SprBlit3x16: draw 3 bytes x 16 lines: dest := dest and mask or image (64 bytes per line) }
procedure SprBlit3x16(dest, image, mask: longint);
  { asm: sprblit.s SprBlit3x16 begin }
  inline
    $48E7, $80E0, $246F, $0010, $226F, $0014, { movem.l d0/a0-a2,-(sp); movea.l 16(sp),a2; movea.l 20(sp),a1 }
    $206F, $0018,                      { movea.l 24(sp),a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $4CDF, $0701, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a2; adda.l #12,sp }
  { asm: sprblit.s SprBlit3x16 end }

{ SprBlit3x24: draw 3 bytes x 24 lines: dest := dest and mask or image (64 bytes per line) }
procedure SprBlit3x24(dest, image, mask: longint);
  { asm: sprblit.s SprBlit3x24 begin }
  inline
    $48E7, $80E0, $246F, $0010, $226F, $0014, { movem.l d0/a0-a2,-(sp); movea.l 16(sp),a2; movea.l 20(sp),a1 }
    $206F, $0018,                      { movea.l 24(sp),a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5289, $528A, $D0FC, $003D,        { addq.l #SPRBYTES-3,a1; addq.l #SPRBYTES-3,a2; adda.w #ROWBYTES-3,a0 }
    $4CDF, $0701, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a2; adda.l #12,sp }
  { asm: sprblit.s SprBlit3x24 end }

{ SprBlit2x32: draw 2 bytes x 32 lines: dest := dest and mask or image (64 bytes per line) }
procedure SprBlit2x32(dest, image, mask: longint);
  { asm: sprblit.s SprBlit2x32 begin }
  inline
    $48E7, $80E0, $246F, $0010, $226F, $0014, { movem.l d0/a0-a2,-(sp); movea.l 16(sp),a2; movea.l 20(sp),a1 }
    $206F, $0018,                      { movea.l 24(sp),a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $4CDF, $0701, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a2; adda.l #12,sp }
  { asm: sprblit.s SprBlit2x32 end }

{ SprBlit2x8: draw 2 bytes x 8 lines: dest := dest and mask or image (64 bytes per line) }
procedure SprBlit2x8(dest, image, mask: longint);
  { asm: sprblit.s SprBlit2x8 begin }
  inline
    $48E7, $80E0, $246F, $0010, $226F, $0014, { movem.l d0/a0-a2,-(sp); movea.l 16(sp),a2; movea.l 20(sp),a1 }
    $206F, $0018,                      { movea.l 24(sp),a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $4CDF, $0701, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a2; adda.l #12,sp }
  { asm: sprblit.s SprBlit2x8 end }

{ SprBlit2x16: draw 2 bytes x 16 lines: dest := dest and mask or image (64 bytes per line) }
procedure SprBlit2x16(dest, image, mask: longint);
  { asm: sprblit.s SprBlit2x16 begin }
  inline
    $48E7, $80E0, $246F, $0010, $226F, $0014, { movem.l d0/a0-a2,-(sp); movea.l 16(sp),a2; movea.l 20(sp),a1 }
    $206F, $0018,                      { movea.l 24(sp),a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $4CDF, $0701, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a2; adda.l #12,sp }
  { asm: sprblit.s SprBlit2x16 end }

{ SprBlit2x24: draw 2 bytes x 24 lines: dest := dest and mask or image (64 bytes per line) }
procedure SprBlit2x24(dest, image, mask: longint);
  { asm: sprblit.s SprBlit2x24 begin }
  inline
    $48E7, $80E0, $246F, $0010, $226F, $0014, { movem.l d0/a0-a2,-(sp); movea.l 16(sp),a2; movea.l 20(sp),a1 }
    $206F, $0018,                      { movea.l 24(sp),a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5489, $548A, $D0FC, $003E,        { addq.l #SPRBYTES-2,a1; addq.l #SPRBYTES-2,a2; adda.w #ROWBYTES-2,a0 }
    $4CDF, $0701, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a2; adda.l #12,sp }
  { asm: sprblit.s SprBlit2x24 end }

{ SprBlit1x32: draw 1 byte x 32 lines: dest := dest and mask or image (64 bytes per line) }
procedure SprBlit1x32(dest, image, mask: longint);
  { asm: sprblit.s SprBlit1x32 begin }
  inline
    $48E7, $80E0, $246F, $0010, $226F, $0014, { movem.l d0/a0-a2,-(sp); movea.l 16(sp),a2; movea.l 20(sp),a1 }
    $206F, $0018,                      { movea.l 24(sp),a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $4CDF, $0701, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a2; adda.l #12,sp }
  { asm: sprblit.s SprBlit1x32 end }

{ SprBlit1x8: draw 1 byte x 8 lines: dest := dest and mask or image (64 bytes per line) }
procedure SprBlit1x8(dest, image, mask: longint);
  { asm: sprblit.s SprBlit1x8 begin }
  inline
    $48E7, $80E0, $246F, $0010, $226F, $0014, { movem.l d0/a0-a2,-(sp); movea.l 16(sp),a2; movea.l 20(sp),a1 }
    $206F, $0018,                      { movea.l 24(sp),a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $4CDF, $0701, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a2; adda.l #12,sp }
  { asm: sprblit.s SprBlit1x8 end }

{ SprBlit1x16: draw 1 byte x 16 lines: dest := dest and mask or image (64 bytes per line) }
procedure SprBlit1x16(dest, image, mask: longint);
  { asm: sprblit.s SprBlit1x16 begin }
  inline
    $48E7, $80E0, $246F, $0010, $226F, $0014, { movem.l d0/a0-a2,-(sp); movea.l 16(sp),a2; movea.l 20(sp),a1 }
    $206F, $0018,                      { movea.l 24(sp),a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $4CDF, $0701, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a2; adda.l #12,sp }
  { asm: sprblit.s SprBlit1x16 end }

{ SprBlit1x24: draw 1 byte x 24 lines: dest := dest and mask or image (64 bytes per line) }
procedure SprBlit1x24(dest, image, mask: longint);
  { asm: sprblit.s SprBlit1x24 begin }
  inline
    $48E7, $80E0, $246F, $0010, $226F, $0014, { movem.l d0/a0-a2,-(sp); movea.l 16(sp),a2; movea.l 20(sp),a1 }
    $206F, $0018,                      { movea.l 24(sp),a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $1010, $C01A, $8019, $10C0,        { move.b (a0),d0; and.b (a2)+,d0; or.b (a1)+,d0; move.b d0,(a0)+ }
    $5689, $568A, $D0FC, $003F,        { addq.l #SPRBYTES-1,a1; addq.l #SPRBYTES-1,a2; adda.w #ROWBYTES-1,a0 }
    $4CDF, $0701, $DFFC, $0000, $000C; { movem.l (sp)+,d0/a0-a2; adda.l #12,sp }
  { asm: sprblit.s SprBlit1x24 end }

{ $0018 JT[63] 26634 bytes, frame 0, MacsBug DRAWSPRI
  Draws a 32x32 sprite (image and mask: 4 bytes x 32 lines each) into the offscreen buffer gOffscreen.
  col, row: map position, converted with gColTable into a byte column 0..41 and an 8-line row 1..42
  of the 42x42 playfield; values 93..95 and 94, 95, 0 are 3..1 units off the left or top edge.
  The sprite covers rows row-1..row+2 (512 bytes per 8-line row): rows 40..42 start at
  19968, 20480 and 20992 and are clipped at the bottom; image and mask skip 32 bytes per clipped
  row at the top and 1 byte per clipped column on the left.
  Original bug kept: col 93 with row 41 or 42 passes the offset without the buffer base gOffscreen. }
procedure DRAWSPRI;
begin
  { position relative to the view in units of 8 pixels, wrapped to 0..95 (+96 keeps the index
    positive) }
  col := gColTable[col - gScroll.h + 96];
  row := gColTable[row - gScroll.v + 96];
  { a sprite is 32x32 pixels: 4 bytes x 32 lines of image and of mask (+32 skips 8 lines). It is
    drawn from unit row row-1, so row 1..39 shows all of it. Clip it at the edges of the
    42x42-unit view }
  case col of
    0..38:  { all four byte columns visible }
      case row of
        { all 32 lines visible }
        1..39: SprBlit4x32(gOffscreen + (row - 1) * 512 + col, image, mask);
        { starts 3 units above the view: the bottom 8 lines }
        94: SprBlit4x8(gOffscreen + col, image + 96, mask + 96);
        { 2 units above: the bottom 16 lines }
        95: SprBlit4x16(gOffscreen + col, image + 64, mask + 64);
        { 1 unit above: the bottom 24 lines }
        0: SprBlit4x24(gOffscreen + col, image + 32, mask + 32);
        { at the bottom edge: the top 24 lines from unit row 39 }
        40: SprBlit4x24(gOffscreen + 19968 + col, image, mask);
        41: SprBlit4x16(gOffscreen + 20480 + col, image, mask);  { the top 16 lines from row 40 }
        42: SprBlit4x8(gOffscreen + 20992 + col, image, mask);  { the top 8 lines from row 41 }
      end;
    93:  { 3 units left of the view: only the rightmost byte (+3), at column 0 }
      case row of
        1..39: SprBlit1x32(gOffscreen + (row - 1) * 512, image + 3, mask + 3);
        94: SprBlit1x8(gOffscreen, image + 96 + 3, mask + 96 + 3);
        95: SprBlit1x16(gOffscreen, image + 64 + 3, mask + 64 + 3);
        0: SprBlit1x24(gOffscreen, image + 32 + 3, mask + 32 + 3);
        40: SprBlit1x24(gOffscreen + 19968, image + 3, mask + 3);
        41: SprBlit1x16(20480, image + 3, mask + 3);  { sic: no gOffscreen }
        42: SprBlit1x8(20992, image + 3, mask + 3);  { sic: no gOffscreen }
      end;
    94:  { 2 units left: the right two bytes (+2) }
      case row of
        1..39: SprBlit2x32(gOffscreen + (row - 1) * 512, image + 2, mask + 2);
        94: SprBlit2x8(gOffscreen, image + 96 + 2, mask + 96 + 2);
        95: SprBlit2x16(gOffscreen, image + 64 + 2, mask + 64 + 2);
        0: SprBlit2x24(gOffscreen, image + 32 + 2, mask + 32 + 2);
        40: SprBlit2x24(gOffscreen + 19968, image + 2, mask + 2);
        41: SprBlit2x16(gOffscreen + 20480, image + 2, mask + 2);
        42: SprBlit2x8(gOffscreen + 20992, image + 2, mask + 2);
      end;
    95:  { 1 unit left: the right three bytes (+1) }
      case row of
        1..39: SprBlit3x32(gOffscreen + (row - 1) * 512, image + 1, mask + 1);
        94: SprBlit3x8(gOffscreen, image + 96 + 1, mask + 96 + 1);
        95: SprBlit3x16(gOffscreen, image + 64 + 1, mask + 64 + 1);
        0: SprBlit3x24(gOffscreen, image + 32 + 1, mask + 32 + 1);
        40: SprBlit3x24(gOffscreen + 19968, image + 1, mask + 1);
        41: SprBlit3x16(gOffscreen + 20480, image + 1, mask + 1);
        42: SprBlit3x8(gOffscreen + 20992, image + 1, mask + 1);
      end;
    39:  { at the right edge: the left three bytes, at column 39 }
      case row of
        1..39: SprBlit3x32(gOffscreen + (row - 1) * 512 + 39, image, mask);
        94: SprBlit3x8(gOffscreen + 39, image + 96, mask + 96);
        95: SprBlit3x16(gOffscreen + 39, image + 64, mask + 64);
        0: SprBlit3x24(gOffscreen + 39, image + 32, mask + 32);
        40: SprBlit3x24(gOffscreen + 19968 + 39, image, mask);
        41: SprBlit3x16(gOffscreen + 20480 + 39, image, mask);
        42: SprBlit3x8(gOffscreen + 20992 + 39, image, mask);
      end;
    40:  { the left two bytes, at column 40 }
      case row of
        1..39: SprBlit2x32(gOffscreen + (row - 1) * 512 + 40, image, mask);
        94: SprBlit2x8(gOffscreen + 40, image + 96, mask + 96);
        95: SprBlit2x16(gOffscreen + 40, image + 64, mask + 64);
        0: SprBlit2x24(gOffscreen + 40, image + 32, mask + 32);
        40: SprBlit2x24(gOffscreen + 19968 + 40, image, mask);
        41: SprBlit2x16(gOffscreen + 20480 + 40, image, mask);
        42: SprBlit2x8(gOffscreen + 20992 + 40, image, mask);
      end;
    41:  { the left byte only, at column 41 }
      case row of
        1..39: SprBlit1x32(gOffscreen + (row - 1) * 512 + 41, image, mask);
        94: SprBlit1x8(gOffscreen + 41, image + 96, mask + 96);
        95: SprBlit1x16(gOffscreen + 41, image + 64, mask + 64);
        0: SprBlit1x24(gOffscreen + 41, image + 32, mask + 32);
        40: SprBlit1x24(gOffscreen + 19968 + 41, image, mask);
        41: SprBlit1x16(gOffscreen + 20480 + 41, image, mask);
        42: SprBlit1x8(gOffscreen + 20992 + 41, image, mask);
      end;
  end;
end;
