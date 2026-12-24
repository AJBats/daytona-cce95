/* start_fade_in: CCE's 060283BA-060283C7
 * Starts fade_step from black. */
    .global start_fade_in
start_fade_in:
    mov #0x1, r1
    mov.l .L_fade_state_0602841C, r0
    mov.w .L_wpool_06028416, r3
    mov.l .L_fade_level_06028420, r2
    mov.w r3, @r2
    rts
    mov.b r1, @r0
