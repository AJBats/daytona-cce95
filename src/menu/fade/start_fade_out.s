/* start_fade_out: CCE's 06034B94-06034BA1
 * Starts fade_step to black. */
    .global start_fade_out
start_fade_out:
    mov.l .L_fade_level_06034BE4, r2
    mov #0x3, r1
    mov.l .L_fade_state_06034BE0, r0
    mov #0x0, r3
    mov.w r3, @r2
    rts
    mov.b r1, @r0
