/* midi_level: CCE's 3618-36AF
 * MIDI controller 7: a channel's level. Writes it for the slots it plays. */
    .global midi_level
midi_level:
    andi.w #0x7f, d3
    move.w 0x1800(a6), d2
    move.w d1, d0
    lsl.w #0x5, d0
    add.w d2, d0
    move.w d3, 0x12(a6,d0.w)
.L_362A:
    move.w 0x14(a6,d0.w), d3
    move.w 0x12(a6,d0.w), d4
    mulu d4, d3
    lsr.w #0x7, d3
    move.w d3, 0x10(a6,d0.w)
    moveq #31, d7
    moveq #0, d4
    lea 0x1000(a6), a0
.L_3642:
    cmp.w 0x6(a0,d4.w), d2
    bne.s .L_36A6
    cmp.b 0x2(a0,d4.w), d1
    bne.s .L_36A6
    btst #0x7, 0x34(a0,d4.w)
    bne.s .L_36A6
    btst #0x7, (a0,d4.w)
    bne.s .L_36A6
    btst #0x0, 0x5(a0,d4.w)
    beq.s .L_36A6
    movem.l d2/a1, -(a7)
    move.w 0x36(a0,d4.w), d2
    move.w 0x10(a6,d0.w), d3
    mulu d2, d3
    lsr.w #0x6, d3
    move.w d3, 0x1a(a6,d0.w)
    movea.l 0x1c(a6,d0.w), a1
    move.w 0x48(a1), d2
    eori.b #0x80, d2
    ext.w d2
    add.w d2, d3
    bmi.s .L_3694
    cmpi.w #0x100, d3
    bcc.s .L_3694
    bra.s .L_3698
.L_3694:
    tst.w d3
    spl d3
.L_3698:
    not.b d3
    movem.l (a7)+, d2/a1
    lsr.w #0x1, d4
    move.b d3, 0xd(a5,d4.w)
    add.w d4, d4
.L_36A6:
    addi.w #0x40, d4
    dbra d7, .L_3642
    rts
