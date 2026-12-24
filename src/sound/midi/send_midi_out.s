/* send_midi_out: CCE's 1178-11A9
 * Sends what waits in the ring buffer (0x2000 past a6, 1024 bytes) to the chip's MIDI output. */
    .global send_midi_out
send_midi_out:
    lea 0x2000(a6), a2
    move.w 0x186a(a6), d4
.L_1180:
    cmp.w 0x1868(a6), d4
    beq.w .L_11A8
    move.b 0x404(a5), d0
    andi.b #0x10, d0
    bne.w .L_11A8
    move.b (a2,d4.w), 0x407(a5)
    addq.w #0x1, d4
    andi.w #0x3ff, d4
    move.w d4, 0x186a(a6)
    bra.w .L_1180
.L_11A8:
    rts
