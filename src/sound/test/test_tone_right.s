/* test_tone_right: CCE's 28B2-2921
 * A test tone on the other side. */
    .global test_tone_right
test_tone_right:
    move.b #0xef, d2
.L_28B6:
    lea test_tone_slot.l, a0
    movea.l a5, a1
    move.l (a0)+, (a1)+
    move.l (a0)+, (a1)+
    move.l (a0)+, (a1)+
    move.l (a0)+, (a1)+
    move.l (a0)+, (a1)+
    move.l (a0)+, (a1)+
    move.b d2, 0x16(a5)
    move.b #0x18, (a5)
    move.w #0x2000, d7
.L_28D6:
    move.w #0x10, d6
.L_28DA:
    lsl.l #0x8, d0
    dbra d6, .L_28DA
    dbra d7, .L_28D6
    move.b #0x10, (a5)
    rts
    .global test_tone_slot
test_tone_slot:
    .2byte 0x1020, 0x2902, 0x0000, 0x000F, 0x001F, 0x001F, 0x0000, 0x0000
    .2byte 0x7000, 0x0000, 0x0000, 0xE000, 0xC000, 0xC000, 0xC000, 0xC000
    .2byte 0xC000, 0xC000, 0xC000, 0xC000, 0x4000, 0x4000, 0x4000, 0x4000
    .2byte 0x4000, 0x4000, 0x4000, 0x4000
