/* unused_start_mode_fade_out: CCE's 0602E1E6-0602E1ED
 * Starts mode_fade_step towards 1Fh. */
    .global unused_start_mode_fade_out
unused_start_mode_fade_out:
    mov #0x2, r1
    mov.l .L_DAT_06040010_0602E284, r0
    rts
    mov.b r1, @r0
