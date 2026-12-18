; soundtask.s -- Gauntlet (Color) CODE 2: the sound mixing VBL task.
;
; BuildSoundTask (src_color/seg02.inc) allocates a 256-byte block and fills it at run time with
; these bytes, in two StuffHex calls: the first at the block's start, the second at
; BuildSoundTask_part2 (offset 62).  It then patches the operand of the first instruction with
; the address of `table`, the list of seven addresses that InstallSoundTask builds (0: the VBL
; task record, 4: a parameter block, 8: the output location, 12/16/20: three value tables,
; 24: the request cell).  Each run the task sets its vblCount back to 2, so it runs every
; 2 ticks.  When the write has reached the last 370 bytes of its buffer (ioActCount >=
; ioReqCount - 370: the silence LoadSoundSlot appends), it always chains the requested slot,
; or slot 0 (silence) if none, and that sets gCurPrio to the slot's priority.  Otherwise, if a
; slot is requested, it switches to it at once: the test before it compares ioReqCount - 370
; with the slot's priority, a byte count with a number up to 150, so it always passes.
; Chaining stores the slot's priority, length and buffer, clears ioActCount and the request.
;
; Surprise: `beq.s BuildSoundTask_clear+2` (6746), taken when nothing is requested and the
; buffer is not near its end, does not land on an instruction but on the second word of
; `movea.l 24(a0),a1`.  From there the 68000 reads 0018 22BC = ori.b #$BC,(a0)+, then
; 0000 0000 = ori.b #0,d0, then rts: it ORs $BC into the top byte of the table's first entry
; (the address of gSoundVBL).  With 24-bit addressing the top byte is ignored, so the task
; keeps working.  The bytes are the original's; the label expression reproduces them.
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
