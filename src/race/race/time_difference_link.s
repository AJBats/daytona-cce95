/* time_difference_link: CCE's 0602C59A-0602C6C7
 * time_difference to the other player's time, on linked consoles. */
    .global time_difference_link
time_difference_link:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0602C638, r3
    add #-0x4, r15
    mov.b @r3, r1
    tst r1, r1
    bt .L_0602C5AE
    bra .L_0602C6BE
    nop
.L_0602C5AE:
    mov.l .L_pool_0602C63C, r0
    mov.b @r0, r0
    cmp/eq #0x2, r0
    bf .L_0602C5BA
    bra .L_0602C6BE
    nop
.L_0602C5BA:
    mov.l .L_CURRENT_PLAYER_0602C628, r2
    mov.l .L_pool_0602C640, r0
    mov.b @r2, r1
    extu.b r1, r1
    mov.b @(r0, r1), r3
    extu.b r3, r3
    tst r3, r3
    bf .L_0602C6BE
    mov #0x1, r14
    mov.l .L_PLAYER_RECORD_0602C644, r3
    extu.b r4, r13
    mov.l .L_pool_0602C648, r6
    extu.b r4, r7
    mov.l .L_pool_0602C64C, r2
    mov.l @r3, r5
    mov.w @(8, r5), r0
    extu.w r0, r0
    shll2 r0
    add r0, r2
    add r13, r2
    mov.b @r2, r1
    tst r1, r1
    bf/s .L_0602C650
    shll2 r7
    mov.w @(8, r5), r0
    mov.l @(28, r5), r2
    extu.w r0, r0
    shll2 r0
    shll2 r0
    add r0, r6
    add r7, r6
    mov.l r2, @r6
    mov.l @r3, r0
    mov.l .L_pool_0602C64C, r2
    mov.w @(8, r0), r0
    extu.w r0, r0
    shll2 r0
    add r0, r2
    add r2, r13
    bra .L_0602C6BE
    mov.b r14, @r13
.L_wpool_0602C60C:
    .2byte 0x008C
.L_wpool_0602C60E:
    .2byte 0xFFFF
    .balign 4
.L_PLAYER_RECORDS_0602C610:
    .4byte PLAYER_RECORDS
.L_RACE_LAPS_0602C614:
    .4byte RACE_LAPS
.L_pool_0602C618:
    .4byte TIME_DIFFERENCE_AHEAD
.L_pool_0602C61C:
    .4byte SECTION_SOUND
.L_pool_0602C620:
    .4byte TIME_DIFFERENCE
.L_pool_0602C624:
    .4byte 0x80000000
.L_CURRENT_PLAYER_0602C628:
    .4byte CURRENT_PLAYER
.L_time_difference_task_0602C62C:
    .4byte time_difference_task
.L_pool_0602C630:
    .4byte main_task_add
.L_time_difference_task_setup_0602C634:
    .4byte time_difference_task_setup
.L_pool_0602C638:
    .4byte WENT_BACK
.L_pool_0602C63C:
    .4byte SHARED_TWO_PLAYER_TYPE
.L_pool_0602C640:
    .4byte HANDICAP_LEFT
.L_PLAYER_RECORD_0602C644:
    .4byte PLAYER_RECORD
.L_pool_0602C648:
    .4byte SECTION_TIMES_TO_BEAT
.L_pool_0602C64C:
    .4byte SECTION_PASSED
.L_0602C650:
    mov.l .L_PLAYER_RECORDS_0602C728, r4
    mov.w @(8, r4), r0
    mov.l .L_RACE_LAPS_0602C72C, r1
    extu.w r0, r0
    mov.w @r1, r2
    extu.w r2, r2
    mov.l r2, @r15
    cmp/gt r2, r0
    bt .L_0602C6BE
    mov.w .L_wpool_0602C724, r0
    mov.l @r15, r2
    mov.w @(r0, r4), r3
    extu.w r3, r3
    cmp/gt r2, r3
    bt .L_0602C6BE
    mov.w @(8, r5), r0
    mov.l @(28, r5), r4
    extu.w r0, r0
    mov.l .L_CURRENT_PLAYER_0602C738, r1
    shll2 r0
    mov.l .L_pool_0602C734, r5
    shll2 r0
    mov.b @r1, r2
    add r6, r0
    mov.l @(r0, r7), r6
    sub r6, r4
    mov.l .L_pool_0602C730, r6
    mov.b @r6, r3
    cmp/eq r2, r3
    bf .L_0602C696
    mov.l .L_pool_0602C73C, r3
    mov #0x0, r2
    mov.b r2, @r5
    bra .L_0602C698
    mov.b r14, @r3
.L_0602C696:
    mov.b r14, @r5
.L_0602C698:
    mov.l .L_pool_0602C740, r3
    mov.l r4, @r3
    mov.b @r6, r2
    extu.b r2, r2
    mov.l .L_pool_0602C744, r0
    mov.b @(r0, r2), r1
    tst r1, r1
    bf .L_0602C6BE
    mov.l .L_time_difference_task_0602C748, r4
    mov.l .L_pool_0602C74C, r1
    jsr @r1
    nop
    mov.l .L_pool_0602C750, r3
    mov.l r0, @r3
    mov.l .L_time_difference_task_setup_0602C754, r2
    jsr @r2
    mov r0, r4
    mov.l .L_pool_0602C758, r3
    mov.b r14, @r3
.L_0602C6BE:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0602C724:
    .2byte 0x008C
    .balign 4
.L_PLAYER_RECORDS_0602C728:
    .4byte PLAYER_RECORDS
.L_RACE_LAPS_0602C72C:
    .4byte RACE_LAPS
.L_pool_0602C730:
    .4byte SHARED_LINK_PLAYER
.L_pool_0602C734:
    .4byte TIME_DIFFERENCE_AHEAD
.L_CURRENT_PLAYER_0602C738:
    .4byte CURRENT_PLAYER
.L_pool_0602C73C:
    .4byte SECTION_SOUND
.L_pool_0602C740:
    .4byte TIME_DIFFERENCE
.L_pool_0602C744:
    .4byte PIT_CLOCK_STOPS
.L_time_difference_task_0602C748:
    .4byte time_difference_task
.L_pool_0602C74C:
    .4byte main_task_add
.L_pool_0602C750:
    .4byte TIME_DIFFERENCE_TASK
.L_time_difference_task_setup_0602C754:
    .4byte time_difference_task_setup
.L_pool_0602C758:
    .4byte TIME_DIFFERENCE_TASK_ON
