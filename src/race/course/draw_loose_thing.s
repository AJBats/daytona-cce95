/* draw_loose_thing: CCE's 06043B04-06043B87
 * Draws a loose thing, knocked over or not: r6 its model, r7 its size. */
    .global draw_loose_thing
draw_loose_thing:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov r5, r14
    mov r6, r13
    mov r7, r12
    mov.l .L_matrix_push_copy_06043B6C, r0
    jsr @r0
    mov r4, r5
    mov.l .L_matrix_translate_by_06043B70, r3
    jsr @r3
    mov r14, r5
    mov.l .L_in_view_06043B74, r3
    jsr @r3
    mov r12, r5
    bf .L_06043B58
    mov.l .L_matrix_rotate_x_06043B78, r3
    jsr @r3
    mov.w @(12, r14), r0
    mov.l .L_matrix_rotate_z_06043B7C, r3
    jsr @r3
    mov.w @(16, r14), r0
    mov.l .L_matrix_rotate_y_06043B80, r3
    jsr @r3
    mov.w @(14, r14), r0
    mov.l .L_matrix_rotate_z_06043B7C, r3
    jsr @r3
    mov.w @(22, r14), r0
    mov.l .L_matrix_rotate_y_06043B80, r3
    jsr @r3
    mov.w @(20, r14), r0
    mov.l .L_matrix_rotate_x_06043B78, r3
    jsr @r3
    mov.w @(18, r14), r0
    mov.l .L_draw_model_06043B84, r3
    jsr @r3
    mov.l @r13, r5
.L_06043B58:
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
    .balign 4
.L_matrix_push_copy_06043B6C:
    .4byte matrix_push_copy
.L_matrix_translate_by_06043B70:
    .4byte matrix_translate_by
.L_in_view_06043B74:
    .4byte in_view
.L_matrix_rotate_x_06043B78:
    .4byte matrix_rotate_x
.L_matrix_rotate_z_06043B7C:
    .4byte matrix_rotate_z
.L_matrix_rotate_y_06043B80:
    .4byte matrix_rotate_y
.L_draw_model_06043B84:
    .4byte draw_model
