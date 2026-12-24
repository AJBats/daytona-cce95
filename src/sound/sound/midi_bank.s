/* midi_bank: CCE's 1ED8-1F53
 * MIDI controller 32: gives a channel a tone bank. */
    .global midi_bank
midi_bank:
    move.w d3, d0
    bsr.w find_tone_bank
    bcs.w .L_1F4A
    move.w d1, d0
    lsl.w #0x5, d0
    add.w 0x1800(a6), d0
    move.l d2, 0x4(a6,d0.w)
    movem.l d6-d7/a0-a1, -(a7)
    movea.l d2, a0
    moveq #0, d2
.L_1EF6:
    moveq #8, d3
    add.w d2, d3
    cmp.w 0x0(a0), d3
    bcc.w .L_1F42
    moveq #0, d6
    move.w (a0,d3.w), d6
    movea.l a0, a1
    adda.l d6, a1
    moveq #0, d7
    move.b 0x2(a1), d7
    lea 0x4(a1), a1
    moveq #0, d6
    move.l d7, -(a7)
    moveq #0, d0
.L_1F1C:
    or.w 0x10(a1,d6.w), d0
    addi.w #0x20, d6
    dbra d7, .L_1F1C
    move.l (a7)+, d7
    tst.w d0
    beq.s .L_1F3E
    moveq #0, d6
.L_1F30:
    ori.b #0x80, 0x19(a1,d6.w)
    addi.w #0x20, d6
    dbra d7, .L_1F30
.L_1F3E:
    addq.w #0x2, d2
    bra.s .L_1EF6
.L_1F42:
    movem.l (a7)+, d6-d7/a0-a1
    or.w d0, d0
    rts
.L_1F4A:
    move.b #0x85, d0
    bsr.w report_note_error
    rts
