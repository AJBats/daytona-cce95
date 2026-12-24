/* start_fade_in: CCE's 06034B86-06034B93
 * Starts fade_step from black. */
    .global start_fade_in
start_fade_in:
    mov #0x1, r1
    mov.l .L_fade_state_06034BE0, r0
    mov.w .L_wpool_06034BDA, r3
    mov.l .L_fade_level_06034BE4, r2
    mov.w r3, @r2
    rts
    mov.b r1, @r0
