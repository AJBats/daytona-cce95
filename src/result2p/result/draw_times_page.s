/* draw_times_page: CCE's 06028764-0602895B
 * Draws the times page: both players' laps (dashes for one not driven), the winner's and loser's
 * words, and the total time. */
    .global draw_times_page
draw_times_page:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x0, r13
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov #0x1A, r8
    mov.l .L_pool_060287EC, r11
    sts.l macl, @-r15
    mov.w .L_wpool_060287D8, r12
    add #-0xC, r15
.L_06028780:
    mov.l .L_pool_060287F0, r2
    mov #0x3C, r1
    muls.w r1, r13
    mov #0x2D, r4
    mov #0x0, r14
    mov r13, r3
    shll r3
    add r2, r3
    mov.l r3, @(8, r15)
    sts macl, r1
    mov.l .L_lap_times_060287F4, r3
    exts.b r1, r1
    mulu.w r4, r13
    add r1, r3
    mov.l r3, @(4, r15)
    sts macl, r4
    mov r4, r9
    add #0xA, r4
    mov.b r4, @r15
    bra .L_06028820
    add #0xF, r9
.L_060287AA:
    mov r14, r10
    mov.l @(8, r15), r2
    mov r14, r3
    shll r10
    add r3, r10
    mov.w @r2, r3
    extu.w r3, r3
    cmp/ge r3, r14
    bt .L_060287FC
    mov.l r12, @-r15
    mov r11, r7
    mov.l .L_draw_time_060287F8, r2
    mov r10, r6
    mov.l @(8, r15), r3
    mov r9, r5
    mov r14, r4
    shll2 r4
    add r3, r4
    jsr @r2
    mov.l @r4, r4
    bra .L_0602880A
    nop
.L_wpool_060287D6:
    .2byte 0x0600
.L_wpool_060287D8:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_pool_060287DC:
    .4byte main_play_sound
.L_pool_060287E0:
    .4byte main_pads
.L_pool_060287E4:
    .4byte SHARED_LINK_PLAYER
.L_time_left_060287E8:
    .4byte time_left
.L_pool_060287EC:
    .4byte 0x00020000
.L_pool_060287F0:
    .4byte SHARED_LAPS_DONE
.L_lap_times_060287F4:
    .4byte lap_times
.L_draw_time_060287F8:
    .4byte draw_time
.L_060287FC:
    mov.l r12, @-r15
    mov r11, r7
    mov.l .L_no_time_text_060288C8, r4
    mov r10, r6
    mov.l .L_draw_text_060288CC, r2
    jsr @r2
    mov r9, r5
.L_0602880A:
    mov r11, r7
    mov.l .L_draw_number_060288D0, r3
    mov r10, r6
    mov.l r12, @-r15
    mov r14, r4
    mov.b @(8, r15), r0
    mov r0, r5
    jsr @r3
    add #0x1, r4
    add #0x8, r15
    add #0x1, r14
.L_06028820:
    mov.l .L_pool_060288D4, r3
    mov.w @r3, r2
    extu.w r2, r2
    cmp/gt r2, r14
    bf .L_060287AA
    mov.l .L_pool_060288D8, r3
    mov.b @r3, r14
    extu.b r14, r14
    cmp/eq r13, r14
    bf .L_0602883A
    mov.w .L_wpool_060288C2, r1
    bra .L_0602883E
    mov.l r1, @-r15
.L_0602883A:
    mov.w .L_wpool_060288C4, r2
    mov.l r2, @-r15
.L_0602883E:
    mov #0x6, r3
    mov.l .L_pool_060288DC, r1
    mov #0x2E, r2
    mov.l r1, @-r15
    mov r13, r0
    mov.l r3, @-r15
    mov r8, r7
    mov.l r8, @-r15
    mov r13, r3
    mov.l r2, @-r15
    mov #0x0, r6
    shll2 r3
    shll r3
    add r0, r3
    shll2 r3
    add #0xD, r3
    cmp/eq r13, r14
    mov.l r3, @-r15
    mov.l .L_pool_060288E0, r3
    mov.l r3, @-r15
    bf/s .L_06028870
    mov r6, r5
    mov.l .L_DAT_060327EE_060288E4, r4
    bra .L_06028872
    nop
