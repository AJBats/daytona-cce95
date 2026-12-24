/* midi_throttle_2: CCE's 1BAA-1BBF
 * MIDI controller 21: player 2's throttle. */
    .global midi_throttle_2
midi_throttle_2:
    movea.w #0x6f20, a1
.L_1BAE:
    move.l 0x18(a1), d0
    beq.s .L_1BBE
    andi.w #0x78, d3
    lsr.w #0x3, d3
    move.w d3, 0x6(a1)
.L_1BBE:
    rts
