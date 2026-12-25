/* link_results_start: CCE's 06034738-06034833
 * Fills in a finished linked race's result, who won included, and leaves for the results. */
    .global link_results_start
link_results_start:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    sts.l pr, @-r15
    sts.l macl, @-r15
    mov.l .L_save_results_two_player_060347A0, r3
    jsr @r3
    nop
    mov #0x1, r11
    mov.l .L_pool_0603479C, r12
    mov.l .L_pool_060347A4, r3
    mov.b @r12, r1
    mov.b @r3, r2
    cmp/eq r1, r2
    bf/s .L_0603475E
    mov #0x0, r14
    bra .L_06034760
    mov r14, r13
.L_0603475E:
    mov r11, r13
.L_06034760:
    mov.l .L_draw_win_or_lose_060347A8, r3
    jsr @r3
    extu.b r13, r4
    mov.l .L_pool_060347AC, r3
    mov.b @r3, r0
    cmp/eq #0x4, r0
    bf .L_06034822
    mov.l .L_pool_060347B0, r4
    mov.l .L_pool_060347A4, r2
    mov.b @r2, r1
    tst r1, r1
    bf/s .L_060347B4
    mov r14, r5
    mov.l r11, @r4
    bra .L_060347B8
    mov.l r14, @(4, r4)
.L_wpool_06034780:
    .2byte 0x0384
.L_wpool_06034782:
    .2byte 0xFFFF
    .balign 4
.L_pool_06034784:
    .4byte main_link_send_value
.L_pool_06034788:
    .4byte LINK_WAIT_TICKS
.L_pool_0603478C:
    .4byte 0x20000000
.L_pool_06034790:
    .4byte main_link_state
.L_pool_06034794:
    .4byte main_link_records
.L_pool_06034798:
    .4byte main_link_records + 0x14
.L_pool_0603479C:
    .4byte SHARED_LINK_PLAYER
.L_save_results_two_player_060347A0:
    .4byte save_results_two_player
.L_pool_060347A4:
    .4byte PLAYER_AHEAD
.L_draw_win_or_lose_060347A8:
    .4byte draw_win_or_lose
.L_pool_060347AC:
    .4byte SHARED_MODE
.L_pool_060347B0:
    .4byte main_xband_call_data
.L_060347B4:
    mov.l r14, @r4
    mov.l r11, @(4, r4)
.L_060347B8:
    mov #0x20, r6
.L_060347BA:
    extu.w r5, r3
    mov r4, r2
    add #0x8, r2
    add r2, r3
    add #0x1, r5
    mov.b r14, @r3
    mov r4, r2
    extu.w r5, r3
    add #0x8, r2
    add r2, r3
    add #0x1, r5
    mov.b r14, @r3
    extu.w r5, r3
    cmp/ge r6, r3
    bf .L_060347BA
    mov.b @r12, r0
    mov r0, r3
    mov.l .L_pool_060348E0, r1
    shll r0
    mov.l .L_pool_060348E4, r2
    shll2 r3
    add r3, r0
    exts.b r0, r0
    mov.w .L_wpool_060348D8, r3
    mov.b @(r0, r1), r0
    mov.l .L_COURSE_060348E8, r1
    mov.b r0, @(8, r4)
    mov.b @r12, r0
    extu.b r0, r0
    muls.w r3, r0
    sts macl, r0
    exts.w r0, r0
    mov.b @(r0, r2), r0
    mov.b r0, @(9, r4)
    mov.b @r1, r0
    mov.b r0, @(10, r4)
    mov r14, r0
    mov.b r0, @(11, r4)
    mov.b @r12, r3
    extu.b r3, r3
    mov r3, r0
    shll2 r3
    shll2 r3
    shll r3
    add r0, r3
    shll2 r3
    exts.w r3, r3
    mov.l .L_pool_060348EC, r0
    mov.l @(r0, r3), r3
    mov.l .L_pool_060348F0, r2
    jsr @r2
    mov.l r3, @(12, r4)
.L_06034822:
    mov.l .L_SCENE_TICKS_060348F4, r1
    mov.w r14, @r1
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
