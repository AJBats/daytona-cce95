/* unused_start_fade_out: CCE's 060283C8-060283D5
 * Starts fade_step to black. */
    .global unused_start_fade_out
unused_start_fade_out:
    mov.l .L_fade_level_06028420, r2
    mov #0x3, r1
    mov.l .L_fade_state_0602841C, r0
    mov #0x0, r3
    mov.w r3, @r2
    rts
    mov.b r1, @r0
