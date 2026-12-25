/* FUN_06030546: CCE's 06030546-06030563
 * Nothing in the program leads here. */
    .global FUN_06030546
FUN_06030546:
    sts.l pr, @-r15
    mov.l .L_car_1_colours_060305C0, r4
    mov.l .L_pool_060305C4, r3
    jsr @r3
    nop
    mov.l .L_car_1_flashes_060305C8, r3
    mov #0x0, r2
    mov.l .L_car_1_cycle_place_060305A8, r1
    mov.l r2, @r3
    mov.l r2, @r1
    mov #0x1, r3
    mov.l .L_car_1_cycle_speed_060305AC, r0
    lds.l @r15+, pr
    rts
    mov.l r3, @r0
