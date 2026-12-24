/* draw_player_car_wheels: CCE's 060407D4-0604085F
 * Draws a player's car's two front wheels and its rear pair. */
    .global draw_player_car_wheels
draw_player_car_wheels:
    sts.l pr, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    mov.l .L_matrix_push_copy_06040844, r0
    jsr @r0
    mov r4, r5
    mova .L_pool_06040A40, r0
    mov.l .L_matrix_translate_by_06040848, r3
    jsr @r3
    mov r0, r5
    mov.l .L_matrix_rotate_y_0604084C, r3
    jsr @r3
    mov.w @(20, gbr), r0
    mov.l .L_matrix_rotate_x_06040850, r3
    jsr @r3
    mov.w @(22, gbr), r0
    mov.l .L_pool_06040854, r5
    jsr @r14
    mov.l @r5, r5
    add #-0x30, r4
    mov.l .L_matrix_push_copy_06040844, r0
    jsr @r0
    mov r4, r5
    mova .L_pool_06040A4C, r0
    mov.l .L_matrix_translate_by_06040848, r3
    jsr @r3
    mov r0, r5
    mov.l .L_matrix_rotate_y_0604084C, r3
    jsr @r3
    mov.w @(20, gbr), r0
    mov.l .L_matrix_rotate_x_06040850, r3
    jsr @r3
    mov.w @(22, gbr), r0
    mov.l .L_pool_06040858, r5
    jsr @r14
    mov.l @r5, r5
    add #-0x30, r4
    mov.l .L_matrix_push_copy_06040844, r0
    jsr @r0
    mov r4, r5
    mova .L_pool_06040A58, r0
    mov.l .L_matrix_translate_by_06040848, r3
    jsr @r3
    mov r0, r5
    mov.l .L_matrix_rotate_x_06040850, r3
    jsr @r3
    mov.w @(24, gbr), r0
    mov.l .L_pool_0604085C, r5
    jsr @r14
    mov.l @r5, r5
    add #-0x30, r4
    mov.l @r15+, r8
    mov.l @r15+, r9
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_matrix_push_copy_06040844:
    .4byte matrix_push_copy
.L_matrix_translate_by_06040848:
    .4byte matrix_translate_by
.L_matrix_rotate_y_0604084C:
    .4byte matrix_rotate_y
.L_matrix_rotate_x_06040850:
    .4byte matrix_rotate_x
.L_pool_06040854:
    .4byte DAT_060565F0
.L_pool_06040858:
    .4byte DAT_060565EC
.L_pool_0604085C:
    .4byte DAT_060565E8
