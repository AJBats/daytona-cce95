/* test_midi_byte: CCE's 287C-28A5
 * Sends d0 and waits for it. Carry says it didn't come. */
    .global test_midi_byte
test_midi_byte:
    move.b d0, 0x407(a5)
    move.w #0x80, d7
.L_2884:
    move.w 0x420(a5), d1
    andi.b #0x8, d1
    bne.s .L_2894
    dbra d7, .L_2884
    bra.s .L_28A0
.L_2894:
    move.b 0x405(a5), d1
    cmp.b d0, d1
    bne.s .L_28A0
    or.w d0, d0
    rts
.L_28A0:
    ori.b #0x1, ccr
    rts
