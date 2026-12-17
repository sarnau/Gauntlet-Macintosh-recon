; tilecopy.s -- Gauntlet (B&W) CODE 3: the tile copy primitives of DRAWBLOC.
;
; Each routine is the body of an INLINE procedure in src/seg03.inc,
;   procedure CopyTileWxH(dst, src: longint); inline ...;
; Turbo Pascal pushes dst and src (left to right) and then emits these words in place, at
; every call (no JSR, no return address), so each body saves its registers and finally pops
; its own two arguments.
;
; A tile is 24x24 pixels, 1 bit deep: 3 bytes per row, 72 bytes.  The offscreen buffer has
; 64 bytes per row.  CopyTileWxH copies W bytes (W cells of 8 pixels) of each of H rows from
; the tile at src to dst; for W < 3 it skips the rest of each tile row.
;
; Turned into INLINE word lists by tools/asm2inc.py (vasmm68k_mot -Fbin -m68000 -no-opt);
; each routine runs from its label to the next routine label.

ROWBYTES        equ     64              ; offscreen bytes per row
TILEBYTES       equ     3               ; tile bytes per row

; COPYTILE W,H
COPYTILE        macro
        movem.l a0-a1,-(sp)
        movea.l 8(sp),a1                ; src
        movea.l 12(sp),a0               ; dst
        rept    \2
        rept    \1
        move.b  (a1)+,(a0)+
        endr
        adda.w  #ROWBYTES-\1,a0         ; next offscreen row
        if      \1<TILEBYTES
        addq.l  #TILEBYTES-\1,a1        ; next tile row
        endif
        endr
        movem.l (sp)+,a0-a1
        adda.l  #8,sp                   ; pop dst, src
        endm

CopyTile3x24:
        COPYTILE 3,24
CopyTile3x8:
        COPYTILE 3,8
CopyTile3x16:
        COPYTILE 3,16
CopyTile1x24:
        COPYTILE 1,24
CopyTile1x8:
        COPYTILE 1,8
CopyTile1x16:
        COPYTILE 1,16
CopyTile2x24:
        COPYTILE 2,24
CopyTile2x8:
        COPYTILE 2,8
CopyTile2x16:
        COPYTILE 2,16
