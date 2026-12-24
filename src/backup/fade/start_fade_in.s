/* start_fade_in: CCE's 0602CEA6-0602CEB3
 * Starts fade_step from black. */
    .global start_fade_in
start_fade_in:
    mov #0x1, r1
    mov.l .L_fade_state_0602CF00, r0
    mov.w .L_wpool_0602CEFA, r3
    mov.l .L_fade_level_0602CF04, r2
    mov.w r3, @r2
    rts
    mov.b r1, @r0
