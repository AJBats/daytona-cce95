/* next_program: CCE's 0601927A-06019475
 * Picks the program to run next from the one that ended (program_number) and what it returned (r4),
 * loads its sounds and the program itself to 06028000. 1 BKUP, 2 RACE as the attract, 3 SLCT, 4
 * RACE, 5 NAME, 6 RESULT2P, 7 ENDING, 8 TEST. */
    .global next_program
next_program:
    mov #0x3, r5
    mov.l .L_xband_on_060193BC, r1
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov #0x1, r13
    mov.l r12, @-r15
    mov #0x0, r12
    mov.l .L_not_loading_060193B4, r3
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    mov #0x4, r9
    mov.l .L_is_replay_060193A4, r10
    sts.l pr, @-r15
    mov.b r12, @r3
    mov.l .L_program_number_0601939C, r2
    mov.l .L_replay_kind_060193B8, r6
    mov.w @r2, r14
    exts.w r14, r0
    cmp/eq #0x0, r0
    bt/s .L_0601930A
    mov.b @r1, r7
    cmp/eq #0x1, r0
    bt .L_060192CC
    cmp/eq #0x2, r0
    bt .L_060192DA
    cmp/eq #0x3, r0
    bt .L_060192EC
    cmp/eq #0x4, r0
    bt .L_06019340
    cmp/eq #0x5, r0
    bt .L_06019320
    cmp/eq #0x6, r0
    bt .L_06019366
    cmp/eq #0x7, r0
    bf .L_060192C8
    bra .L_060193C4
    nop
.L_060192C8:
    bra .L_060193C6
    nop
.L_060192CC:
    extu.b r7, r7
    tst r7, r7
    bf .L_060192D6
    bra .L_060193C6
    mov #0x2, r14
.L_060192D6:
    bra .L_060193C6
    mov r5, r14
.L_060192DA:
    mov r4, r0
    cmp/eq #0x1, r0
    bt .L_0601930A
    cmp/eq #0x2, r0
    bt .L_060192E8
    bra .L_060193C6
    nop
.L_060192E8:
    bra .L_060193C6
    mov r5, r14
.L_060192EC:
    mov r4, r0
    cmp/eq #0x1, r0
    bt .L_06019302
    cmp/eq #0x2, r0
    bt .L_0601930A
    cmp/eq #0x3, r0
    bt .L_0601930E
    cmp/eq #0x4, r0
    bt .L_06019316
    bra .L_060193C6
    nop
.L_06019302:
    mov r9, r14
    mov.b r12, @r10
    bra .L_060193C6
    mov.b r12, @r6
.L_0601930A:
    bra .L_060193C6
    mov r13, r14
.L_0601930E:
    mov r9, r14
    mov.b r13, @r10
    bra .L_060193C6
    mov.b r13, @r6
.L_06019316:
    mov r9, r14
    mov.b r13, @r10
    mov #0x2, r3
    bra .L_060193C6
    mov.b r3, @r6
.L_06019320:
    mov r4, r0
    cmp/eq #0x1, r0
    bt .L_06019392
    cmp/eq #0x2, r0
    bt .L_06019332
    cmp/eq #0x3, r0
    bt .L_06019338
    bra .L_060193C6
    nop
.L_06019332:
    mov r9, r14
    bra .L_0601933C
    mov.b r13, @r10
.L_06019338:
    mov.b r12, @r10
    mov r9, r14
.L_0601933C:
    bra .L_060193C6
    mov.b r12, @r6
.L_06019340:
    mov r4, r0
    cmp/eq #0x1, r0
    bt .L_060193C4
    cmp/eq #0x2, r0
    bt .L_0601935A
    cmp/eq #0x3, r0
    bt .L_06019392
    cmp/eq #0x4, r0
    bt .L_0601935E
    cmp/eq #0x5, r0
    bt .L_06019362
    bra .L_060193C6
    nop
.L_0601935A:
    bra .L_060193C6
    mov #0x6, r14
.L_0601935E:
    bra .L_060193C6
    mov #0x7, r14
.L_06019362:
    bra .L_060193C6
    mov r13, r14
.L_06019366:
    extu.b r7, r7
    tst r7, r7
    bt .L_06019384
    mov r4, r0
    cmp/eq #0x1, r0
    bt .L_06019392
    cmp/eq #0x2, r0
    bt .L_0601937A
    bra .L_060193C6
    nop
