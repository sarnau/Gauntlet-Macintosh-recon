; screenbase.s -- Gauntlet (B&W) CODE 2: low-memory access.
;
; The body of the INLINE function in src/seg02.inc
;   function GetScreenBase: longint; inline ...;
; The caller has reserved the 4-byte result on the stack; the body stores the low-memory
; global ScreenBase ($0824, the address of the main screen bitmap) there.
;
; Turned into an INLINE word list by tools/asm2inc.py (vasmm68k_mot -Fbin -m68000 -no-opt).

ScreenBase      equ     $0824

GetScreenBase:
        move.l  (ScreenBase).w,(sp)
