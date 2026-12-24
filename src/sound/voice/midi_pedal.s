/* midi_pedal: CCE's 3746-37EF
 * MIDI controller 64: the pedal. Up, it ends the notes it held. */
    .global midi_pedal
midi_pedal:
    move.w d1, d7
    lsl.w #0x5, d7
    move.w 0x1800(a6), d6
    add.w d6, d7
    andi.b #0x40, d3
    bne.s .L_37B0
    bclr #0x6, 0x3(a6,d7.w)
    movem.l a0-a1/a4-a5, -(a7)
    lea 0x1000(a6), a4
    movea.l #0x100000, a5
    moveq #31, d7
    moveq #0, d4
.L_376E:
    cmp.w 0x6(a4), d6
    bne.s .L_379A
    cmp.b 0x2(a4), d1
    bne.s .L_379A
    btst #0x3, 0x3b(a4)
    bne.s .L_379A
    btst #0x6, 0x0(a4)
    beq.s .L_378E
    bsr.w release_pitch_envelope
.L_378E:
    move.b (a5), d5
    andi.b #0x7, d5
    ori.b #0x10, d5
    move.b d5, (a5)
.L_379A:
    adda.w #0x40, a4
    addi.w #0x40, d4
    adda.w #0x20, a5
    dbra d7, .L_376E
    movem.l (a7)+, a0-a1/a4-a5
    rts
.L_37B0:
    bset #0x6, 0x3(a6,d7.w)
    rts
.L_37B8:
    bset #0x1, 0x422.w
    rts
.L_37C0:
    bset #0x2, 0x422.w
    rts
.L_37C8:
    bset #0x3, 0x422.w
    rts
.L_37D0:
    bset #0x4, 0x422.w
    rts
.L_37D8:
    bset #0x5, 0x422.w
    rts
.L_37E0:
    bset #0x3, 0x421.w
    rts
.L_37E8:
    bset #0x6, 0x421.w
    rts
