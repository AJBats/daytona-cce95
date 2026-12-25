/* times_task: CCE's 06028120-06028401
 * The page with both players' lap times, by its record's step (+12h): draws it, scrolls the laps
 * with up and down, and goes on at a button (over the modem when both have pressed or the time is
 * up). */
    .global times_task
times_task:
    mov.l r14, @-r15
    mov r4, r14
    mov.l r13, @-r15
    add #0x10, r14
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov r4, r11
    mov.l .L_at_rest_0602821C, r12
    mov.l r9, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06028214, r4
    mov.l .L_pool_06028218, r10
    mov.b @(2, r14), r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt/s .L_06028174
    mov #0x0, r13
    cmp/eq #0x1, r0
    bt .L_0602817E
    cmp/eq #0x2, r0
    bt .L_0602819A
    cmp/eq #0x3, r0
    bt .L_060281DE
    cmp/eq #0x4, r0
    bf .L_06028158
    bra .L_0602836C
    nop
.L_06028158:
    cmp/eq #0x5, r0
    bf .L_06028160
    bra .L_06028386
    nop
.L_06028160:
    cmp/eq #0x6, r0
    bf .L_06028168
    bra .L_060283A8
    nop
.L_06028168:
    cmp/eq #0x7, r0
    bf .L_06028170
    bra .L_060283D0
    nop
.L_06028170:
    bra .L_060283F2
    nop
.L_06028174:
    mov #0x5, r3
    mov #0x10, r0
    mov.b r3, @(r0, r14)
    bra .L_060281D6
    nop
.L_0602817E:
    mov #0x10, r0
    mov.b @(r0, r14), r2
    add #-0x1, r2
    mov.b r2, @(r0, r14)
    add #0x1, r2
    extu.b r2, r2
    tst r2, r2
    bt .L_06028192
    bra .L_060283F2
    nop
.L_06028192:
    mov.b @(2, r14), r0
    add #0x1, r0
    bra .L_060283F2
    mov.b r0, @(2, r14)
.L_0602819A:
    bsr draw_times_page
    nop
    mov r13, r0
    mov.l .L_pool_06028228, r2
    mov #0x1, r1
    mov.l .L_pool_06028220, r3
    mov r14, r4
    mov.l r3, @(8, r14)
    add #0xE, r4
    mov.b r0, @(13, r14)
    mov.b r0, @(1, r4)
    mov.b r0, @r4
    mov.l .L_pool_06028224, r3
    mov.w r3, @r2
    mov.b r1, @r12
    mov.b @r10, r0
    cmp/eq #0x4, r0
    bf .L_060281D6
    mov #0x26, r0
    mov.l .L_countdown_vblank_06028238, r4
    mov #0x14, r2
    mov.w .L_wpool_06028212, r1
    mov.l .L_time_left_0602822C, r3
    mov.w r1, @r3
    mov.l .L_countdown_column_06028230, r1
    mov.l .L_pool_0602823C, r3
    mov.b r0, @r1
    mov.l .L_pool_06028234, r0
    jsr @r3
    mov.b r2, @r0
.L_060281D6:
    mov.b @(2, r14), r0
    add #0x1, r0
    bra .L_060283F2
    mov.b r0, @(2, r14)
.L_060281DE:
    mov r14, r1
    mov.l .L_pool_06028240, r9
    add #0xE, r1
    mov.l .L_pool_06028244, r2
    mov.b @r2, r6
    extu.b r6, r3
    add r1, r3
    mov.b @r3, r0
    tst r0, r0
    bf/s .L_060282C8
    extu.b r6, r4
    mov.l .L_pool_06028248, r5
    mov r6, r1
    mov.b @r10, r0
    mov r6, r3
    shll r1
    add r3, r1
    shll2 r1
    exts.b r1, r1
    add r5, r1
    cmp/eq #0x3, r0
    bf/s .L_0602824C
    mov r5, r7
    mov.w @r1, r6
    bra .L_06028256
    mov.w @(2, r7), r0
.L_wpool_06028212:
    .2byte 0x0384
    .balign 4
.L_pool_06028214:
    .4byte main_fade_state
.L_pool_06028218:
    .4byte SHARED_MODE
.L_at_rest_0602821C:
    .4byte at_rest
.L_pool_06028220:
    .4byte 0xFF780000
.L_pool_06028224:
    .4byte 0x000080C3
.L_pool_06028228:
    .4byte 0x25F80000
.L_time_left_0602822C:
    .4byte time_left
.L_countdown_column_06028230:
    .4byte countdown_column
.L_pool_06028234:
    .4byte program_end + 0x8D
.L_countdown_vblank_06028238:
    .4byte countdown_vblank
.L_pool_0602823C:
    .4byte main_add_vblank_routine
.L_pool_06028240:
    .4byte main_play_sound
.L_pool_06028244:
    .4byte SHARED_LINK_PLAYER
.L_pool_06028248:
    .4byte main_pads
.L_0602824C:
    mov.b @r10, r0
    cmp/eq #0x4, r0
    bf .L_0602825A
    mov.w @r1, r6
    mov.w @(2, r1), r0
.L_06028256:
    bra .L_06028262
    mov r0, r11
.L_0602825A:
    mov.w @(12, r5), r0
    mov.w @r7, r6
    or r0, r6
    mov r6, r11
.L_06028262:
    extu.w r6, r7
    mov.b @r12, r5
    mov.w .L_wpool_06028340, r3
    tst r7, r3
    bt/s .L_0602829A
    extu.b r5, r5
    mov.b @(13, r14), r0
    mov.l .L_pool_06028348, r2
    mov.w @r2, r3
    extu.w r3, r3
    add #-0x8, r3
    cmp/gt r3, r0
    bt .L_0602829A
    mov r5, r0
    cmp/eq #0x1, r0
    bf .L_06028288
    mov #0x1, r6
    jsr @r9
    mov r6, r5
