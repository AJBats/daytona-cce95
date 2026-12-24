/* midi_throttle_1: CCE's 1BA4-1BA9
 * MIDI controller 19: player 1's throttle. */
    .global midi_throttle_1
midi_throttle_1:
    movea.w #0x6f00, a1
    bra.s .L_1BAE
