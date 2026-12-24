/* draw_initial: CCE's 060299A4-06029A15
 * Draws letter r5 as initial r4 (0-2) at its place. */
    .global draw_initial
draw_initial:
    mov.l r14, @-r15
    mov r5, r0
    mov.l .L_matrix_reset_call_06029A8C, r3
    sts.l pr, @-r15
    sts.l macl, @-r15
    add #-0xC, r15
    mov.b r4, @r15
    mov.b r0, @(4, r15)
    jsr @r3
    nop
    mov.b @r15, r5
    mov r0, r14
    mov.l .L_pool_06029A90, r3
    extu.b r5, r5
    mov.l .L_pool_06029A94, r2
    mul.l r3, r5
    mov.l .L_matrix_translate_x_06029A98, r1
    sts macl, r5
    add r2, r5
    jsr @r1
    mov r14, r4
    mov.w .L_wpool_06029A7C, r5
    mov.l .L_matrix_translate_y_r5_06029A9C, r3
    jsr @r3
    mov r14, r4
    mov.l .L_pool_06029AA0, r5
    mov.l .L_matrix_translate_z_r5_06029AA4, r2
    jsr @r2
    mov r14, r4
    mov #0xF, r2
    mov.b @r15, r6
    mov r14, r4
    extu.b r6, r6
    mov.l r6, @(8, r15)
    mov.l @(8, r15), r3
    neg r6, r6
    mov.b @(4, r15), r0
    sub r3, r2
    mov.l .L_draw_model_4_call_06029AB0, r3
    add #0x5, r6
    shll8 r6
    shll2 r6
    shll2 r2
    shll2 r2
    shll r2
    or r2, r6
    mov.l .L_pool_06029AA8, r2
    extu.b r0, r5
    mov.l .L_letter_models_06029AAC, r0
    or r2, r6
    shll2 r5
    mov.l @(r0, r5), r5
    add #0xC, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    jmp @r3
    mov.l @r15+, r14
