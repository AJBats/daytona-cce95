/* race_records_setup: CCE's 0602B22C-0602B6D3
 * Sets up a race's clock, laps, the players' times and the best times to compare with. */
    .global race_records_setup
race_records_setup:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l macl, @-r15
    mov.l .L_pool_0602B2FC, r5
    add #-0x8, r15
    mov.l .L_pool_0602B300, r3
    mov.b @r3, r0
    tst r0, r0
    bt/s .L_0602B24E
    mov #0x0, r4
    mov r4, r0
    mov.b r0, @(1, r5)
.L_0602B24E:
    mov.l .L_RACE_CLOCK_0602B304, r6
    mov.l .L_pool_0602B308, r10
    mov.l .L_COURSE_0602B30C, r13
    mov.b @r10, r3
    tst r3, r3
    bf .L_0602B284
    mov #0x1E, r3
    mov.b @r5, r2
    muls.w r3, r2
    mov.l .L_pool_0602B310, r1
    sts macl, r0
    mov.b @r1, r2
    /* == Ultimate: arcade_ai == */
    mov #3, r3  /* DIFFICULTY : ARCADE has normal's time */
    cmp/eq r3, r2
    bf .L_arcade_skill_time
    mov #1, r2
.L_arcade_skill_time:
    /* CCE's again */
    exts.b r0, r0
    mov r2, r1
    shll2 r2
    add r1, r2
    shll r2
    mov.l .L_pool_0602B314, r1
    exts.b r2, r2
    add r1, r0
    add r2, r0
    mov.b @r13, r2
    extu.b r2, r2
    shll r2
    mov.w @(r0, r2), r0
    bra .L_0602B288
    mov.w r0, @r6
.L_0602B284:
    mov.w .L_wpool_0602B2FA, r3
    mov.w r3, @r6
.L_0602B288:
    mov.l .L_pool_0602B318, r2
    mov.b r4, @r2
    mov.l .L_pool_0602B31C, r3
    mov.b r4, @r3
    mov.l .L_pool_0602B320, r1
    mov.b r4, @r1
    mov.l .L_pool_0602B324, r2
    mov.b r4, @r2
    mov.l .L_pool_0602B328, r7
    mov.b @r10, r0
    cmp/eq #0x1, r0
    bf/s .L_0602B2AA
    mov r0, r6
    mov.l .L_pool_0602B32C, r0
    mov.b @r0, r0
    cmp/eq #0x1, r0
    bt .L_0602B2C6
.L_0602B2AA:
    mov r6, r0
    cmp/eq #0x2, r0
    bf .L_0602B2B8
    mov.l .L_pool_0602B330, r0
    mov.b @r0, r0
    cmp/eq #0x2, r0
    bt .L_0602B2C6
.L_0602B2B8:
    mov r6, r0
    cmp/eq #0x3, r0
    bf .L_0602B2CC
    mov.l .L_pool_0602B330, r0
    mov.b @r0, r0
    cmp/eq #0x2, r0
    bf .L_0602B2CC
.L_0602B2C6:
    mov #0x1, r2
    bra .L_0602B2CE
    mov.b r2, @r7
.L_0602B2CC:
    mov.b r4, @r7
.L_0602B2CE:
    mov r5, r14
    mov.b @r10, r0
    cmp/eq #0x0, r0
    bt/s .L_0602B2EC
    add #0x2, r14
    cmp/eq #0x1, r0
    bt .L_0602B2F0
    cmp/eq #0x2, r0
    bt .L_0602B2F4
    cmp/eq #0x3, r0
    bt .L_0602B2F4
    cmp/eq #0x4, r0
    bt .L_0602B334
    bra .L_0602B336
    nop
.L_0602B2EC:
    bra .L_0602B336
    mov.b @r5, r6
.L_0602B2F0:
    bra .L_0602B336
    mov #0x3, r6
.L_0602B2F4:
    mov.b @r14, r6
    bra .L_0602B336
    add #0x4, r6
.L_wpool_0602B2FA:
    .2byte 0x014D
    .balign 4
.L_pool_0602B2FC:
    .4byte SHARED_ARCADE_TYPE
.L_pool_0602B300:
    .4byte main_replay_kind
