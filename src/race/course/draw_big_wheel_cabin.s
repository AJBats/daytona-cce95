/* draw_big_wheel_cabin: CCE's 06043810-06043853
 * Draws a cabin of the big wheel. */
    .global draw_big_wheel_cabin
draw_big_wheel_cabin:
    sts.l pr, @-r15
    mov.l r6, @-r15
    mov.l r5, @-r15
    mov.l .L_matrix_push_copy_06043840, r0
    jsr @r0
    mov r4, r5
    mov.l .L_matrix_translate_by_xy_06043844, r3
    jsr @r3
    mov r15, r5
    mov.w .L_wpool_0604383E, r5
    mov.l .L_in_view_06043848, r3
    jsr @r3
    shll8 r5
    bf .L_06043834
    mov.l .L_pool_0604384C, r5
    mov.l .L_draw_model_06043850, r3
    jsr @r3
    mov.l @r5, r5
.L_06043834:
    mov.l @r15+, r5
    mov.l @r15+, r6
    lds.l @r15+, pr
    rts
    add #-0x30, r4
.L_wpool_0604383E:
    .2byte 0x0B64
    .balign 4
.L_matrix_push_copy_06043840:
    .4byte matrix_push_copy
.L_matrix_translate_by_xy_06043844:
    .4byte matrix_translate_by_xy
.L_in_view_06043848:
    .4byte in_view
.L_pool_0604384C:
    .4byte OBJECT_MODEL_1D
.L_draw_model_06043850:
    .4byte draw_model
