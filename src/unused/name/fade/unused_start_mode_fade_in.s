/* unused_start_mode_fade_in: CCE's 0602E1DE-0602E1E5
 * Starts mode_fade_step towards 0. */
    .global unused_start_mode_fade_in
unused_start_mode_fade_in:
    mov #0x1, r3
    mov.l .L_mode_fade_0602E284, r2
    rts
    mov.b r3, @r2