.L_RACE_CLOCK_0602B304:
    .4byte RACE_CLOCK
.L_pool_0602B308:
    .4byte SHARED_MODE
.L_COURSE_0602B30C:
    .4byte COURSE
.L_pool_0602B310:
    .4byte SHARED_SKILL
.L_pool_0602B314:
    .4byte DAT_0604EF4E
.L_pool_0602B318:
    .4byte CLOCK_TICKS
.L_pool_0602B31C:
    .4byte BLOCK_SECONDS
.L_pool_0602B320:
    .4byte BEST_LAP_DONE
.L_pool_0602B324:
    .4byte SECTION_SIGN_TICKS
.L_pool_0602B328:
    .4byte RACE_HAS_NO_END
.L_pool_0602B32C:
    .4byte SHARED_TIME_ATTACK_TYPE
.L_pool_0602B330:
    .4byte SHARED_TWO_PLAYER_TYPE
.L_0602B334:
    mov #0x6, r6
.L_0602B336:
    mov r6, r0
    mov.b @r13, r2
    mov r6, r3
    shll2 r0
    add r3, r0
    mov.l .L_pool_0602B448, r3
    exts.b r0, r0
    extu.b r2, r2
    add r0, r3
    add r3, r2
    mov.b @r2, r1
    mov.l .L_RACE_LAPS_0602B44C, r3
    extu.b r1, r1
    mov.w r1, @r3
    mov.b @r7, r0
    tst r0, r0
    bt/s .L_0602B360
    mov r4, r8
    mov.l .L_pool_0602B450, r2
    mov.l .L_RACE_LAPS_0602B44C, r0
    mov.w r2, @r0
.L_0602B360:
    mov.l .L_PLAYER_RECORDS_0602B454, r12
    mov #0xF, r11
    mov #0x4, r7
.L_0602B366:
    mov r12, r5
    mov r4, r0
    mov r0, r14
    mov.b r0, @(12, r5)
    mov r0, r6
    mov.l r0, @(16, r5)
    mov.l r0, @(20, r5)
    mov.l r0, @(24, r5)
    mov.l r0, @(28, r5)
    mov.l r0, @(32, r5)
    mov.l r0, @(36, r5)
    mov.b r0, @(4, r5)
    mov.b r0, @(3, r5)
    mov.b r0, @(2, r5)
    mov.b r0, @(1, r5)
    mov.b r0, @r5
    mov.w r0, @(8, r5)
    mov.b r0, @(5, r5)
    mov.b r0, @(6, r5)
.L_0602B38C:
    mov r6, r9
    mov r5, r3
    add #0x28, r3
    add r6, r3
    mov r5, r2
    add #0x38, r2
    add r9, r2
    add #0x4, r6
    mov.l r4, @r2
    add #0x2, r14
    mov.l r4, @r3
    mov r6, r9
    mov r5, r3
    add #0x28, r3
    add r6, r3
    mov r5, r2
    add #0x38, r2
    add r9, r2
    mov.l r4, @r2
    mov.l r4, @r3
    extu.w r14, r3
    cmp/ge r7, r3
    bf/s .L_0602B38C
    add #0x4, r6
    mov r4, r14
    mov r4, r6
.L_0602B3C0:
    mov r5, r3
    add #0x48, r3
    add r6, r3
    add #0x4, r6
    mov.l r4, @r3
    mov r5, r2
    add #0x48, r2
    add r6, r2
    mov.l r4, @r2
    add #0x4, r6
    mov r5, r3
    add #0x48, r3
    add r6, r3
    add #0x3, r14
    mov.l r4, @r3
    extu.w r14, r2
    cmp/ge r11, r2
    bf/s .L_0602B3C0
    add #0x4, r6
    add #0x1, r8
    mov.w .L_wpool_0602B444, r2
    mov #0x2, r1
    extu.w r8, r3
    cmp/ge r1, r3
    bf/s .L_0602B366
    add r2, r12
    mov.l .L_pool_0602B458, r6
    mov.l .L_pool_0602B45C, r5
    mov.b @r10, r0
    cmp/eq #0x0, r0
    bt .L_0602B412
    cmp/eq #0x1, r0
    bt .L_0602B412
    cmp/eq #0x2, r0
    bt .L_0602B480
    cmp/eq #0x3, r0
    bt .L_0602B480
    cmp/eq #0x4, r0
    bt .L_0602B480
    bra .L_0602B484
    nop
