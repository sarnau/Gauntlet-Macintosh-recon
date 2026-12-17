; glyphs.s -- Gauntlet (B&W) CODE 6: the 16x16 glyph movers of the status panel.
;
; Each routine is the body of an INLINE procedure in src/seg06.inc.  Turbo Pascal pushes the
; arguments (left to right) and emits these words in place at every call, so each body saves
; its registers and finally pops its own arguments.
;
; A glyph cell is 16x16 pixels, 2 bytes per line; the offscreen buffer has 64 bytes per row.
;
; Turned into INLINE word lists by tools/asm2inc.py (vasmm68k_mot -Fbin -m68000 -no-opt);
; each routine runs from its label to the next routine label.

ROWBYTES        equ     64              ; offscreen bytes per row
LINES           equ     16

; procedure CopyDigit(dst, src: longint): copy a 32-byte digit glyph from src to dst
CopyDigit:
        movem.l a0-a1,-(sp)
        movea.l 8(sp),a1                ; src
        movea.l 12(sp),a0               ; dst
        rept    LINES
        move.b  (a1)+,(a0)+
        move.b  (a1)+,(a0)+
        adda.l  #ROWBYTES-2,a0
        endr
        movem.l (sp)+,a0-a1
        adda.l  #8,sp                   ; pop dst, src

; procedure OrGlyph(dst: longint; pattern: integer): OR the pattern word (high byte into
; the left byte, low byte into the right byte) into every line of the cell at dst
OrGlyph:
        movem.l d0-d1/a0,-(sp)
        movea.l 14(sp),a0               ; dst
        move.w  12(sp),d0               ; pattern
        move.w  d0,d1
        ror.w   #4,d1
        ror.w   #4,d1                   ; d1 = pattern with its bytes swapped
        rept    LINES
        or.b    d1,(a0)+
        or.b    d0,(a0)+
        adda.l  #ROWBYTES-2,a0
        endr
        movem.l (sp)+,d0-d1/a0
        adda.l  #6,sp                   ; pop dst, pattern

; procedure AndGlyph(dst, src: longint): AND a 32-byte glyph from src into dst
AndGlyph:
        movem.l d0/a0-a1,-(sp)
        movea.l 12(sp),a1               ; src
        movea.l 16(sp),a0               ; dst
        rept    LINES
        move.b  (a1)+,d0
        and.b   d0,(a0)+
        move.b  (a1)+,d0
        and.b   d0,(a0)+
        adda.l  #ROWBYTES-2,a0
        endr
        movem.l (sp)+,d0/a0-a1
        adda.l  #8,sp                   ; pop dst, src
