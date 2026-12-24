/* start_fade_out: CCE's 0602E0B8-0602E0C5
 * Starts fade_step to black. */
    .global start_fade_out
start_fade_out:
    mov.l .L_fade_level_0602E108, r2
    mov #0x3, r1
    mov.l .L_fade_state_0602E104, r0
    mov #0x0, r3
    mov.w r3, @r2
    rts
    mov.b r1, @r0