.L_0602B412:
    mov.l .L_pool_0602B460, r3
    mov.b @r3, r1
    tst r1, r1
    bt .L_0602B47A
    mov.b @r10, r2
    mov.l .L_pool_0602B464, r0
    mov.l r2, @r15
    mov.b @(r0, r2), r3
    mov.b r3, @r5
    mov.l .L_pool_0602B468, r3
    mov.l @r15, r2
    add r3, r2
    mov.b @r2, r1
    mov.b r1, @r6
    mov.b @r10, r0
    cmp/eq #0x1, r0
    bf .L_0602B474
    mov.l .L_pool_0602B46C, r2
    mov.b @r2, r1
    tst r1, r1
    bf .L_0602B474
    mov.l .L_pool_0602B470, r0
    mov #0x1, r3
    bra .L_0602B484
    mov.b r3, @r0
.L_wpool_0602B444:
    .2byte 0x0084
.L_wpool_0602B446:
    .2byte 0xFFFF
    .balign 4
.L_pool_0602B448:
    .4byte DAT_0604EF2B
.L_RACE_LAPS_0602B44C:
    .4byte RACE_LAPS
.L_pool_0602B450:
    .4byte 0x0000FFFF
.L_PLAYER_RECORDS_0602B454:
    .4byte PLAYER_RECORDS
.L_pool_0602B458:
    .4byte TIME_DIFFERENCE_SHOWN
.L_pool_0602B45C:
    .4byte SECTION_TIMES_SHOWN
.L_pool_0602B460:
    .4byte HUD_ON
.L_pool_0602B464:
    .4byte SHARED_SECTIONS_SHOWN
.L_pool_0602B468:
    .4byte SHARED_DIFFERENCES
.L_pool_0602B46C:
    .4byte RACE_HAS_NO_END
.L_pool_0602B470:
    .4byte SECTION_TIMES_KEPT
.L_0602B474:
    mov.l .L_pool_0602B64C, r1
    bra .L_0602B484
    mov.b r4, @r1
.L_0602B47A:
    mov.b r4, @r5
    bra .L_0602B484
    mov.b r4, @r6
.L_0602B480:
    mov.b r4, @r5
    mov.b r4, @r6
.L_0602B484:
    mov.l r4, @r15
    mov r4, r9
    mov.l .L_pool_0602B650, r3
    mov.l r3, @(4, r15)
.L_0602B48C:
    mov.l .L_pool_0602B654, r0
    extu.w r9, r14
    mov.l @r15, r2
    mov r4, r12
    mov.l .L_pool_0602B658, r5
    shll2 r14
    mov.l .L_pool_0602B65C, r6
    mov.l @(r0, r14), r3
    add r3, r2
    mov.l r2, @r15
    mov.l @(4, r15), r3
    add r14, r3
    mov.l r2, @r3
.L_0602B4A6:
    mov r14, r0
    mov.l r4, @(r0, r6)
    extu.w r9, r8
    mov r8, r0
    add #0x10, r6
    mov.b r4, @(r0, r5)
    add #0x3, r12
    add #0x4, r5
    mov r14, r0
    mov.l r4, @(r0, r6)
    extu.w r12, r3
    mov r8, r0
    add #0x10, r6
    mov.b r4, @(r0, r5)
    cmp/ge r11, r3
    add #0x4, r5
    mov r14, r0
    mov.l r4, @(r0, r6)
    add r5, r8
    mov.b r4, @r8
    add #0x4, r5
    bf/s .L_0602B4A6
    add #0x10, r6
    mov.l .L_pool_0602B660, r0
    add #0x1, r9
    mov.l .L_pool_0602B664, r3
    extu.w r9, r2
    mov.l r3, @(r0, r14)
    cmp/ge r7, r2
    bf .L_0602B48C
    mov.l @r15, r2
    mov.l .L_pool_0602B668, r3
    mov.l r2, @r3
    mov.l .L_pool_0602B64C, r2
    mov.b @r2, r1
    tst r1, r1
    bt .L_0602B588
    mov.b @r13, r5
    extu.b r5, r5
    mov.b @r13, r0
    mov r5, r1
    shll2 r5
    shll r5
    add r1, r5
    shll2 r5
    shll r5
    extu.b r0, r0
    mov r0, r1
    shll r0
    add r1, r0
    shll8 r0
    mov.l .L_pool_0602B66C, r1
    shll2 r0
    shll2 r0
    mov.l @(r0, r1), r0
    tst r0, r0
    bf/s .L_0602B522
    exts.w r5, r5
    mov.l .L_pool_0602B670, r0
    mov.b @r0, r3
    tst r3, r3
    bt .L_0602B544
