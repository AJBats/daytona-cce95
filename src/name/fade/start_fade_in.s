/* start_fade_in: CCE's 0602E0AA-0602E0B7
 * Starts fade_step from black. */
    .global start_fade_in
start_fade_in:
    mov #0x1, r1
    mov.l .L_fade_state_0602E104, r0
    mov.w .L_wpool_0602E0FE, r3
    mov.l .L_fade_level_0602E108, r2
    mov.w r3, @r2
    rts
    mov.b r1, @r0
