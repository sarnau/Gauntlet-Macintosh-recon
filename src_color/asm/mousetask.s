; mousetask.s -- Gauntlet (Color) CODE 2: the VBL task that pins the mouse.
;
; MakeMouseTask (src_color/seg02.inc) allocates a 32-byte block, fills it at run time with
; these bytes (one StuffHex call) and installs it as a VBL task: every tick it puts the mouse
; back at (v, h) = (256, 320), so the pointer never wanders while the game runs.
;
; Turned into a StuffHex string by tools/asm2inc.py (vasmm68k_mot -Fbin -m68000 -no-opt).

MTemp           equ     $0828           ; low-memory mouse globals (Point: v, h)
RawMouse        equ     $082C
Mouse           equ     $0830

MOUSEPOS        equ     (256<<16)|320

MakeMouseTask:
        movea.l #MOUSEPOS,a0
        move.l  a0,(MTemp).w
        move.l  a0,(RawMouse).w
        move.l  a0,(Mouse).w
        rts
