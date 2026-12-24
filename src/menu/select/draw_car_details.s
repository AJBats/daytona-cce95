/* draw_car_details: CCE's 060303D8-06030461
 * Draws the headings of the cars' details, then the bars and the words. */
    .global draw_car_details
draw_car_details:
    mov.l r14, @-r15
    mov #0x60, r14
    mov.l .L_menu_state_06030594, r3
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov #0x3, r10
    mov.l .L_draw_picture_06030590, r11
    sts.l pr, @-r15
    mov.l .L_pool_06030588, r12
    mov.l .L_pool_0603058C, r13
    mov.b @r3, r0
    cmp/eq #0xC, r0
    bt/s .L_060303FE
    mov r0, r4
    mov r4, r0
    cmp/eq #0xD, r0
    bf .L_06030414
.L_060303FE:
    mov #0x20, r3
    mov.l .L_pool_06030598, r4
    mov #0x1D, r7
    mov.l r14, @-r15
    mov #0x4, r6
    mov.l r12, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    jsr @r11
    mov r13, r5
    add #0x10, r15
.L_06030414:
    mov.l r14, @-r15
    mov #0x20, r2
    mov.l .L_pool_0603059C, r4
    mov #0x24, r7
    mov.l r12, @-r15
    mov #0x4, r6
    mov.l r10, @-r15
    mov.l r2, @-r15
    jsr @r11
    mov r13, r5
    mov.l r14, @-r15
    mov #0x20, r3
    mov.l .L_pool_060305A0, r4
    mov #0x2A, r7
    mov.l r12, @-r15
    mov #0x4, r6
    mov.l r10, @-r15
    mov.l r3, @-r15
    jsr @r11
    mov r13, r5
    mov.l r14, @-r15
    mov #0x20, r2
    mov.l .L_pool_060305A4, r4
    mov #0x30, r7
    mov.l r12, @-r15
    mov #0x4, r6
    mov.l r10, @-r15
    mov.l r2, @-r15
    jsr @r11
    mov r13, r5
    bsr draw_car_bars
    add #0x30, r15
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra draw_car_class
    mov.l @r15+, r14
