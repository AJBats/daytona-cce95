/* time_lead_task: CCE's 0602C92A-0602CA13
 * Takes the time lead's number off the screen after 60 ticks. */
    .global time_lead_task
time_lead_task:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    sts.l macl, @-r15
    add #-0x4, r15
    mov.l .L_PAUSED_0602CA00, r3
    mov.l r4, @r15
    mov.b @r3, r1
    tst r1, r1
    bf .L_0602CA08
    mov.l @r15, r4
    add #0x10, r4
    mov.b @r4, r3
    add #0x1, r3
    mov.b r3, @r4
    mov.b @r4, r2
    mov #0x3C, r3
    extu.b r2, r2
    cmp/gt r3, r2
    bf .L_0602CA08
    mov.b @(1, r4), r0
    tst r0, r0
    bt/s .L_0602C960
    mov #0x2, r6
    mov #0xF, r14
    bra .L_0602C972
    mov #0xD, r13
.L_0602C960:
    mov.l .L_pool_0602C9E4, r2
    mov #0x1, r13
    mov.b @r2, r0
    mov #0xE, r1
    mov #0x1C, r14
    xor r0, r13
    muls.w r1, r13
    sts macl, r13
    add #0x6, r13
.L_0602C972:
    mov #0x8, r5
    mov.l .L_pool_0602C9F4, r3
    exts.w r13, r4
    mov.l .L_clear_tiles_0602C9FC, r2
    exts.w r14, r14
    shll2 r4
    shll2 r4
    shll2 r4
    shll r4
    shll r14
    add r14, r4
    jsr @r2
    add r3, r4
    mov.l @r15, r4
    add #0x4, r15
    mov.l .L_pool_0602CA04, r3
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
    .balign 4
.L_TWO_PLAYER_0602C99C:
    .4byte TWO_PLAYER
.L_pool_0602C9A0:
    .4byte PLAYER_AHEAD
.L_pool_0602C9A4:
    .4byte SHARED_MODE
.L_pool_0602C9A8:
    .4byte SHARED_LINK_PLAYER
.L_pool_0602C9AC:
    .4byte WIN_PICTURE
.L_pool_0602C9B0:
    .4byte RACE_HAS_NO_END
.L_pool_0602C9B4:
    .4byte PLAYER_RECORDS_LAPS
.L_RACE_LAPS_0602C9B8:
    .4byte RACE_LAPS
.L_pool_0602C9BC:
    .4byte SHARED_TWO_PLAYER_TYPE
.L_PLAYER_RECORD_0602C9C0:
    .4byte PLAYER_RECORD
.L_pool_0602C9C4:
    .4byte TIME_LEAD_SECTION
.L_pool_0602C9C8:
    .4byte TIME_LEAD_PASSED
.L_pool_0602C9CC:
    .4byte TIME_LEAD_LEFT
.L_pool_0602C9D0:
    .4byte TIME_LEAD_TICKS
.L_time_lead_task_0602C9D4:
    .4byte time_lead_task
.L_pool_0602C9D8:
    .4byte main_task_add
.L_pool_0602C9DC:
    .4byte SHARED_LEAD_SECONDS
.L_CURRENT_PLAYER_0602C9E0:
    .4byte CURRENT_PLAYER
.L_pool_0602C9E4:
    .4byte TIME_LEAD_PLAYER
.L_pool_0602C9E8:
    .4byte DAT_0604EFB2
.L_pool_0602C9EC:
    .4byte main_play_sound
.L_medium_digits_0602C9F0:
    .4byte medium_digits
.L_pool_0602C9F4:
    .4byte 0x25E6A000
.L_draw_medium_time_0602C9F8:
    .4byte draw_medium_time
.L_clear_tiles_0602C9FC:
    .4byte clear_tiles
.L_PAUSED_0602CA00:
    .4byte PAUSED
.L_pool_0602CA04:
    .4byte main_task_remove
.L_0602CA08:
    add #4, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
