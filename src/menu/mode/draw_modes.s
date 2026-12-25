/* draw_modes: CCE's 0602A800-0602A8ED
 * Draws the six items of the menu, from the table 0603F5E8 (column, row, width, height). */
    .global draw_modes
draw_modes:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0602A91C, r14
    mov.l .L_pool_0602A920, r3
    mov.l .L_pool_0602A924, r4
    mov.l @r3, r6
    mov.l .L_copy_bytes_0602A928, r2
    jsr @r2
    mov r14, r5
    mov #0x3, r9
    mov.l .L_draw_picture_0602A92C, r11
    mov #0x20, r10
    mov.l .L_mode_pictures_0602A930, r12
    mov.l .L_pool_0602A934, r13
    mov.l r10, @-r15
    mov r12, r8
    mov.l .L_pool_0602A938, r4
    mov.l r14, @-r15
    mov.l r9, @-r15
    mov.b @(2, r8), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.b @(1, r8), r0
    extu.b r0, r7
    mov.b @r8, r6
    extu.b r6, r6
    jsr @r11
    mov r13, r5
    mov.l r10, @-r15
    add #0x4, r8
    mov.l .L_pool_0602A93C, r4
    mov.l r14, @-r15
    mov.l r9, @-r15
    mov.b @(2, r8), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.b @(1, r8), r0
    extu.b r0, r7
    mov.b @r8, r6
    extu.b r6, r6
    jsr @r11
    mov r13, r5
    mov.l r10, @-r15
    mov r12, r8
    mov.l .L_pool_0602A940, r4
    add #0x8, r8
    mov.l r14, @-r15
    mov.l r9, @-r15
    mov.b @(2, r8), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.b @(1, r8), r0
    mov.b @r8, r6
    extu.b r0, r7
    extu.b r6, r6
    jsr @r11
    mov r13, r5
    mov #0x2, r3
    mov.l .L_pool_0602A944, r4
    mov r12, r8
    mov.l r10, @-r15
    add #0xC, r8
    mov.l r14, @-r15
    mov.l r3, @-r15
    mov.b @(2, r8), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.b @(1, r8), r0
    mov.b @r8, r6
    extu.b r0, r7
    extu.b r6, r6
    jsr @r11
    mov r13, r5
    mov r12, r8
    mov.l .L_pool_0602A948, r4
    add #0x10, r8
    mov.l r10, @-r15
    mov.l r14, @-r15
    mov.l r9, @-r15
    mov.b @(2, r8), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.b @(1, r8), r0
    extu.b r0, r7
    mov.b @r8, r6
    extu.b r6, r6
    jsr @r11
    mov r13, r5
    mov.l r10, @-r15
    mov r12, r8
    mov.l .L_pool_0602A94C, r4
    add #0x14, r8
    mov.l r14, @-r15
    mov.l r9, @-r15
    mov.b @(2, r8), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.b @(1, r8), r0
    mov.b @r8, r6
    extu.b r0, r7
    extu.b r6, r6
    jsr @r11
    mov r13, r5
    add #0x60, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
