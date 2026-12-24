/* start_fade_out: CCE's 0602CEB4-0602CED7
 * Starts fade_step to black. */
    .global start_fade_out
start_fade_out:
    mov.l .L_fade_level_0602CF04, r2
    mov #0x3, r1
    mov.l .L_fade_state_0602CF00, r0
    mov #0x0, r3
    mov.w r3, @r2
    rts
    mov.b r1, @r0
    /* VBlank routine: writes the colour offset for red, green and blue. */
    .global write_fade
write_fade:
    mov.l .L_fade_level_0602CF04, r4
    mov.l .L_pool_0602CF14, r2
    mov.w @r4, r3
    mov.l .L_pool_0602CF18, r0
    mov.w r3, @r2
    mov.w @r4, r1
    mov.w r1, @r0
    mov.w @r4, r3
    mov.l .L_pool_0602CF1C, r1
    rts
    mov.w r3, @r1
