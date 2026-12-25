/* draw_sector_moved: CCE's 0602A2A4-0602A2FB
 * Draws a sector from another place, one of a table of moves: for sectors the course uses twice. */
    .global draw_sector_moved
draw_sector_moved:
    sts.l pr, @-r15
    mov r5, r1
    shll r5
    add r1, r5
    shll2 r5
    mov.l .L_pool_0602A2E4, r1
    add r1, r5
    mov.l r0, @-r15
    mov.l r5, @-r15
    mov.l .L_matrix_push_0602A2E8, r0
    jsr @r0
    nop
    mov.l @r15+, r5
    mov.l .L_matrix_translate_by_0602A2EC, r0
    jsr @r0
    nop
    mov.l @r15+, r0
    shll2 r0
    mov.l .L_pool_0602A2F0, r5
    mov.l @r5, r5
    add r0, r5
    mov.l @r5, r5
    mov.l .L_draw_model_clipped_0602A2F4, r0
    jsr @r0
    nop
    mov.l .L_matrix_pop_0602A2F8, r0
    jsr @r0
    nop
    lds.l @r15+, pr
    rts
    nop
.L_wpool_0602A2E2:
    .2byte 0x0000
    .balign 4
.L_pool_0602A2E4:
    .4byte DAT_0604EDC8
.L_matrix_push_0602A2E8:
    .4byte matrix_push
.L_matrix_translate_by_0602A2EC:
    .4byte matrix_translate_by
.L_pool_0602A2F0:
    .4byte COURSE_MODEL_LIST
.L_draw_model_clipped_0602A2F4:
    .4byte draw_model_clipped
.L_matrix_pop_0602A2F8:
    .4byte matrix_pop