.L_06028288:
    mov #0x4, r0
    mov.b r0, @(2, r14)
    mov #0x6, r0
    mov.b r0, @(12, r14)
    mov.b @(13, r14), r0
    add #0x1, r0
    mov.b r0, @(13, r14)
    bra .L_0602836C
    mov.b r13, @r12
.L_0602829A:
    mov.w .L_wpool_06028342, r3
    tst r3, r7
    bt .L_060282C4
    mov.b @(13, r14), r0
    cmp/pl r0
    bf .L_060282C4
    mov r5, r0
    cmp/eq #0x1, r0
    bf .L_060282B2
    mov #0x1, r6
    jsr @r9
    mov r6, r5
.L_060282B2:
    mov #0x5, r0
    mov.b r0, @(2, r14)
    mov #0x6, r0
    mov.b r0, @(12, r14)
    mov.b @(13, r14), r0
    add #-0x1, r0
    mov.b r0, @(13, r14)
    bra .L_06028386
    mov.b r13, @r12
.L_060282C4:
    mov #0x1, r3
    mov.b r3, @r12
.L_060282C8:
    mov.b @r10, r0
    cmp/eq #0x4, r0
    bt .L_06028302
    extu.w r11, r11
    mov.w .L_wpool_06028344, r2
    tst r2, r11
    bf .L_060282DA
    bra .L_060283F2
    nop
.L_060282DA:
    mov #0x3, r6
    mov.l .L_pool_0602834C, r3
    mov #0x1, r5
    mov.b @r3, r4
    jsr @r9
    extu.b r4, r4
    mov.l .L_pool_06028350, r2
    jsr @r2
    nop
    mov.l .L_pool_06028354, r3
    jsr @r3
    mov #0x2, r4
    mov.l .L_pool_06028358, r2
    jsr @r2
    nop
    mov.l .L_pool_0602835C, r3
    mov #0x6, r0
    mov.w r13, @r3
    bra .L_060283F2
    mov.b r0, @(2, r14)
.L_06028302:
    bsr both_ready
    mov r14, r4
    tst r0, r0
    bt .L_060283F2
    mov.l .L_scroll_vblank_06028360, r4
    mov.l .L_pool_06028364, r3
    jsr @r3
    nop
    mov.l .L_countdown_vblank_06028368, r4
    mov.l .L_pool_06028364, r2
    jsr @r2
    nop
    mov.l .L_pool_06028354, r3
    jsr @r3
    mov #0x8, r4
    mov.l .L_pool_06028358, r2
    jsr @r2
    nop
    mov #0x3, r6
    mov.l .L_pool_0602834C, r2
    mov #0x1, r5
    mov.l .L_pool_0602835C, r3
    mov.w r13, @r3
    mov.b @r2, r4
    jsr @r9
    extu.b r4, r4
    mov r13, r0
    mov.b r0, @(12, r14)
    mov #0x7, r0
    bra .L_060283F2
    mov.b r0, @(2, r14)
.L_wpool_06028340:
    .2byte 0x1000
.L_wpool_06028342:
    .2byte 0x2000
.L_wpool_06028344:
    .2byte 0x0600
    .2byte 0xFFFF
    .balign 4
.L_pool_06028348:
    .4byte SHARED_RACE_LAPS
.L_pool_0602834C:
    .4byte SHARED_LINK_PLAYER
.L_pool_06028350:
    .4byte main_fade_cd_out
.L_pool_06028354:
    .4byte main_set_fade_speed
.L_pool_06028358:
    .4byte main_start_fade_out
.L_pool_0602835C:
    .4byte main_fade_level
.L_scroll_vblank_06028360:
    .4byte scroll_vblank
.L_pool_06028364:
    .4byte main_remove_vblank_routine
.L_countdown_vblank_06028368:
    .4byte countdown_vblank
.L_0602836C:
    mov.b @(12, r14), r0
    add #-0x1, r0
    mov.b r0, @(12, r14)
    add #0x1, r0
    extu.b r0, r0
    tst r0, r0
    bt .L_06028394
    mov.l .L_pool_06028474, r3
    mov.l @(8, r14), r2
    add r3, r2
    mov.l .L_pool_06028478, r1
    bra .L_060283A4
    mov.l r2, @(8, r14)
.L_06028386:
    mov.b @(12, r14), r0
    add #-0x1, r0
    mov.b r0, @(12, r14)
    add #0x1, r0
    extu.b r0, r0
    tst r0, r0
    bf .L_0602839A
.L_06028394:
    mov #0x3, r0
    bra .L_060281DE
    mov.b r0, @(2, r14)
.L_0602839A:
    mov.l .L_pool_06028474, r3
    mov.l @(8, r14), r2
    sub r3, r2
    mov.l r2, @(8, r14)
    mov.l .L_pool_06028478, r1
.L_060283A4:
    bra .L_060283F2
    mov.l r2, @r1
.L_060283A8:
    mov.b @r4, r3
    tst r3, r3
    bf .L_060283F2
    mov.l .L_scroll_vblank_0602847C, r4
    mov.l .L_pool_06028480, r3
    jsr @r3
    nop
    mov #0x1, r2
    mov.l .L_result_answer_06028484, r3
    mov r11, r4
    mov.b r2, @r3
    lds.l @r15+, pr
    mov.l .L_pool_06028488, r2
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_060283D0:
    mov.b @r4, r2
    tst r2, r2
    bf .L_060283F2
    mov.l .L_continue_task_0602848C, r4
    mov.l .L_start_task_06028490, r3
    jsr @r3
    nop
    mov r11, r4
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l .L_pool_06028488, r2
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_060283F2:
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
