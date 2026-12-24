/* midi_pan: CCE's 36B0-3745
 * MIDI controller 10: a channel's pan. */
    .global midi_pan
midi_pan:
    andi.b #0x7f, d3
    lsr.b #0x2, d3
    subi.b #0x10, d3
    bcc.s .L_36C2
    not.b d3
    addi.b #0x10, d3
.L_36C2:
    move.w 0x180a(a6), d0
    bset #0x7, 0x1(a6,d0.w)
    move.b 0x1(a6,d0.w), d4
    btst #0x6, d4
    beq.s .L_36E6
    btst #0x7, 0x1831(a6)
    bne.s .L_36E2
    bra.w .L_3744
.L_36E2:
    clr.w d3
    bra.s .L_36FE
.L_36E6:
    btst #0x7, 0x1831(a6)
    bne.s .L_36E2
    ori.b #0x80, d3
    move.b d3, 0x1(a6,d0.w)
    andi.b #0x1f, d3
    move.w 0x1800(a6), d0
.L_36FE:
    moveq #31, d7
    moveq #0, d4
    lea 0x1000(a6), a0
.L_3706:
    cmp.b 0x2(a0,d4.w), d1
    bne.w .L_373C
    cmp.w 0x6(a0,d4.w), d0
    bne.w .L_373C
    btst #0x7, 0x34(a0,d4.w)
    bne.w .L_373C
    btst #0x7, (a0,d4.w)
    bne.w .L_373C
    lsr.w #0x1, d4
    move.b 0x16(a5,d4.w), d5
    andi.b #0xe0, d5
    or.b d3, d5
    move.b d5, 0x16(a5,d4.w)
    add.w d4, d4
.L_373C:
    addi.w #0x40, d4
    dbra d7, .L_3706
.L_3744:
    rts
