/* grid_input_pad: CCE's 06036E6C-06036E8F
 * grid_input_step for the pad. */
    .global grid_input_pad
grid_input_pad:
    sts.l pr, @-r15
    mov.l .L_grid_gear_buttons_06036EF0, r12
    jsr @r12
    nop
    mov.l .L_KEYS_HELD_PTR_06036EF4, r3
    add r13, r3
    mov.l @r3, r1
    mov.w @r1, r1
    extu.w r1, r1
    mov.l .L_grid_pedals_06036EF8, r12
    jsr @r12
    nop
    mov.l .L_grid_pedals_grid_brake_06036EFC, r12
    jsr @r12
    nop
    lds.l @r15+, pr
    rts
    nop
