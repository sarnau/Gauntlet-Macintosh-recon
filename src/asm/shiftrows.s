; shiftrows.s -- Gauntlet (B&W) CODE 5: the row shifters of SCROLL.
;
; Each routine is the body of an INLINE procedure in src/seg05.inc,
;   procedure ShiftRowsN(src, dst, rows: longint); inline ...;
; Turbo Pascal pushes the three arguments (left to right) and emits these words in place at
; every call, so each body saves its registers and finally pops its own arguments.
;
; The playfield is 336 pixels (42 bytes) wide in the 64-byte-per-row offscreen buffer.
; ShiftRowsN copies N bytes of each of 'rows' rows from src to dst, moving forwards (so the
; areas may overlap when dst < src).  The widths are 42 (longs and a word), 41 (bytes, for
; an odd start) and 40 (words).
;
; Turned into INLINE word lists by tools/asm2inc.py (vasmm68k_mot -Fbin -m68000 -no-opt);
; each routine runs from its label to the next routine label.

ROWBYTES        equ     64              ; offscreen bytes per row

ENTER           macro
        movem.l d0-d1/a0-a1,-(sp)
        move.l  16(sp),d0               ; rows
        movea.l 20(sp),a0               ; dst
        movea.l 24(sp),a1               ; src
        endm

; LEAVE N: step to the next row, loop, pop the arguments
LEAVE           macro
        adda.l  #ROWBYTES-\1,a0
        adda.l  #ROWBYTES-\1,a1
        subq.l  #1,d0
        bne.s   .row
        movem.l (sp)+,d0-d1/a0-a1
        adda.l  #12,sp                  ; pop src, dst, rows
        endm

ShiftRows42:
        ENTER
.row
        rept    10
        move.l  (a1)+,(a0)+
        endr
        move.w  (a1)+,(a0)+
        LEAVE   42

ShiftRows41:
        ENTER
.row
        rept    41
        move.b  (a1)+,(a0)+
        endr
        LEAVE   41

ShiftRows40:
        ENTER
.row
        rept    20
        move.w  (a1)+,(a0)+
        endr
        LEAVE   40
