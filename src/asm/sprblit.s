; sprblit.s -- Gauntlet (B&W) CODE 4: the masked sprite blitters of DRAWSPRI.
;
; Each routine is the body of an INLINE procedure in src/seg04.inc,
;   procedure SprBlitWxH(dest, image, mask: longint); inline ...;
; Turbo Pascal pushes the three arguments (left to right) and emits these words in place at
; every call, so each body saves its registers and finally pops its own arguments.
;
; A sprite is 32 pixels wide, 1 bit deep: 4 bytes per line of image and of mask.  The
; offscreen buffer has 64 bytes per row.  SprBlitWxH draws W bytes of each of H lines:
;   dest := (dest and mask) or image
; and for W < 4 skips the rest of each image and mask line (clipping at the right edge).
;
; Turned into INLINE word lists by tools/asm2inc.py (vasmm68k_mot -Fbin -m68000 -no-opt);
; each routine runs from its label to the next routine label.

ROWBYTES        equ     64              ; offscreen bytes per row
SPRBYTES        equ     4               ; image/mask bytes per line

; SPRBLIT W,H
SPRBLIT         macro
        movem.l d0/a0-a2,-(sp)
        movea.l 16(sp),a2               ; mask
        movea.l 20(sp),a1               ; image
        movea.l 24(sp),a0               ; dest
        rept    \2
        rept    \1
        move.b  (a0),d0
        and.b   (a2)+,d0
        or.b    (a1)+,d0
        move.b  d0,(a0)+
        endr
        if      \1<SPRBYTES
        addq.l  #SPRBYTES-\1,a1         ; next image line
        addq.l  #SPRBYTES-\1,a2         ; next mask line
        endif
        adda.w  #ROWBYTES-\1,a0         ; next offscreen row
        endr
        movem.l (sp)+,d0/a0-a2
        adda.l  #12,sp                  ; pop dest, image, mask
        endm

SprBlit4x32:
        SPRBLIT 4,32
SprBlit4x8:
        SPRBLIT 4,8
SprBlit4x16:
        SPRBLIT 4,16
SprBlit4x24:
        SPRBLIT 4,24
SprBlit3x32:
        SPRBLIT 3,32
SprBlit3x8:
        SPRBLIT 3,8
SprBlit3x16:
        SPRBLIT 3,16
SprBlit3x24:
        SPRBLIT 3,24
SprBlit2x32:
        SPRBLIT 2,32
SprBlit2x8:
        SPRBLIT 2,8
SprBlit2x16:
        SPRBLIT 2,16
SprBlit2x24:
        SPRBLIT 2,24
SprBlit1x32:
        SPRBLIT 1,32
SprBlit1x8:
        SPRBLIT 1,8
SprBlit1x16:
        SPRBLIT 1,16
SprBlit1x24:
        SPRBLIT 1,24
