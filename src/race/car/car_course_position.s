/* car_course_position: CCE's 06038A82-06038BC3
 * Where the car is on the course: remembers the last position, finds the block of course under
 * it, the road's direction there and the car's sector. On Three Seven it also plays a passing
 * sound at two places. */
    .global car_course_position
car_course_position:
    mov #CAR_PLAYER, r0
    mov.l r14, @-r15
    mov r4, r14
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_LAST_POSITIONS_06038B70, r13
    add #-0x4, r15
    mov.b @(r0, r14), r3
    mov r3, r2
    shll2 r3
    add r2, r3
    mov.l @r14, r2
    shll2 r3
    exts.b r3, r3
    add r13, r3
    mov.l r2, @r3
    mov.b @(r0, r14), r3
    mov r3, r2
    shll2 r3
    add r2, r3
    shll2 r3
    mov.l @(CAR_Y, r14), r2
    exts.b r3, r3
    add r13, r3
    mov.l r2, @(4, r3)
    mov.b @(r0, r14), r3
    mov r3, r2
    shll2 r3
    add r2, r3
    shll2 r3
    exts.b r3, r3
    mov.l @(CAR_Z, r14), r2
    add r13, r3
    mov.w .L_CAR_COURSE_BLOCK_06038B5A, r5
    mov.l r2, @(8, r3)
    mov.b @(r0, r14), r4
    add r14, r5
    mov r4, r3
    shll2 r4
    add r3, r4
    shll2 r4
    mov.l .L_course_block_at_06038B74, r3
    exts.b r4, r4
    jsr @r3
    add r13, r4
    mov.w .L_CAR_SECTOR_06038B5C, r1
    add r14, r1
    mov.w r0, @r1
    mov.w .L_CAR_COURSE_BLOCK_06038B5A, r0
    mov.w .L_CAR_BLOCK_NUMBER_06038B5E, r1
    mov.l @(r0, r14), r13
    mov.l .L_atan2_06038B68, r3
    add r14, r1
    mov.w @(2, r13), r0
    mov r13, r5
    mov.w r0, @r1
    add #0x24, r5
    mov.l r5, @r15
    mov.l @r5, r5
    mov.l @r15, r4
    neg r5, r5
    jsr @r3
    mov.l @(4, r4), r4
    mov.w .L_CAR_BLOCK_DIR_06038B60, r1
    add r14, r1
    mov.w r0, @r1
    mov.l .L_COURSE_06038B78, r2
    mov.b @r2, r3
    tst r3, r3
    bf .L_06038BBA
    mov.l .L_pool_06038B7C, r1
    mov.b @r1, r0
    cmp/eq #0x2, r0
    bt .L_06038BBA
    mov #CAR_PLAYER, r0
    mov.l .L_pool_06038B80, r2
    mov.b @(r0, r14), r0
    mov.b @r2, r3
    extu.b r3, r3
    cmp/eq r3, r0
    bf .L_06038BBA
    mov r14, r0
    add #0x33, r0
    mov.b @r0, r0
    tst #0x8, r0
    bf .L_06038B84
    mov.w .L_CAR_SECTOR_06038B5C, r0
    mov.w @(r0, r14), r0
    extu.w r0, r0
    cmp/eq #0x5, r0
    bf .L_06038B42
    mov r14, r0
    add #0x33, r0
    mov.b @r0, r0
    tst #0x4, r0
    bt .L_06038B98
.L_06038B42:
    mov.w .L_CAR_SECTOR_06038B5C, r0
    mov.w @(r0, r14), r0
    extu.w r0, r0
    cmp/eq #0x5, r0
    bt .L_06038BBA
    mov.l @(CAR_EVENTS, r14), r2
    mov #-0x5, r3
    and r3, r2
    bra .L_06038BBA
    mov.l r2, @(CAR_EVENTS, r14)
.L_wpool_06038B56:
    .2byte 0xC000
.L_wpool_06038B58:
    .2byte 0x4000
.L_CAR_COURSE_BLOCK_06038B5A:
    .2byte CAR_COURSE_BLOCK
.L_CAR_SECTOR_06038B5C:
    .2byte CAR_SECTOR
.L_CAR_BLOCK_NUMBER_06038B5E:
    .2byte CAR_BLOCK_NUMBER
.L_CAR_BLOCK_DIR_06038B60:
    .2byte CAR_BLOCK_DIR
.L_wpool_06038B62:
    .2byte 0xFFFF
    .balign 4
.L_ground_pitch_pitch_06038B64:
    /* == Ultimate: ground_pitch == */
.L_pool_ground_pitch_pitch_at:
    .4byte ground_pitch_pitch  /* was 0x73330 (7.2), the pitch baseline */
.L_atan2_06038B68:
    .4byte atan2
.L_pool_06038B6C:
    /* == Ultimate: ground_pitch == */
    .4byte 0x00011998  /* roll baseline 1.1, was 0x347AC (3.28) */
.L_LAST_POSITIONS_06038B70:
    .4byte LAST_POSITIONS
.L_course_block_at_06038B74:
    .4byte course_block_at
.L_COURSE_06038B78:
    .4byte COURSE
.L_pool_06038B7C:
    .4byte SHARED_MODE
.L_pool_06038B80:
    .4byte SHARED_LINK_PLAYER
.L_06038B84:
    mov.w .L_CAR_SECTOR_06038C96, r0
    mov.w @(r0, r14), r0
    extu.w r0, r0
    cmp/eq #0x23, r0
    bf .L_06038BA8
    mov r14, r0
    add #0x33, r0
    mov.b @r0, r0
    tst #0x4, r0
    bf .L_06038BA8
.L_06038B98:
    mov #0x0, r6
    mov r6, r5
    mov.l .L_car_sound_far, r3  /* too far for a bsr */
    jsr @r3
    mov r14, r4
    mov.l @(CAR_EVENTS, r14), r0
    or #0x4, r0
    bra .L_06038BBA
    mov.l r0, @(CAR_EVENTS, r14)
.L_06038BA8:
    mov.w .L_CAR_SECTOR_06038C96, r0
    mov.w @(r0, r14), r0
    extu.w r0, r0
    cmp/eq #0x23, r0
    bt .L_06038BBA
    mov #-0x5, r3
    mov.l @(CAR_EVENTS, r14), r2
    and r3, r2
    mov.l r2, @(CAR_EVENTS, r14)
.L_06038BBA:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .balign 4
.L_car_sound_far:
    .4byte car_sound
