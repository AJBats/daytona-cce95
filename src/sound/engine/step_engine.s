/* step_engine: CCE's 1924-1973
 * One engine: its rpm and throttle, and for each layer of the sound the level and pitch if one of them
 * changed. a1 is what the race writes (0x6F00), a3 what was used last. */
    .global step_engine
step_engine:
    move.l 0x18(a3), d0
    beq.s .L_1972
    movea.l 0x18(a1), a2
    move.w 0x2(a1), d0
    bne.s .L_193A
    bsr.w reset_engine
    bra.s .L_1972
.L_193A:
    moveq #0, d6
    bsr.w engine_rpm
    bsr.w engine_throttle
    tst.w d6
    beq.s .L_1972
    move.w 0x6ffe.w, d7
    moveq #14, d6
.L_194E:
    movea.l (a2), a4
    move.l 0x2(a4), d0
    andi.l #0xfffff, d0
    beq.s .L_196A
    bsr.w engine_layer
    addi.w #0x20, d4
    addq.w #0x1, a0
    subq.w #0x1, d7
    bmi.s .L_1972
.L_196A:
    lea 0x80(a2), a2
    dbra d6, .L_194E
.L_1972:
    rts
