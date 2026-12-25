/* car_2_colours: CCE's 060304D4-06030545
 * VBlank routine: turns the 16 colours of player 2's lit gearbox or car. */
    .global car_2_colours
car_2_colours:
    mov.l r14, @-r15
    mov #0x1E, r0
    mov.l .L_car_2_cycle_speed_060305BC, r1
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    sts.l pr, @-r15
    mov.l .L_car_2_cycle_place_060305B8, r12
    mov.l @r1, r3
    mov.l @r12, r2
    add r3, r2
    mov r2, r3
    mov.l r2, @r12
    cmp/gt r0, r3
    bf/s .L_060304FC
    mov #0x1, r11
    mov #0x0, r3
    mov.l r3, @r12
.L_060304FC:
    mov.l .L_dimmed_cycles_1_060305B0, r14
    mov #0x10, r9
    mov.l .L_set_cycled_colour_060305B4, r10
    mov #0x31, r13
.L_06030504:
    mov.l @r12, r7
    mov r14, r6
    mov #0x1E, r5
    jsr @r10
    mov r13, r4
    add #0x1, r13
    mov.l @r12, r7
    mov #0x1E, r5
    add #0x3C, r14
    mov r14, r6
    jsr @r10
    mov r13, r4
    mov.l @r12, r7
    mov #0x1E, r5
    add #0x1, r13
    add #0x3C, r14
    mov r14, r6
    jsr @r10
    mov r13, r4
    add #0x3, r11
    add #0x1, r13
    exts.b r11, r2
    cmp/ge r9, r2
    bf/s .L_06030504
    add #0x3C, r14
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
