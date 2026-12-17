; soundtask.s -- Gauntlet (Color) CODE 2: the sound mixing VBL task.
;
; BuildSoundTask (src_color/seg02.inc) allocates a 256-byte block and fills it at run time with
; these bytes, in two StuffHex calls: the first at the block's start, the second at
; BuildSoundTask_part2 (offset 62).  It then patches the operand of the first instruction with
; the address of `table`, the list of seven addresses that InstallSoundTask builds (0: the VBL
; task record, 4: a parameter block, 8: the output location, 12/16/20: three value tables,
; 24: the request cell).  Each tick the task sets its vblCount back to 2; when the value at
; 36 minus 370 is above the one at 40 and a request is pending, it stores the request's
; entries of the three tables into the parameter block and clears the request cell.
;
; Surprise: `beq.s BuildSoundTask_clear+2` (6746) does not land on an instruction but on the
; second word of `movea.l 24(a0),a1`.  The bytes are the original's; the label expression
; reproduces them.
;
; Turned into StuffHex strings by tools/asm2inc.py (vasmm68k_mot -Fbin -m68000 -no-opt).
; -no-opt matters here: vasm would otherwise shorten movea.l #0, add.l #-370, move.l #0.

BuildSoundTask:
        movea.l #0,a0                   ; table address, patched at run time
        movea.l (a0),a1                 ; the VBL task
        move.w  #2,10(a1)               ; vblCount := 2
        movea.l 4(a0),a3                ; the sound parameter block
        move.l  36(a3),d2
        add.l   #-370,d2
        cmp.l   40(a3),d2
        ble.s   BuildSoundTask_part2
        movea.l 24(a0),a1
        move.l  (a1),d0                 ; the queued sound
        beq.s   BuildSoundTask_clear+2                ; sic: lands inside the next-to-last instruction
        asl.l   #2,d0
        movea.l 8(a0),a2
        movea.l 16(a0),a1
        adda.l  d0,a1
        move.l  (a1),d1
        cmp.l   (a1),d2
        bge.s   BuildSoundTask_store
        bra.s   BuildSoundTask_clear

; the second StuffHex string starts here
BuildSoundTask_part2:
        movea.l 24(a0),a1
        move.l  (a1),d0
        asl.l   #2,d0
        movea.l 8(a0),a2
        cmp.l   (a1),d2
        movea.l 16(a0),a1
        adda.l  d0,a1
        move.l  (a1),d1
BuildSoundTask_store:
        move.l  d1,(a2)
        movea.l 20(a0),a1
        adda.l  d0,a1
        move.l  (a1),36(a3)
        movea.l 12(a0),a1
        adda.l  d0,a1
        move.l  (a1),32(a3)
        clr.l   40(a3)
BuildSoundTask_clear:
        movea.l 24(a0),a1
        move.l  #0,(a1)                 ; no sound queued
        rts
