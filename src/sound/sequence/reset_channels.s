/* reset_channels: CCE's 4276-4355
 * After a new sound map: all channels to the start, the last sequence's with the map's first tone
 * bank. */
    .global reset_channels
reset_channels:
    movem.l d0-d7/a0-a1, -(a7)
    movea.l #0x9900, a0
    moveq #6, d7
    moveq #0, d5
    move.w d5, 0x1800(a6)
    move.w d5, 0x180a(a6)
.L_428C:
    moveq #0, d1
    move.w d1, 0x40(a0)
    move.w d1, 0x42(a0)
    move.w d1, 0x44(a0)
    move.w d1, 0x46(a0)
    move.w #0x80, 0x48(a0)
    move.w d1, 0x4a(a0)
    moveq #15, d6
    move.w d5, d4
.L_42AC:
    moveq #127, d1
    move.w d1, 0x10(a6,d4.w)
    move.w d1, 0x12(a6,d4.w)
    move.w d1, 0x14(a6,d4.w)
    move.w d1, 0x18(a6,d4.w)
    move.w d1, 0x1a(a6,d4.w)
    move.w a0, d1
    move.l d1, 0x1c(a6,d4.w)
    addi.w #0x20, d4
    dbra d6, .L_42AC
    adda.w #0x60, a0
    addi.w #0x200, d5
    dbra d7, .L_428C
    lea 0x500.w, a1
    moveq #31, d0
.L_42E2:
    move.b (a1), d1
    andi.b #0x70, d1
    beq.s .L_42F8
    addq.w #0x8, a1
    dbra d0, .L_42E2
    bset #0x2, 0x423.w
    bra.s .L_4350
.L_42F8:
    move.l (a1)+, d2
    andi.l #0xfffff, d2
    moveq #0, d1
    move.w d1, 0x40(a0)
    move.w d1, 0x42(a0)
    move.w d1, 0x44(a0)
    move.w d1, 0x46(a0)
    move.w #0x80, 0x48(a0)
    move.w d1, 0x4a(a0)
    moveq #15, d6
    move.w d5, d4
.L_4320:
    move.l d2, 0x4(a6,d4.w)
    sf (a6,d4.w)
    clr.w 0x8(a6,d4.w)
    moveq #127, d1
    move.w d1, 0x10(a6,d4.w)
    move.w d1, 0x12(a6,d4.w)
    move.w d1, 0x14(a6,d4.w)
    move.w d1, 0x18(a6,d4.w)
    move.w d1, 0x1a(a6,d4.w)
    move.w a0, d1
    move.l d1, 0x1c(a6,d4.w)
    addi.w #0x20, d4
    dbra d6, .L_4320
.L_4350:
    movem.l (a7)+, d0-d7/a0-a1
    rts
