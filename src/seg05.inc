{ seg05.inc: Gauntlet CODE 5 (2120 bytes): the playfield scroller. }
{ Offsets: segment offset after the 4-byte CODE header (of the LINK; a zero slot precedes it unless
  the procedure saves registers). JT[n] = jump-table index. Bodies are in original order. }
{$S Seg05}
{$D+}

{ forward declarations: they fix the jump-table order of this segment (do not reorder) }
procedure Scroll(dx: integer; dy: integer); forward;   { JT[65] }

{ Row shifters for the 336-pixel (42-byte) wide playfield in the 64-byte-per-row offscreen
  buffer.  ShiftRowsN copies N bytes of each of 'rows' rows from src to dst (moving forwards,
  so it may overlap when dst < src); each procedure saves D0-D1/A0-A1 and pops its own
  three arguments. }
procedure ShiftRows42(src, dst, rows: longint);
  { asm: shiftrows.s ShiftRows42 begin }
  inline
    $48E7, $C0C0, $202F, $0010,        { movem.l d0-d1/a0-a1,-(sp); move.l 16(sp),d0 }
    $206F, $0014, $226F, $0018,        { movea.l 20(sp),a0; movea.l 24(sp),a1 }
    $20D9, $20D9, $20D9, $20D9, $20D9, $20D9, $20D9, $20D9, $20D9, $20D9, { 10x move.l (a1)+,(a0)+ }
    $30D9,                             { move.w (a1)+,(a0)+ }
    $D1FC, $0000, $0016, $D3FC, $0000, $0016, { adda.l #ROWBYTES-42,a0; adda.l #ROWBYTES-42,a1 }
    $5380, $66DA, $4CDF, $0303,        { subq.l #1,d0; bne.s .row; movem.l (sp)+,d0-d1/a0-a1 }
    $DFFC, $0000, $000C;               { adda.l #12,sp }
  { asm: shiftrows.s ShiftRows42 end }

{ Horizontal scroll by one cell (odd byte offset): 41 bytes per row, moved byte by byte. }
procedure ShiftRows41(src, dst, rows: longint);
  { asm: shiftrows.s ShiftRows41 begin }
  inline
    $48E7, $C0C0, $202F, $0010,        { movem.l d0-d1/a0-a1,-(sp); move.l 16(sp),d0 }
    $206F, $0014, $226F, $0018,        { movea.l 20(sp),a0; movea.l 24(sp),a1 }
    $10D9, $10D9, $10D9, $10D9, $10D9, $10D9, $10D9, $10D9, $10D9, $10D9, { 10x move.b (a1)+,(a0)+ }
    $10D9, $10D9, $10D9, $10D9, $10D9, $10D9, $10D9, $10D9, $10D9, $10D9, { 10x move.b (a1)+,(a0)+ }
    $10D9, $10D9, $10D9, $10D9, $10D9, $10D9, $10D9, $10D9, $10D9, $10D9, { 10x move.b (a1)+,(a0)+ }
    $10D9, $10D9, $10D9, $10D9, $10D9, $10D9, $10D9, $10D9, $10D9, $10D9, { 10x move.b (a1)+,(a0)+ }
    $10D9,                             { move.b (a1)+,(a0)+ }
    $D1FC, $0000, $0017, $D3FC, $0000, $0017, { adda.l #ROWBYTES-41,a0; adda.l #ROWBYTES-41,a1 }
    $5380, $669E, $4CDF, $0303,        { subq.l #1,d0; bne.s .row; movem.l (sp)+,d0-d1/a0-a1 }
    $DFFC, $0000, $000C;               { adda.l #12,sp }
  { asm: shiftrows.s ShiftRows41 end }

{ Horizontal scroll by two cells: 40 bytes per row, moved as words. }
procedure ShiftRows40(src, dst, rows: longint);
  { asm: shiftrows.s ShiftRows40 begin }
  inline
    $48E7, $C0C0, $202F, $0010,        { movem.l d0-d1/a0-a1,-(sp); move.l 16(sp),d0 }
    $206F, $0014, $226F, $0018,        { movea.l 20(sp),a0; movea.l 24(sp),a1 }
    $30D9, $30D9, $30D9, $30D9, $30D9, $30D9, $30D9, $30D9, $30D9, $30D9, { 10x move.w (a1)+,(a0)+ }
    $30D9, $30D9, $30D9, $30D9, $30D9, $30D9, $30D9, $30D9, $30D9, $30D9, { 10x move.w (a1)+,(a0)+ }
    $D1FC, $0000, $0018, $D3FC, $0000, $0018, { adda.l #ROWBYTES-40,a0; adda.l #ROWBYTES-40,a1 }
    $5380, $66C8, $4CDF, $0303,        { subq.l #1,d0; bne.s .row; movem.l (sp)+,d0-d1/a0-a1 }
    $DFFC, $0000, $000C;               { adda.l #12,sp }
  { asm: shiftrows.s ShiftRows40 end }

{ $0004 JT[66] 20 bytes, frame 0, MacsBug LOADSCRO }
{ Called by the segment preloader in CODE 12 to bring this segment into memory. }
procedure LOADSCRO;
begin
end;

{ $0018 JT[65] 2100 bytes, frame 40, MacsBug SCROLL, Ghidra SCROLL }
{ Scroll the 336x336 playfield by (dx, dy) cells of 8 pixels (each -2..2), then redraw the
  newly exposed column(s) and row(s) of 24x24 tiles with DRAWBLOC.  A tile is 3 cells wide,
  so a new tile column appears only at some values of gScroll.h mod 3. }
procedure Scroll;
var
  srcOff, dstOff: longint;   { byte offsets into the buffers }
  rows: longint;             { rows left after the shift }
  mapCol, mapRow: integer;   { map cell (0..31) of the column/row being redrawn }
  tileX, tileY: integer;     { its tile coordinate for DRAWBLOC }
  col, row: integer;
  srcRect, dstRect: Rect;
begin
  if gDirectScreen <> 0 then begin
    { fast path: the window is the screen, so copy the shifted bits straight from the
      screen into the offscreen buffer with the inline movers }
    srcOff := 0;
    dstOff := 0;
    if dx < 0 then dstOff := dstOff - dx
    else srcOff := dstOff + dx;
    if dy < 0 then dstOff := dstOff - dy * 512
    else srcOff := srcOff + dy * 512;
    rows := 336 - abs(dy) * 8;
    case abs(dx) of
      0: ShiftRows42(gScreenBase + srcOff, gOffscreen + dstOff, rows);
      1: ShiftRows41(gScreenBase + srcOff, gOffscreen + dstOff, rows);
      2: ShiftRows40(gScreenBase + srcOff, gOffscreen + dstOff, rows);
    end;
  end
  else begin
    { slow path: CopyBits from the window into the offscreen bitmap }
    SetRect(srcRect, 0, 0, 336, 336);
    SetRect(dstRect, 0, 0, 336, 336);
    if dx > 0 then begin
      srcRect.left := srcRect.left + dx * 8;
      dstRect.right := dstRect.right - dx * 8;
    end
    else begin
      srcRect.right := srcRect.right + dx * 8;
      dstRect.left := dstRect.left - dx * 8;
    end;
    if dy > 0 then begin
      srcRect.top := srcRect.top + dy * 8;
      dstRect.bottom := dstRect.bottom - dy * 8;
    end
    else begin
      srcRect.bottom := srcRect.bottom + dy * 8;
      dstRect.top := dstRect.top - dy * 8;
    end;
    CopyBits(gWindow^.portBits, gOffBits, srcRect, dstRect, srcCopy, nil);
  end;

  { new tile column(s) on the left }
  if dx < 0 then begin
    mapCol := gPixelToCell[gScroll.h];
    tileX := g_CellToPixel[mapCol];
    mapRow := gPixelToCell[gScroll.v];
    for row := mapRow to mapRow + 14 do
      DRAWBLOC(tileX,
          g_CellToPixel[row and 31], g_TilePtrByCell[gMap[mapCol, row and 31]]);
    if gScroll.h mod 3 = 2 then begin
      mapCol := (mapCol + 1) and 31;
      tileX := g_CellToPixel[mapCol];
      mapRow := gPixelToCell[gScroll.v];
      for row := mapRow to mapRow + 14 do
        DRAWBLOC(tileX,
          g_CellToPixel[row and 31], g_TilePtrByCell[gMap[mapCol, row and 31]]);
    end;
  end;
  { new tile column(s) on the right }
  if dx > 0 then begin
    if gScroll.h mod 3 < 2 then begin
      mapCol := gPixelToCell[gColTable[gScroll.h + 39]];
      tileX := g_CellToPixel[mapCol];
      mapRow := gPixelToCell[gScroll.v];
      for row := mapRow to mapRow + 14 do
        DRAWBLOC(tileX,
          g_CellToPixel[row and 31], g_TilePtrByCell[gMap[mapCol, row and 31]]);
    end;
    if gScroll.h mod 3 > 0 then begin
      mapCol := gPixelToCell[gColTable[gScroll.h + 42]];
      tileX := g_CellToPixel[mapCol];
      mapRow := gPixelToCell[gScroll.v];
      for row := mapRow to mapRow + 14 do
        DRAWBLOC(tileX,
          g_CellToPixel[row and 31], g_TilePtrByCell[gMap[mapCol, row and 31]]);
    end;
  end;
  { new tile row(s) at the top }
  if dy < 0 then begin
    mapCol := gPixelToCell[gScroll.h];
    mapRow := gPixelToCell[gScroll.v];
    tileY := g_CellToPixel[mapRow];
    for col := mapCol to mapCol + 14 do
      DRAWBLOC(g_CellToPixel[col and 31], tileY,
           g_TilePtrByCell[gMap[col and 31, mapRow]]);
    if gScroll.v mod 3 = 2 then begin
      mapRow := (mapRow + 1) and 31;
      tileY := g_CellToPixel[mapRow];
      for col := mapCol to mapCol + 14 do
        DRAWBLOC(g_CellToPixel[col and 31], tileY,
           g_TilePtrByCell[gMap[col and 31, mapRow]]);
    end;
  end;
  { new tile row(s) at the bottom }
  if dy > 0 then begin
    if gScroll.v mod 3 < 2 then begin
      mapCol := gPixelToCell[gScroll.h];
      mapRow := gPixelToCell[gColTable[gScroll.v + 39]];
      tileY := g_CellToPixel[mapRow];
      for col := mapCol to mapCol + 14 do
        DRAWBLOC(g_CellToPixel[col and 31], tileY,
           g_TilePtrByCell[gMap[col and 31, mapRow]]);
    end;
    if gScroll.v mod 3 > 0 then begin
      mapCol := gPixelToCell[gScroll.h];
      mapRow := gPixelToCell[gColTable[gScroll.v + 42]];
      tileY := g_CellToPixel[mapRow];
      for col := mapCol to mapCol + 14 do
        DRAWBLOC(g_CellToPixel[col and 31], tileY,
           g_TilePtrByCell[gMap[col and 31, mapRow]]);
    end;
  end;
end;
