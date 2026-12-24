/* engine_pitch_and_level: ours, where CCE had engine_level (1A2A-1A5B) and engine_pitch (1A5C-1A83)
 * Writes a layer's pitch and level: the value for the step in its tables, and as much of the way to the next as
 * the rpm is past the step. The throttle's table comes on top of the level. a2 is the layer, a3 as engine_rpm left
 * it, a5 the chip, d4 the slot. */
    .global engine_pitch_and_level
engine_pitch_and_level:
    /* == Ultimate: smooth engine == */
    moveq #0, d0
    move.b 0x2(a3), d0          /* the step */
    moveq #0, d2
    move.b 0x3(a3), d2          /* 256ths of the way to the next */
    move.w d0, d1
    add.w d1, d1
    move.w 0x3a(a2,d1.w), d3
    move.w 0x3c(a2,d1.w), d1
    sub.w d3, d1
    muls d2, d1
    asr.l #0x8, d1
    add.w d1, d3
    andi.w #0x3fff, d3
    subi.w #0x2000, d3
    move.w d3, d1
    andi.w #0x3ff, d1
    andi.w #0x3c00, d3
    add.w d3, d3
    or.w d1, d3
    move.w d3, 0x10(a5,d4.w)
    moveq #0, d1
    move.b 0x7(a2,d0.w), d1
    moveq #0, d3
    move.b 0x8(a2,d0.w), d3
    sub.w d1, d3
    muls d2, d3
    asr.l #0x8, d3
    add.w d3, d1
    move.w 0x6(a3), d2
    move.b 0x2a(a2,d2.w), d2
    ext.w d2
    not.w d2
    moveq #0, d0
    add.w d2, d1
    bmi.s .L_level_store
    not.b d0
    cmpi.w #0x100, d1
    bcc.s .L_level_store
    move.b d1, d0
.L_level_store:
    move.b d0, 0xd(a5,d4.w)
    rts