.L_0602B522:
    mov.l .L_pool_0602B674, r3
    mov.b @r3, r0
    cmp/eq #0x6, r0
    bt .L_0602B544
    mov.l .L_pool_0602B670, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_0602B53E
    mov.b @r13, r6
    mov.l .L_pool_0602B678, r0
    extu.b r6, r6
    shll2 r6
    bra .L_0602B548
    mov.l @(r0, r6), r6
.L_0602B53E:
    mov.l .L_pool_0602B67C, r6
    bra .L_0602B548
    add r5, r6
.L_0602B544:
    mov.l .L_pool_0602B680, r6
    add r5, r6
.L_0602B548:
    mov.l .L_pool_0602B650, r14
    mov.l .L_pool_0602B684, r9
    bra .L_0602B57C
    mov r4, r12
.L_0602B550:
    mov r4, r5
    bra .L_0602B560
    mov r14, r11
.L_0602B556:
    extu.w r5, r0
    mov.l @r6+, r3
    shll2 r0
    mov.l r3, @(r0, r11)
    add #0x1, r5
.L_0602B560:
    mov.b @r13, r3
    extu.w r5, r2
    mov r3, r1
    shll2 r3
    shll r3
    sub r1, r3
    exts.b r3, r3
    add r9, r3
    mov.b @r3, r0
    extu.b r0, r0
    cmp/ge r0, r2
    bf .L_0602B556
    add #0x1, r12
    add #0x10, r14
.L_0602B57C:
    mov.l .L_RACE_LAPS_0602B688, r1
    extu.w r12, r2
    mov.w @r1, r3
    extu.w r3, r3
    cmp/gt r3, r2
    bf .L_0602B550
.L_0602B588:
    mov.l .L_pool_0602B68C, r2
    mov r4, r6
    mov.l .L_pool_0602B694, r5
    mov.l @(8, r2), r3
    mov.l .L_pool_0602B690, r1
    mov.l r3, @r1
.L_0602B594:
    mov.b r4, @r5
    add #0x2, r6
    add #0x1, r5
    extu.w r6, r3
    mov.b r4, @r5
    cmp/ge r7, r3
    bf/s .L_0602B594
    add #0x1, r5
    mov.l .L_pool_0602B698, r3
    mov #-0x1, r1
    mov.l .L_pool_0602B6A0, r0
    mov.l r4, @r3
    mov.l .L_pool_0602B69C, r2
    mov.b r4, @r2
    mov.b r1, @r0
    mov.b @r13, r3
    tst r3, r3
    bf .L_0602B5DA
    mov.l .L_pool_0602B6A4, r3
    mov.b @r3, r1
    tst r1, r1
    bt .L_0602B5DA
    mov.l .L_pool_0602B6A8, r5
    mov.l .L_pool_0602B6A4, r3
    mov.b @r3, r2
    cmp/pl r2
    bf/s .L_0602B5D4
    mov r5, r6
    mov #0x1, r1
    mov.b r1, @r6
    bra .L_0602B5D8
    mov r4, r0
.L_0602B5D4:
    mov.b r4, @r6
    mov #0x1, r0
.L_0602B5D8:
    mov.b r0, @(1, r5)
