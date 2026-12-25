/* draw_best_lap: CCE's 0602951A-06029603
 * Draws the course's best lap, the sum of its section times. It is lit when the last race made it. */
    .global draw_best_lap
draw_best_lap:
    mov #0x0, r7
    mov.l .L_pool_06029588, r0
    mov r7, r4
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    mov.b @r0, r0
    cmp/eq #0x1, r0
    bt/s .L_0602958C
    mov #0x36, r5
    mov r5, r12
    bra .L_06029590
    mov #0x18, r13
    .2byte 0xFFFF
    .balign 4
.L_pool_06029538:
    .4byte MAP_NBG2
.L_pool_0602953C:
    .4byte CHARS_TEXT
.L_pool_06029540:
    .4byte NAMED_TOTAL_TIME_MAP
.L_draw_picture_06029544:
    .4byte draw_picture
.L_pool_06029548:
    .4byte SHARED_LAPS_DONE
.L_pool_0602954C:
    .4byte SHARED_RACE_LAPS
.L_pool_06029550:
    .4byte main_is_replay
.L_pool_06029554:
    .4byte SHARED_RACE_TIME
.L_draw_time_06029558:
    .4byte draw_time
.L_no_time_text_0602955C:
    .4byte no_time_text
.L_draw_text_06029560:
    .4byte draw_text
.L_pool_06029564:
    .4byte SHARED_NEW_PLACE
.L_pool_06029568:
    .4byte NAMED_ST_MAP
.L_pool_0602956C:
    .4byte NAMED_ND_MAP
.L_pool_06029570:
    .4byte NAMED_RD_MAP
.L_pool_06029574:
    .4byte NAMED_TH_MAP
.L_draw_two_digits_spaced_06029578:
    .4byte draw_two_digits_spaced
.L_pool_0602957C:
    .4byte NAMED_LAP_TIME_MAP
.L_pool_06029580:
    .4byte SHARED_LAP_TIMES
.L_divide_long_06029584:
    .4byte divide_long
.L_pool_06029588:
    .4byte SHARED_TIME_ATTACK_TYPE
.L_0602958C:
    mov r5, r12
    mov #0xF, r13
.L_06029590:
    mov.l .L_pool_060296B0, r1
    mov #0x4, r14
    mov r7, r6
    mov r7, r5
.L_06029598:
    mov r1, r7
    add #0x8, r7
    mov r5, r0
    add #0x4, r5
    mov.l @(r0, r7), r3
    add #0x2, r6
    add r3, r4
    add r5, r7
    mov.l @r7, r2
    cmp/ge r14, r6
    add r2, r4
    bf/s .L_06029598
    add #0x4, r5
    mov r13, r6
    mov.w .L_wpool_060296AC, r5
    add #0x4, r6
    mov.l .L_pool_060296B8, r3
    mov.l .L_pool_060296B4, r14
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf/s .L_060295D2
    add r12, r5
    mov.l .L_draw_time_060296BC, r2
    mov #0x20, r1
    mov.l r1, @-r15
    jsr @r2
    mov r14, r7
    bra .L_060295DC
    nop
.L_060295D2:
    mov #0x10, r2
    mov.l .L_draw_time_060296BC, r1
    mov.l r2, @-r15
    jsr @r1
    mov r14, r7
.L_060295DC:
    mov.l .L_pool_060296C0, r2
    mov #0x3, r1
    mov.l .L_pool_060296C4, r4
    mov #0x60, r3
    mov.l r3, @-r15
    extu.w r13, r7
    mov.l r2, @-r15
    mov #0xE, r3
    mov.l r1, @-r15
    extu.w r12, r6
    mov.l .L_draw_picture_060296C8, r2
    mov.l r3, @-r15
    jsr @r2
    mov r14, r5
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