.L_06028870:
    mov.l .L_DAT_06032926_060288E8, r4
.L_06028872:
    mov.l .L_put_box_060288EC, r2
    jsr @r2
    nop
    add #0x1, r13
    mov #0x2, r3
    cmp/ge r3, r13
    bt/s .L_06028886
    add #0x1C, r15
    bra .L_06028780
    nop
.L_06028886:
    mov.l .L_pool_060288F0, r2
    mov.b @r2, r0
    cmp/eq #0x4, r0
    bf/s .L_06028894
    mov #0x4, r13
    bra .L_06028896
    mov #0x1E, r14
.L_06028894:
    mov r8, r14
.L_06028896:
    mov #0x3, r1
    mov.w .L_wpool_060288C6, r3
    mov r13, r7
    mov.l .L_pool_060288F4, r2
    mov #0x0, r6
    mov.l r3, @-r15
    mov #0x24, r3
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l r13, @-r15
    mov.l r14, @-r15
    mov.l r3, @-r15
    mov.l .L_pool_060288E0, r2
    mov.l .L_pool_060288D8, r3
    mov.l r2, @-r15
    mov.b @r3, r4
    tst r4, r4
    bf/s .L_060288FC
    mov r6, r5
    mov.l .L_player_1_map_060288F8, r4
    bra .L_060288FE
    nop
.L_wpool_060288C2:
    .2byte 0x0110
.L_wpool_060288C4:
    .2byte 0x0120
.L_wpool_060288C6:
    .2byte 0x0130
    .balign 4
.L_no_time_text_060288C8:
    .4byte no_time_text
.L_draw_text_060288CC:
    .4byte draw_text
.L_draw_number_060288D0:
    .4byte draw_number
.L_pool_060288D4:
    .4byte SHARED_RACE_LAPS
.L_pool_060288D8:
    .4byte SHARED_PLAYER_AHEAD
.L_pool_060288DC:
    .4byte 0x00011480
.L_pool_060288E0:
    .4byte PAGES_NBG2
.L_DAT_060327EE_060288E4:
    .4byte DAT_060327EE
.L_DAT_06032926_060288E8:
    .4byte DAT_06032926
.L_put_box_060288EC:
    .4byte put_box
.L_pool_060288F0:
    .4byte SHARED_MODE
.L_pool_060288F4:
    .4byte 0x00013640
.L_player_1_map_060288F8:
    .4byte player_1_map
.L_060288FC:
    mov.l .L_player_2_map_06028A08, r4
.L_060288FE:
    mov.l .L_put_box_06028A0C, r2
    jsr @r2
    nop
    mov.w .L_wpool_06028A04, r3
    mov #0x3, r1
    mov.l .L_DAT_06032758_06028A18, r4
    mov #0xD, r7
    mov.l .L_pool_06028A10, r2
    mov #0x0, r6
    mov.l r3, @-r15
    mov #0xD, r3
    mov.l r2, @-r15
    mov #0x28, r2
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l r14, @-r15
    mov.l r2, @-r15
    mov.l .L_pool_06028A14, r3
    mov.l r3, @-r15
    mov.l .L_put_box_06028A0C, r2
    jsr @r2
    mov r6, r5
    mov r14, r6
    mov.l .L_pool_06028A20, r3
    mov #0x24, r5
    mov.l .L_pool_06028A24, r0
    add #0x3, r6
    mov.l .L_draw_time_06028A28, r2
    mov.l r12, @-r15
    mov.l .L_pool_06028A1C, r7
    mov.b @r3, r4
    extu.b r4, r4
    mul.l r13, r4
    sts macl, r4
    jsr @r2
    mov.l @(r0, r4), r4
    add #0x48, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
