/* draw_layout_numbers: CCE's 06032378-06032427
 * Draws pad r4's five layout numbers, the chosen one lit. */
    .global draw_layout_numbers
draw_layout_numbers:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov #0x3C, r11
    mov.l .L_DAT_0603FC7C_060324D0, r3
    mov r4, r10
    mov.l .L_pool_060324D4, r1
    mov #0x0, r4
    mov.l r9, @-r15
    exts.b r10, r2
    mov.l r8, @-r15
    mov r4, r12
    sts.l pr, @-r15
    mov r4, r13
    sts.l macl, @-r15
    add r1, r2
    muls.w r11, r10
    mov r10, r0
    add #-0x8, r15
    sts macl, r11
    mov.l r2, @(4, r15)
    exts.b r11, r11
    add r3, r11
    mov r10, r3
    shll r3
    add r0, r3
    mov.l .L_pool_060324D8, r0
    exts.b r3, r3
    add r0, r3
    mov #0x3, r9
    mov.l r3, @r15
    mov.w .L_wpool_060324CA, r8
.L_060323BC:
    mov.w .L_wpool_060324CC, r0
    exts.b r13, r14
    add r11, r14
    mov.w r0, @(8, r14)
    mov.l @(4, r15), r4
    bsr pad_layout_group
    mov.b @r4, r4
    extu.b r0, r0
    mov.l @r15, r2
    mov.b @(r0, r2), r0
    mov.l .L_pool_060324E0, r5
    mov r0, r3
    shll r0
    add r3, r0
    mov.l .L_pool_060324DC, r3
    shll2 r0
    exts.b r0, r0
    add r11, r0
    mov #0x8, r2
    add r0, r2
    mov.w r8, @r2
    mov.w @(8, r14), r0
    mov.l .L_draw_picture_060324E4, r2
    extu.w r0, r0
    mov.l r0, @-r15
    mov.l r3, @-r15
    mov.l r9, @-r15
    mov.b @(10, r14), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.w @(6, r14), r0
    extu.w r0, r7
    mov.w @(4, r14), r0
    extu.w r0, r6
    jsr @r2
    mov.l @r14, r4
    add #0x10, r15
    add #0x1, r12
    mov #0x5, r3
    cmp/ge r3, r12
    bf/s .L_060323BC
    add #0xC, r13
    /* == Ultimate: steering_menu == */
    mov.l .L_pool_06032418, r0  /* was the epilogue */
    jmp @r0
    mov r10, r4  /* the player */
    .2byte 0x0009
    .balign 4
.L_pool_06032418:
    .4byte 0x002B1000  /* kc_tail */
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra draw_button_words
    mov.l @r15+, r14
