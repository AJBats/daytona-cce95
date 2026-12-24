/* start_mode_fade_in: CCE's 06034CBA-06034CC1
 * Starts mode_fade_step towards 0. */
    .global start_mode_fade_in
start_mode_fade_in:
    mov #0x1, r3
    mov.l .L_DAT_06053988_06034D60, r2
    rts
    mov.b r3, @r2
