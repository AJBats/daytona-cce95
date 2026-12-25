/* draw_sector_moved_two_player: CCE's 0602B1C0-0602B21B
 * draw_sector_moved for one of two views. */
    .global draw_sector_moved_two_player
draw_sector_moved_two_player:
    sts.l pr, @-r15
    mov r5, r1
    shll r5
    add r1, r5
    shll2 r5
    mov.l .L_pool_0602B204, r1
    add r1, r5
    mov.l r0, @-r15
    mov.l r5, @-r15
    mov.l .L_matrix_push_0602B208, r0
    jsr @r0
    nop
    mov.l @r15+, r5
    mov.l .L_matrix_translate_by_0602B20C, r0
    jsr @r0
    nop
    mov.l @r15+, r0
    shll2 r0
    mov.l .L_pool_0602B210, r5
    mov.l @r5, r5
    add r0, r5
    mov.l @r5, r5
    tst r5, r5
    bt/s .L_0602B1F8
    nop
    mov.l .L_draw_model_clipped_0602B214, r0
    jsr @r0
    nop
.L_0602B1F8:
    mov.l .L_matrix_pop_0602B218, r0
    jsr @r0
    nop
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_pool_0602B204:
    .4byte DAT_0604EDC8
.L_matrix_push_0602B208:
    .4byte matrix_push
.L_matrix_translate_by_0602B20C:
    .4byte matrix_translate_by
.L_pool_0602B210:
    .4byte COURSE_MODEL_LIST
.L_draw_model_clipped_0602B214:
    .4byte draw_model_clipped
.L_matrix_pop_0602B218:
    .4byte matrix_pop
