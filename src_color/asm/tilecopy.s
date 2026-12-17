; tilecopy.s -- Gauntlet (Color) CODE 3: the tile copy primitives of DRAWBLOC.
;
; Each routine is the body of an INLINE procedure in src_color/seg03.inc,
;   procedure CopyTileWxH(off, src: longint; base: Ptr); inline ...;
; Turbo Pascal pushes the three arguments (left to right) and emits these words in place at
; every call (no JSR, no return address), so each body saves its registers and finally pops
; its own arguments.
;
; A colour tile is 24x24 pixels, 4 bits deep: 12 bytes per row, 288 bytes.  The offscreen
; pixmap has 256 bytes per row.  CopyTileWxH copies W longs (W cells of 8 pixels) of each of
; H rows from the tile at src to base + off; for W < 3 it skips the rest of each tile row.
;
; Turned into INLINE word lists by tools/asm2inc.py (vasmm68k_mot -Fbin -m68000 -no-opt);
; each routine runs from its label to the next routine label.

ROWBYTES        equ     256             ; offscreen bytes per row
TILEBYTES       equ     12              ; tile bytes per row

; COPYTILE B,H  (B bytes = B/4 longs per row)
COPYTILE        macro
        movem.l d0/a0-a1,-(sp)
        movea.l 12(sp),a0               ; base
        movea.l 16(sp),a1               ; src
        adda.l  20(sp),a0               ; + off
        rept    \2
        rept    \1/4
        move.l  (a1)+,(a0)+
        endr
        if      \1<TILEBYTES
        addq.l  #TILEBYTES-\1,a1        ; next tile row
        endif
        adda.l  #ROWBYTES-\1,a0         ; next offscreen row
        endr
        movem.l (sp)+,d0/a0-a1
        adda.l  #12,sp                  ; pop off, src, base
        endm

CopyTile3x24:
        COPYTILE 12,24
CopyTile3x8:
        COPYTILE 12,8
CopyTile3x16:
        COPYTILE 12,16
CopyTile1x24:
        COPYTILE 4,24
CopyTile1x8:
        COPYTILE 4,8
CopyTile1x16:
        COPYTILE 4,16
CopyTile2x24:
        COPYTILE 8,24
CopyTile2x8:
        COPYTILE 8,8
CopyTile2x16:
        COPYTILE 8,16
