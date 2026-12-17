; sprblit.s -- Gauntlet (Color) CODE 4: the 4-bit sprite blitters of DRAWSPRI.
;
; Each routine is the body of an INLINE procedure in src_color/seg04.inc,
;   procedure SprBlitWxH(offset, image, base: longint); inline ...;
; Turbo Pascal pushes the three arguments (left to right) and emits these words in place at
; every call, so each body saves its registers and finally pops its own arguments.
;
; A sprite is 32 pixels wide, 4 bits deep: 16 bytes per line.  The offscreen pixmap has 256
; bytes per row.  SprBlitWxH copies W bytes of each of H lines of the image to
; base + offset, one byte (two pixels) at a time, and skips every byte that is $77: colour 7
; is transparent.  For W < 16 it skips the rest of each image line (clipping).
;
; The compare is `cmp.b #$7777,d0`: the original has $77 in both bytes of the immediate
; word (B03C 7777), where an assembler normally writes 0077.  The 68000 ignores the high
; byte, and vasm writes the word as given only with -no-typechk, so this file asks for it:
; vasm-options: -no-typechk
;
; Turned into INLINE word lists by tools/asm2inc.py (vasmm68k_mot -Fbin -m68000 -no-opt);
; each routine runs from its label to the next routine label.

ROWBYTES        equ     256             ; offscreen bytes per row
SPRBYTES        equ     16              ; image bytes per line
CLEAR           equ     $7777           ; two transparent pixels (colour 7), see above

; SPRBLIT W,H
SPRBLIT         macro
        movem.l d0-d1/a0-a1,-(sp)
        movea.l 16(sp),a0               ; base
        movea.l 20(sp),a1               ; image
        adda.l  24(sp),a0               ; + offset
        move.w  #\2,d1                  ; lines
.line
        rept    \1
        move.b  (a1)+,d0
        cmp.b   #CLEAR,d0
        beq.s   *+4                     ; transparent: skip the store
        move.b  d0,(a0)
        addq.l  #1,a0
        endr
        if      \1<SPRBYTES
        if      SPRBYTES-\1<=8
        addq.l  #SPRBYTES-\1,a1         ; next image line
        else
        adda.l  #SPRBYTES-\1,a1         ; next image line
        endif
        endif
        adda.l  #ROWBYTES-\1,a0         ; next offscreen row
        subq.w  #1,d1
        bne.w   .line
        movem.l (sp)+,d0-d1/a0-a1
        adda.l  #12,sp                  ; pop offset, image, base
        endm

SprBlit16x32:
        SPRBLIT 16,32
SprBlit16x8:
        SPRBLIT 16,8
SprBlit16x16:
        SPRBLIT 16,16
SprBlit16x24:
        SPRBLIT 16,24
SprBlit4x32:
        SPRBLIT 4,32
SprBlit4x8:
        SPRBLIT 4,8
SprBlit4x16:
        SPRBLIT 4,16
SprBlit4x24:
        SPRBLIT 4,24
SprBlit8x32:
        SPRBLIT 8,32
SprBlit8x8:
        SPRBLIT 8,8
SprBlit8x16:
        SPRBLIT 8,16
SprBlit8x24:
        SPRBLIT 8,24
SprBlit12x32:
        SPRBLIT 12,32
SprBlit12x8:
        SPRBLIT 12,8
SprBlit12x16:
        SPRBLIT 12,16
SprBlit12x24:
        SPRBLIT 12,24
