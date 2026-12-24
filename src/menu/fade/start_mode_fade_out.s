/* start_mode_fade_out: CCE's 06034CC2-06034CC9
 * Starts mode_fade_step towards 1Fh. */
    .global start_mode_fade_out
start_mode_fade_out:
    mov #0x2, r1
    mov.l .L_DAT_06053988_06034D60, r0
    rts
    mov.b r1, @r0
