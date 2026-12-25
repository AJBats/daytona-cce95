/* draw_big_wheel: CCE's 06043748-0604380F
 * Draws course 3's big wheel, with its eight cabins upright as it turns. A button makes it faster
 * for a player who stands by it. */
    .global draw_big_wheel
draw_big_wheel:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov r5, r8
    mov.l .L_matrix_push_copy_060437E4, r0
    jsr @r0
    mov r4, r5
    mov.l .L_matrix_translate_by_060437E8, r3
    jsr @r3
    mov r8, r5
    mov.w .L_wpool_060437DC, r5
    mov.l .L_in_view_060437EC, r3
    jsr @r3
    shll8 r5
    bf .L_060437C8
    mov.w .L_wpool_060437DE, r0
    mov.l .L_matrix_rotate_y_060437F0, r3
    jsr @r3
    nop
    mov.l .L_matrix_push_copy_060437E4, r0
    jsr @r0
    mov r4, r5
    mov.w @(12, r8), r0
    mov.l .L_matrix_rotate_z_060437F4, r3
    jsr @r3
    mov.l r0, @-r15
    mov.l .L_pool_060437F8, r5
    mov r5, r6
    mov.l .L_matrix_scale_060437FC, r3
    jsr @r3
    mov r5, r7
    mov.l .L_pool_06043800, r5
    mov.l .L_draw_model_clipped_06043804, r3
    jsr @r3
    mov.l @r5, r5
    add #-0x30, r4
    mov #0x8, r0
    mov.l @r15+, r5
.L_0604379E:
    mov.l r0, @-r15
    mov.l .L_sine_cosine_06043808, r3
    jsr @r3
    mov.l r5, @-r15
    mov #0x32, r0
    mul.l r0, r5
    sts macl, r5
    mul.l r0, r6
    mov.l .L_draw_big_wheel_cabin_0604380C, r3
    jsr @r3
    sts macl, r6
    neg r5, r5
    mov.l .L_draw_big_wheel_cabin_0604380C, r3
    jsr @r3
    neg r6, r6
    mov.l @r15+, r5
    mov.w .L_wpool_060437E0, r0
    add r0, r5
    mov.l @r15+, r0
    dt r0
    bf .L_0604379E
.L_060437C8:
    add #-0x30, r4
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_060437DC:
    .2byte 0x63E4
.L_wpool_060437DE:
    .2byte 0xF1C7
.L_wpool_060437E0:
    .2byte 0x1000
.L_wpool_060437E2:
    .2byte 0x0000
    .balign 4
.L_matrix_push_copy_060437E4:
    .4byte matrix_push_copy
.L_matrix_translate_by_060437E8:
    .4byte matrix_translate_by
.L_in_view_060437EC:
    .4byte in_view
.L_matrix_rotate_y_060437F0:
    .4byte matrix_rotate_y
.L_matrix_rotate_z_060437F4:
    .4byte matrix_rotate_z
.L_pool_060437F8:
    .4byte 0x00200000
.L_matrix_scale_060437FC:
    .4byte matrix_scale
.L_pool_06043800:
    .4byte OBJECT_MODEL_1E
.L_draw_model_clipped_06043804:
    .4byte draw_model_clipped
.L_sine_cosine_06043808:
    .4byte sine_cosine
.L_draw_big_wheel_cabin_0604380C:
    .4byte draw_big_wheel_cabin