.L_0601937A:
    mov.l .L_xband_exit_060193C0, r3
    jsr @r3
    nop
    bra .L_060193C6
    nop
.L_06019384:
    mov r4, r0
    cmp/eq #0x1, r0
    bt .L_06019392
    cmp/eq #0x2, r0
    bt .L_06019396
    bra .L_060193C6
    nop
.L_06019392:
    bra .L_060193C6
    mov r5, r14
.L_06019396:
    bra .L_060193C6
    mov r13, r14
    .2byte 0xFFFF
    .balign 4
.L_program_number_0601939C:
    .4byte program_number
.L_attract_number_060193A0:
    .4byte attract_number
.L_is_replay_060193A4:
    .4byte is_replay
.L_reset_leaves_game_060193A8:
    .4byte reset_leaves_game
.L_menu_start_over_060193AC:
    .4byte menu_start_over
.L_race_was_left_060193B0:
    .4byte race_was_left
.L_not_loading_060193B4:
    .4byte not_loading
.L_replay_kind_060193B8:
    .4byte replay_kind
.L_xband_on_060193BC:
    .4byte xband_on
.L_xband_exit_060193C0:
    .4byte xband_exit
.L_060193C4:
    mov #0x5, r14
.L_060193C6:
    mov.l .L_program_number_06019494, r2
    mov.l .L_is_attract_06019498, r5
    mov.w r14, @r2
    mov.l .L_load_sounds_0601949C, r8
    mov.l .L_pool_060194A0, r11
    mov.l .L_load_file_060194A4, r14
    mov.w @r2, r0
    cmp/eq #0x1, r0
    bt .L_060193F8
    cmp/eq #0x2, r0
    bt .L_06019404
    cmp/eq #0x3, r0
    bt .L_0601941E
    cmp/eq #0x4, r0
    bt .L_0601942E
    cmp/eq #0x5, r0
    bt .L_06019436
    cmp/eq #0x6, r0
    bt .L_06019448
    cmp/eq #0x7, r0
    bt .L_06019452
    cmp/eq #0x8, r0
    bt .L_06019458
    bra .L_06019460
    nop
.L_060193F8:
    mov.l .L_bkup_bin_name_060194A8, r4
    jsr @r14
    mov r11, r5
    mov.l .L_reset_leaves_game_060194AC, r3
    bra .L_06019460
    mov.b r13, @r3
.L_06019404:
    mov.l .L_attract_number_060194B0, r4
    mov.b @r4, r3
    add #0x1, r3
    mov.b r3, @r5
    mov.b @r4, r1
    add #0x1, r1
    mov.b r1, @r4
    mov.b @r4, r3
    cmp/gt r9, r3
    bf .L_0601941A
    mov.b r12, @r4
.L_0601941A:
    /* == Ultimate: attract_random == */
    bsr pick_attract
    nop
    bra .L_06019430
    nop
.L_0601941E:
    mov.l .L_reset_leaves_game_060194AC, r1
    mov.b r13, @r1
    mov.b r12, @r10
    jsr @r8
    mov #0x2, r4
    mov.l .L_slct_bin_name_060194B4, r4
    bra .L_0601945C
    mov r11, r5
.L_0601942E:
    mov.b r12, @r5
.L_06019430:
    mov.l .L_race_bin_name_060194B8, r4
    bra .L_0601945C
    mov r11, r5
.L_06019436:
    jsr @r8
    mov #0x8, r4
    mov.l .L_pool_060194BC, r5
    mov.l .L_named_bin_name_060194C0, r4
    jsr @r14
    nop
    mov.l .L_name_bin_name_060194C4, r4
    bra .L_0601945C
    mov r11, r5
.L_06019448:
    jsr @r8
    mov #0x7, r4
    mov.l .L_result2p_bin_name_060194C8, r4
    bra .L_0601945C
    mov r11, r5
.L_06019452:
    mov.l .L_ending_bin_name_060194CC, r4
    bra .L_0601945C
    mov r11, r5
.L_06019458:
    mov.l .L_test_bin_name_060194D0, r4
    mov r11, r5
.L_0601945C:
    jsr @r14
    nop
.L_06019460:
    mov.l .L_not_loading_060194D4, r3
    mov.b r13, @r3
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