.L_0602B5DA:
    mov.l .L_PLAYER_RECORDS_0602B6AC, r3
    mov.l .L_PLAYER_RECORD_0602B6B0, r2
    mov.l r3, @r2
    mov.l .L_pool_0602B6B4, r1
    mov.b r4, @r1
    mov.l .L_pool_0602B6B8, r3
    mov.b r4, @r3
    mov.l .L_pool_0602B6BC, r2
    mov.b r4, @r2
    mov.l .L_pool_0602B6C0, r5
    mov.b @r10, r0
    cmp/eq #0x0, r0
    bt .L_0602B608
    cmp/eq #0x1, r0
    bt .L_0602B614
    cmp/eq #0x2, r0
    bt .L_0602B614
    cmp/eq #0x3, r0
    bt .L_0602B618
    cmp/eq #0x4, r0
    bt .L_0602B614
    bra .L_0602B62E
    nop
.L_0602B608:
    mov.b @r13, r1
    extu.b r1, r1
    mov.l .L_pool_0602B6C4, r0
    mov.b @(r0, r1), r3
    bra .L_0602B62E
    mov.b r3, @r5
.L_0602B614:
    bra .L_0602B62E
    mov.b r4, @r5
.L_0602B618:
    mov.l .L_pool_0602B6C8, r0
    mov.b @r0, r1
    tst r1, r1
    bt .L_0602B62C
    mov.b @r13, r3
    extu.b r3, r3
    mov.l .L_pool_0602B6CC, r0
    mov.b @(r0, r3), r1
    bra .L_0602B62E
    mov.b r1, @r5
.L_0602B62C:
    mov.b r4, @r5
.L_0602B62E:
    mov r4, r0
    mov.l .L_pool_0602B6D0, r5
    mov.b r0, @(1, r5)
    mov.b r0, @r5
    add #0x8, r15
    lds.l @r15+, macl
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0602B64A:
    .2byte 0xFFFF
    .balign 4
.L_pool_0602B64C:
    .4byte SECTION_TIMES_KEPT
.L_pool_0602B650:
    .4byte SECTION_TIMES_TO_BEAT
.L_pool_0602B654:
    .4byte SHARED_TOP_LAP + 0x8
.L_pool_0602B658:
    .4byte SECTION_PASSED
.L_pool_0602B65C:
    .4byte RACE_SECTION_TIMES
.L_pool_0602B660:
    .4byte SHARED_RACE_SECTIONS
.L_pool_0602B664:
    .4byte 0x7FFFFFFF
.L_pool_0602B668:
    .4byte BEST_LAP_TIME
.L_pool_0602B66C:
    .4byte STORED_GHOSTS
.L_pool_0602B670:
    .4byte SHARED_DISC_GHOST
.L_pool_0602B674:
    .4byte SHARED_GHOST_CAR
.L_pool_0602B678:
    .4byte DAT_0604D158
.L_pool_0602B67C:
    .4byte SHARED_GHOST_SECTIONS
.L_pool_0602B680:
    .4byte SHARED_LAST_SECTIONS
.L_pool_0602B684:
    .4byte DAT_0604EF08
.L_RACE_LAPS_0602B688:
    .4byte RACE_LAPS
.L_pool_0602B68C:
    .4byte SHARED_TOP_RECORDS
.L_pool_0602B690:
    .4byte RECORD_TIME
.L_pool_0602B694:
    .4byte TIME_LEAD_PASSED
.L_pool_0602B698:
    .4byte TIME_LEAD_LEFT
.L_pool_0602B69C:
    .4byte TIME_LEAD_TICKS
.L_pool_0602B6A0:
    .4byte TIME_LEAD_SECTION
.L_pool_0602B6A4:
    .4byte SHARED_HANDICAP
.L_pool_0602B6A8:
    .4byte HANDICAP_LEFT
.L_PLAYER_RECORDS_0602B6AC:
    .4byte PLAYER_RECORDS
.L_PLAYER_RECORD_0602B6B0:
    .4byte PLAYER_RECORD
.L_pool_0602B6B4:
    .4byte WIN_PICTURE
.L_pool_0602B6B8:
    .4byte WENT_BACK
.L_pool_0602B6BC:
    .4byte FIRST_VOICE_DONE
.L_pool_0602B6C0:
    .4byte RIVALS_FOR_PLACE
.L_pool_0602B6C4:
    .4byte DAT_0604EFA8
.L_pool_0602B6C8:
    .4byte RIVALS_ON
.L_pool_0602B6CC:
    .4byte DAT_0604EFAD
.L_pool_0602B6D0:
    .4byte LAP_TIME_HELD
