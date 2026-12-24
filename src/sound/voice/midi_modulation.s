/* midi_modulation: CCE's 3566-35B3
 * MIDI controller 1: the modulation wheel, for the slots the channel plays. */
    .global midi_modulation
midi_modulation:
    move.w 0x1800(a6), d2
    add.b d3, d3
    andi.b #0xe0, d3
    moveq #31, d7
    clr.w d4
    lea 0x1000(a6), a0
.L_3578:
    cmp.b 0x2(a0,d4.w), d1
    bne.s .L_35AA
    move.b 0x34(a4,d4.w), d0
    bmi.w .L_35AA
    cmp.w 0x6(a0,d4.w), d2
    bne.s .L_35AA
    movea.l 0x8(a0,d4.w), a1
    move.b 0xe(a1), d0
    beq.s .L_35AA
    move.b 0x15(a1), d5
    move.b d3, d3
    bmi.s .L_35A2
    andi.b #0x18, d5
.L_35A2:
    lsr.w #0x1, d4
    move.b d5, 0x13(a5,d4.w)
    add.w d4, d4
.L_35AA:
    addi.w #0x40, d4
    dbra d7, .L_3578
    rts
