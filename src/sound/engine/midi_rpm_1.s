/* midi_rpm_1: CCE's 1A84-1A89
 * MIDI controller 18: player 1's engine rpm, 69 for each step of the controller. */
    .global midi_rpm_1
midi_rpm_1:
    movea.w #0x6f00, a1
    bra.s .L_1A8E
