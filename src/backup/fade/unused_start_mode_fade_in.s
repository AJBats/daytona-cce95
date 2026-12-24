/* unused_start_mode_fade_in: CCE's 0602CFDA-0602CFE1
 * Starts mode_fade_step towards 0. */
    .global unused_start_mode_fade_in
unused_start_mode_fade_in:
    mov #0x1, r3
    mov.l .L_DAT_0603E2F4_0602D080, r2
    rts
    mov.b r3, @r2
