/* unused_start_mode_fade_out: CCE's 0602CFE2-0602CFE9
 * Starts mode_fade_step towards 1Fh. */
    .global unused_start_mode_fade_out
unused_start_mode_fade_out:
    mov #0x2, r1
    mov.l .L_DAT_0603E2F4_0602D080, r0
    rts
    mov.b r1, @r0
