/* draw_train_car: CCE's 06043854-060438C7
 * Draws a carriage of course 4's train: 17 of them on a line of 360 places. */
    .global draw_train_car
draw_train_car:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov r5, r8
    mov r6, r9
    mov.l .L_matrix_push_copy_060438AC, r0
    jsr @r0
    mov r4, r5
    mov.l .L_matrix_translate_by_060438B0, r3
    jsr @r3
    mov r8, r5
    mov.w .L_wpool_060438AA, r5
    mov.l .L_in_view_060438B4, r3
    jsr @r3
    shll8 r5
    bf .L_06043896
    mov.l .L_matrix_rotate_z_060438B8, r3
    jsr @r3
    mov.w @(16, r8), r0
    mov.l .L_matrix_rotate_y_060438BC, r3
    jsr @r3
    mov.w @(14, r8), r0
    mov.l .L_matrix_rotate_x_060438C0, r3
    jsr @r3
    mov.w @(12, r8), r0
    mov.l .L_draw_model_clipped_060438C4, r0
    jsr @r0
    mov r9, r5
.L_06043896:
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
.L_wpool_060438AA:
    .2byte 0x3157
    .balign 4
.L_matrix_push_copy_060438AC:
    .4byte matrix_push_copy
.L_matrix_translate_by_060438B0:
    .4byte matrix_translate_by
.L_in_view_060438B4:
    .4byte in_view
.L_matrix_rotate_z_060438B8:
    .4byte matrix_rotate_z
.L_matrix_rotate_y_060438BC:
    .4byte matrix_rotate_y
.L_matrix_rotate_x_060438C0:
    .4byte matrix_rotate_x
.L_draw_model_clipped_060438C4:
    .4byte draw_model_clipped
