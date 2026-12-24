/* midi_rpm_2: CCE's 1A8A-1BA3
 * MIDI controller 20: player 2's engine rpm. */
    .global midi_rpm_2
midi_rpm_2:
    movea.w #0x6f20, a1
.L_1A8E:
    move.l 0x18(a1), d0
    beq.s .L_1AA2
    /* == Ultimate: smooth engine. CCE had a table of 128 words here, 69 for each step, with 68 the same as 69. == */
    andi.w #0x7f, d3
    cmpi.w #68, d3
    bne.s .L_1AA0
    addq.w #0x1, d3
.L_1AA0:
    mulu #69, d3
    move.w d3, 0x2(a1)
.L_1AA2:
    rts
