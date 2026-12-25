/* draw_coaster_car: CCE's 060436D0-06043747
 * Draws a car of course 3's roller coaster: two trains of eight on a track of 720 places. The
 * name is a guess. */
    .global draw_coaster_car
draw_coaster_car:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov r5, r8
    mov.l .L_matrix_push_copy_06043728, r0
    jsr @r0
    mov r4, r5
    mov.l .L_matrix_translate_by_0604372C, r3
    jsr @r3
    mov r8, r5
    mov.w .L_wpool_06043726, r5
    mov.l .L_in_view_06043730, r0
    jsr @r0
    shll8 r5
    bf .L_06043712
    mov.l .L_matrix_rotate_z_06043734, r3
    jsr @r3
    mov.w @(16, r8), r0
    mov.l .L_matrix_rotate_y_06043738, r3
    jsr @r3
    mov.w @(14, r8), r0
    mov.l .L_matrix_rotate_x_0604373C, r3
    jsr @r3
    mov.w @(12, r8), r0
    mov.l .L_pool_06043740, r5
    mov.l .L_draw_model_06043744, r0
    jsr @r0
    mov.l @r5, r5
.L_06043712:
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
.L_wpool_06043726:
    .2byte 0x093A
    .balign 4
.L_matrix_push_copy_06043728:
    .4byte matrix_push_copy
.L_matrix_translate_by_0604372C:
    .4byte matrix_translate_by
.L_in_view_06043730:
    .4byte in_view
.L_matrix_rotate_z_06043734:
    .4byte matrix_rotate_z
.L_matrix_rotate_y_06043738:
    .4byte matrix_rotate_y
.L_matrix_rotate_x_0604373C:
    .4byte matrix_rotate_x
.L_pool_06043740:
    .4byte OBJECT_MODEL_18
.L_draw_model_06043744:
    .4byte draw_model
