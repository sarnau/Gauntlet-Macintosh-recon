; mousetask.s -- Gauntlet (Color) CODE 2: the VBL task that centres the mouse.
;
; MakeMouseTask (src_color/seg02.inc) allocates a 32-byte block, fills it at run time with
; these bytes (one StuffHex call) and makes it a VBL task with vblCount 1.  It moves the mouse
; to (v, h) = (256, 320).  The task does not set vblCount again, so the Vertical Retrace
; Manager runs it once after each VInstall: RestartMouseVBL (CODE 11) reinstalls it whenever play
; starts or resumes, and the mouse starts from the centre each time.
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
