/* course_objects_setup: CCE's 0604148C-060416F1
 * Puts the things along the course at their start: which sector each is in, and what each course
 * has of its own. */
    .global course_objects_setup
course_objects_setup:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x0, r12
    mov.l .L_pool_060415E0, r3
    extu.b r12, r2
    mov.l .L_pool_060415E4, r1
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_060415EC, r0
    add #-0x4, r15
    mov.b r12, @r3
    mov.l r2, @r1
    mov.l .L_pool_060415E8, r3
    mov.l r2, @r3
    mov.l .L_pool_060415F0, r3
    mov.l .L_start_board_clear_060415F4, r2
    jsr @r2
    mov.l r0, @r3
    mov.l .L_pool_060415F8, r5
    mov.l .L_pool_060415FC, r11
    mov.l .L_course_block_at_06041600, r14
    mov.l .L_pool_06041538, r3
    mov.l .L_COURSE_06041604, r2
    mov.b @r2, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt/s .L_060414EC
    mov.b @r3, r4
    cmp/eq #0x1, r0
    bt .L_0604150E
    cmp/eq #0x2, r0
    bf .L_060414D8
    bra .L_06041624
    nop
.L_060414D8:
    cmp/eq #0x3, r0
    bf .L_060414E0
    bra .L_06041650
    nop
.L_060414E0:
    cmp/eq #0x4, r0
    bf .L_060414E8
    bra .L_060416B8
    nop
.L_060414E8:
    bra .L_060416D4
    nop
.L_060414EC:
    mov.l .L_pool_06041608, r4
    mov r15, r5
    jsr @r14
    nop
    mov.l .L_pool_0604160C, r3
    mov r15, r5
    mov.l .L_pool_06041610, r4
    jsr @r14
    mov.b r0, @r3
    mov #0x6, r6
    mov.l .L_pool_06041618, r4
    mov.l .L_pool_06041614, r2
    mov.b r0, @r2
    jsr @r11
    mov #0x0, r5
    bra .L_060416D4
    nop
.L_0604150E:
    mov #0xE, r11
    mov.l .L_pool_0604161C, r10
    mov.l .L_pool_06041620, r13
.L_06041514:
    mov r13, r8
    add #0x1, r13
    mov r15, r5
    mov r10, r4
    jsr @r14
    add #0xC, r10
    mov.b r0, @r8
    dt r11
    bf .L_06041514
    bra .L_060416D4
    nop
.L_wpool_0604152A:
    .2byte 0xFFFF
    .balign 4
.L_pool_0604152C:
    .4byte COURSE_1_PICTURES
.L_pool_06041530:
    .4byte COURSE_MODEL_145
.L_pool_06041534:
    .4byte COURSE_MODEL_149
.L_pool_06041538:
    .4byte SHARED_MODE
.L_pool_0604153C:
    .4byte COURSE_1_MOVING_PICTURES
.L_pool_06041540:
    .4byte COURSE_MODEL_14A
.L_pool_06041544:
    .4byte COURSE_MODEL_162
.L_pool_06041548:
    .4byte COURSE_MODEL_163
.L_pool_0604154C:
    .4byte COURSE_MODEL_164
.L_pool_06041550:
    .4byte COURSE_MODEL_14B
.L_pool_06041554:
    .4byte COURSE_MODEL_165
.L_pool_06041558:
    .4byte COURSE_MODEL_166
.L_pool_0604155C:
    .4byte COURSE_MODEL_167
.L_pool_06041560:
    .4byte COURSE_MODEL_14C
.L_pool_06041564:
    .4byte COURSE_MODEL_168
.L_pool_06041568:
    .4byte COURSE_MODEL_169
.L_pool_0604156C:
    .4byte COURSE_MODEL_16A
.L_pool_06041570:
    .4byte COURSE_MODEL_14D
.L_pool_06041574:
    .4byte COURSE_MODEL_16B
.L_pool_06041578:
    .4byte COURSE_MODEL_16C
.L_pool_0604157C:
    .4byte COURSE_MODEL_16D
.L_pool_06041580:
    .4byte COURSE_MODEL_14E
.L_pool_06041584:
    .4byte COURSE_MODEL_16E
.L_pool_06041588:
    .4byte COURSE_MODEL_16F
.L_pool_0604158C:
    .4byte COURSE_MODEL_170
.L_pool_06041590:
    .4byte COURSE_MODEL_14F
.L_pool_06041594:
    .4byte COURSE_MODEL_171
.L_pool_06041598:
    .4byte COURSE_MODEL_172
.L_pool_0604159C:
    .4byte COURSE_MODEL_173
.L_pool_060415A0:
    .4byte COURSE_MODEL_146
.L_pool_060415A4:
    .4byte COURSE_MODEL_174
.L_pool_060415A8:
    .4byte COURSE_MODEL_175
.L_pool_060415AC:
    .4byte COURSE_MODEL_176
.L_pool_060415B0:
    .4byte COURSE_MODEL_150
.L_pool_060415B4:
    .4byte COURSE_MODEL_177
.L_pool_060415B8:
    .4byte COURSE_MODEL_178
.L_pool_060415BC:
    .4byte COURSE_MODEL_17A
.L_pool_060415C0:
    .4byte COURSE_MODEL_151
.L_pool_060415C4:
    .4byte COURSE_MODEL_17B
.L_pool_060415C8:
    .4byte COURSE_MODEL_17C
.L_pool_060415CC:
    .4byte COURSE_MODEL_17D
.L_pool_060415D0:
    .4byte COURSE_MODEL_152
.L_pool_060415D4:
    .4byte COURSE_MODEL_17E
.L_pool_060415D8:
    .4byte COURSE_MODEL_17F
.L_pool_060415DC:
    .4byte COURSE_MODEL_179
.L_pool_060415E0:
    .4byte COURSE_PICTURE_TICKS
.L_pool_060415E4:
    .4byte COURSE_OBJECT_TICKS
.L_pool_060415E8:
    .4byte COURSE_TICKS
.L_pool_060415EC:
    .4byte 0x12345678
.L_pool_060415F0:
    .4byte COURSE_RANDOM
.L_start_board_clear_060415F4:
    .4byte start_board_clear
.L_pool_060415F8:
    .4byte TRAIN_PLACE
.L_pool_060415FC:
    .4byte main_fill_bytes
.L_course_block_at_06041600:
    .4byte course_block_at
.L_COURSE_06041604:
    .4byte COURSE
.L_pool_06041608:
    .4byte DAT_06050C08
.L_pool_0604160C:
    .4byte COURSE_0_WHEEL_SECTOR
.L_pool_06041610:
    .4byte DAT_06050C14
.L_pool_06041614:
    .4byte COURSE_0_SPINNER_SECTOR
.L_pool_06041618:
    .4byte SLOT_MACHINE
.L_pool_0604161C:
    .4byte DAT_06043588
.L_pool_06041620:
    .4byte COURSE_1_WHEEL_SECTORS
.L_06041624:
    mov.l .L_course_2_animals_setup_06041734, r1
    jsr @r1
    nop
    mov #0x18, r6
    mov.l .L_pool_06041738, r4
    jsr @r11
    mov #0x0, r5
    mov r15, r5
    mov.l .L_pool_06041738, r13
    mov.l .L_pool_0604173C, r3
    mov.l @r3, r2
    mov.l r2, @r13
    mov.l @(4, r3), r2
    mov.l r2, @(4, r13)
    mov.l @(8, r3), r2
    mov.l r2, @(8, r13)
    jsr @r14
    mov r13, r4
    mov #0x10, r1
    add r13, r1
    bra .L_060416D4
    mov.b r0, @r1
.L_06041650:
    mov r4, r0
    cmp/eq #0x2, r0
    bt .L_0604168E
    mov.w r12, @r5
    mov.l .L_pool_06041740, r0
    mov.l @r0, r13
    mov.w .L_wpool_0604172C, r10
.L_0604165E:
    mov r15, r5
    jsr @r14
    mov r13, r4
    mov.w r0, @(18, r13)
    dt r10
    bf/s .L_0604165E
    add #0x14, r13
    mov.w .L_wpool_0604172E, r6
    mov.l .L_pool_06041744, r4
    jsr @r11
    mov #0x0, r5
    mov.l .L_pool_06041744, r13
    mov #0x10, r9
    mov.l .L_pool_06041748, r10
.L_0604167A:
    mov r13, r8
    add #0x1C, r13
    add #0xE, r8
    mov r15, r5
    mov r10, r4
    jsr @r14
    add #0xC, r10
    mov.b r0, @r8
    dt r9
    bf .L_0604167A
.L_0604168E:
    mov #0x14, r6
    mov.l .L_pool_0604174C, r4
    jsr @r11
    mov #0x0, r5
    mov r15, r5
    mov.l .L_pool_0604174C, r13
    mov.l .L_pool_06041750, r3
    mov.l @r3, r2
    mov.l r2, @r13
    mov.l @(4, r3), r2
    mov.l r2, @(4, r13)
    mov.l @(8, r3), r2
    mov.l r2, @(8, r13)
    jsr @r14
    mov r13, r4
    mov #0x10, r1
    add r13, r1
    mov.b r0, @r1
    mov #0x20, r0
    bra .L_060416D4
    mov.w r0, @(14, r13)
.L_060416B8:
    mov r4, r0
    cmp/eq #0x2, r0
    bt .L_060416D4
    mov.w r12, @r5
    mov.l .L_pool_06041754, r0
    mov.l @r0, r13
    mov.w .L_wpool_06041730, r11
.L_060416C6:
    mov r15, r5
    jsr @r14
    mov r13, r4
    mov.w r0, @(18, r13)
    dt r11
    bf/s .L_060416C6
    add #0x14, r13
.L_060416D4:
    mov.l .L_loose_things_setup_06041758, r3
    jsr @r3
    nop
    mov.l .L_pool_0604175C, r2
    mov.b r12, @r2
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
