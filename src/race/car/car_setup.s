/* car_setup: CCE's 06034F3C-060351CB
 * Sets a player's car up for a race: clears it, its corner records, start position, player's
 * choices, controller type and keys. r4 = the player. */
    .global car_setup
car_setup:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x0, r13
    mov.w .L_wpool_06035036, r6
    mov r4, r12
    mov.w .L_wpool_06035036, r3
    mov r13, r5
    mov.l r11, @-r15
    extu.b r12, r14
    mov.l .L_CARS_0603503C, r2
    mov #CAR_X, r4
    sts.l pr, @-r15
    sts.l macl, @-r15
    muls.w r3, r14
    sts macl, r14
    exts.w r14, r14
    add r2, r14
    add r14, r4
.L_06034F62:
    add #0x2, r5
    mov.b r13, @r4
    cmp/hs r6, r5
    add #0x1, r4
    mov.b r13, @r4
    bf/s .L_06034F62
    add #0x1, r4
    mov.l .L_pool_06035040, r2
    mov r12, r4
    mov #CAR_PLAYER, r0
    extu.b r12, r3
    mov.b r12, @(r0, r14)
    shll2 r4
    mov.w .L_CAR_CORNERS_06035038, r0
    shll2 r3
    shll2 r3
    shll r3
    add r2, r3
    mov.l r3, @(r0, r14)
    mov.l @(r0, r14), r1
    mov r12, r3
    add r3, r4
    shll2 r4
    mov.l .L_pool_06035044, r3
    exts.b r4, r4
    add r4, r3
    mov.l r3, @r1
    mov.l @(r0, r14), r2
    mov.l .L_pool_06035048, r3
    add r4, r3
    mov.l r3, @(4, r2)
    mov.l @(r0, r14), r2
    mov.l .L_pool_0603504C, r3
    add r4, r3
    mov.l r3, @(8, r2)
    mov.l @(r0, r14), r2
    mov.l .L_pool_06035050, r3
    add r4, r3
    mov.l r3, @(12, r2)
    mov.l @(r0, r14), r2
    mov r12, r1
    mov.l .L_COURSE_06035068, r5
    mov.l .L_pool_06035054, r3
    add r4, r3
    mov.l r3, @(16, r2)
    mov.l @(r0, r14), r2
    mov.l .L_pool_06035058, r3
    add r4, r3
    mov.l r3, @(20, r2)
    mov.l @(r0, r14), r2
    mov.l .L_pool_0603505C, r3
    add r4, r3
    mov.l r3, @(24, r2)
    mov.l @(r0, r14), r2
    add #-0x4, r0
    mov.l .L_pool_06035060, r3
    add r3, r4
    mov.l r4, @(28, r2)
    mov r12, r2
    shll2 r2
    add r1, r2
    mov.l .L_pool_06035064, r1
    extu.b r12, r4
    shll2 r2
    shll r2
    exts.b r2, r2
    add r1, r2
    mov.l r2, @(r0, r14)
    mov.b @r5, r6
    mov r6, r3
    shll r6
    mov.l .L_pool_0603506C, r7
    mov r4, r0
    add r3, r6
    shll2 r6
    cmp/eq #0x1, r0
    bf/s .L_06035074
    exts.b r6, r6
    mov.l .L_TWO_CARS_06035070, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_06035074
    mov r7, r11
    add r11, r6
    mov.l @r6, r3
    mov.l r3, @r14
    mov.b @r5, r2
    mov r2, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.b r2, r2
    add r11, r2
    mov.l @(4, r2), r1
    mov.l r1, @(CAR_Y, r14)
    mov.b @r5, r3
    mov r3, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.b r3, r3
    add r11, r3
    mov.l @(8, r3), r1
    bra .L_060350A6
    nop
.L_CAR_KEYS_06035034:
    .2byte CAR_KEYS
.L_wpool_06035036:
    .2byte 0x01D8
.L_CAR_CORNERS_06035038:
    .2byte CAR_CORNERS
.L_wpool_0603503A:
    .2byte 0xFFFF
    .balign 4
.L_CARS_0603503C:
    .4byte CARS
.L_pool_06035040:
    .4byte CORNER_LISTS
.L_pool_06035044:
    .4byte CORNER_CONTACT_1
.L_pool_06035048:
    .4byte CORNER_CONTACT_2
.L_pool_0603504C:
    .4byte CORNER_CONTACT_3
.L_pool_06035050:
    .4byte CORNER_CONTACT_4
.L_pool_06035054:
    .4byte CORNER_OTHER_1
.L_pool_06035058:
    .4byte CORNER_OTHER_2
.L_pool_0603505C:
    .4byte CORNER_OTHER_3
.L_pool_06035060:
    .4byte CORNER_OTHER_4
.L_pool_06035064:
    .4byte KEY_CONFIGS
.L_COURSE_06035068:
    .4byte COURSE
.L_pool_0603506C:
    .4byte DAT_0604F7E4
.L_TWO_CARS_06035070:
    .4byte TWO_CARS
.L_06035074:
    mov #0x3C, r11
    muls.w r11, r12
    sts macl, r11
    exts.b r11, r11
    add r7, r11
    add r11, r6
    mov.l @r6, r3
    mov.l r3, @r14
    mov.b @r5, r2
    mov r2, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.b r2, r2
    add r11, r2
    mov.l @(4, r2), r1
    mov.l r1, @(CAR_Y, r14)
    mov.b @r5, r3
    mov r3, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.b r3, r3
    add r11, r3
    mov.l @(8, r3), r1
.L_060350A6:
    mov r12, r6
    mov.w .L_CAR_HANDLING_0603519C, r2
    shll r6
    mov.l r1, @(CAR_Z, r14)
    add r14, r2
    mov.w .L_wpool_06035196, r0
    mov.l @(CAR_Y, r14), r3
    mov.l .L_PLAYER_CONFIG_060351A8, r11
    mov.l r3, @(r0, r14)
    mov.w .L_CAR_TYPE_06035198, r1
    mov r12, r3
    shll2 r3
    add r3, r6
    exts.b r6, r6
    add r11, r6
    mov.b @(1, r6), r0
    add r14, r1
    mov.w r0, @r1
    mov.b @(3, r6), r0
    mov.w .L_CAR_MANUAL_0603519A, r1
    add r14, r1
    mov.w r0, @r1
    mov.b @(2, r6), r0
    mov.l .L_pool_060351AC, r6
    mov.b r0, @r2
    mov.b @r5, r0
    extu.b r0, r0
    shll2 r0
    mov.l @(r0, r6), r3
    mov.l r3, @(CAR_TRAVEL, r14)
    mov.b @r5, r0
    mov.l .L_pool_060351B0, r2
    extu.b r0, r0
    shll2 r0
    mov.l @(r0, r6), r3
    mov.l r3, @(CAR_HEADING, r14)
    mov.b @r5, r0
    extu.b r0, r0
    shll2 r0
    mov.l @(r0, r6), r3
    mov.w .L_wpool_0603519E, r0
    mov.l r3, @(r0, r14)
    mov.b @r5, r0
    extu.b r0, r0
    shll2 r0
    mov.l @(r0, r6), r3
    mov.w .L_CAR_CAMERA_YAW_060351A0, r0
    mov.l r3, @(r0, r14)
    add #-0x8, r0
    mov.l r2, @(r0, r14)
    mov.w .L_wpool_060351A2, r0
    mov.w r13, @(r0, r14)
    mov #CAR_MODE, r0
    mov.l r13, @(r0, r14)
    mov.w .L_wpool_060351A4, r0
    mov.b r13, @(r0, r14)
    mov r4, r0
    cmp/eq #0x1, r0
    bf .L_0603512E
    mov.l .L_TWO_CARS_060351B4, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_0603512E
    mov.l .L_ghost_input_step_060351B8, r3
    jsr @r3
    nop
    bra .L_06035134
    nop
.L_0603512E:
    mov.l .L_recording_step_060351BC, r3
    jsr @r3
    nop
.L_06035134:
    extu.b r12, r3  /* ours: nothing kept from the last race's input */
    mov.l .L_pool_car_setup_state_at, r2
    shll2 r3
    shll r3
    add r3, r2
    mov.l r13, @r2
    mov.l r13, @(4, r2)
    mov.l .L_MIRRORED_060351C0, r0
    mov r12, r4
    extu.b r12, r2
    add r0, r2
    mov r12, r3
    shll r4
    shll2 r3
    add r3, r4
    exts.b r4, r4
    add r11, r4
    mov.b @(4, r4), r0
    mov.b r0, @r2
    mov.b @(5, r4), r0
    cmp/eq #0x2, r0
    bf .L_06035158
    mov.w .L_CAR_CONTROLLER_060351A6, r0
    bra .L_0603517A
    mov.w r13, @(r0, r14)
.L_06035158:
    mov r12, r0
    mov r12, r3
    shll r0
    shll2 r3
    add r3, r0
    exts.b r0, r0
    add r11, r0
    mov.b @(5, r0), r0
    cmp/eq #0x13, r0
    bf .L_06035174
    mov.w .L_CAR_CONTROLLER_060351A6, r0
    mov #0x1, r2
    bra .L_0603517A
    mov.w r2, @(r0, r14)
.L_06035174:
    mov.w .L_CAR_CONTROLLER_060351A6, r0
    mov #0x2, r1
    mov.w r1, @(r0, r14)
.L_0603517A:
    bsr key_config_setup
    mov r14, r4
    mov.l .L_edit_keys_edit_fill_060351C4, r2
    jsr @r2
    mov r14, r4
    lds.l @r15+, macl
    mov r14, r4
    mov.l .L_place_corners_060351C8, r3
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
.L_wpool_06035196:
    .2byte 0x0120
.L_CAR_TYPE_06035198:
    .2byte CAR_TYPE
.L_CAR_MANUAL_0603519A:
    .2byte CAR_MANUAL
.L_CAR_HANDLING_0603519C:
    .2byte CAR_HANDLING
.L_wpool_0603519E:
    .2byte 0x0140
.L_CAR_CAMERA_YAW_060351A0:
    .2byte CAR_CAMERA_YAW
.L_wpool_060351A2:
    .2byte 0x01AE
.L_wpool_060351A4:
    .2byte 0x01C3
.L_CAR_CONTROLLER_060351A6:
    .2byte CAR_CONTROLLER
    .balign 4
.L_PLAYER_CONFIG_060351A8:
    .4byte PLAYER_CONFIG
.L_pool_060351AC:
    .4byte DAT_0604F85C
.L_pool_060351B0:
    .4byte GROUND_UPPER
.L_TWO_CARS_060351B4:
    .4byte TWO_CARS
.L_ghost_input_step_060351B8:
    .4byte ghost_input_step
.L_recording_step_060351BC:
    .4byte recording_step
.L_pool_car_setup_state_at:
    .4byte PLAYER_INPUT_STATE
.L_MIRRORED_060351C0:
    .4byte MIRRORED
.L_edit_keys_edit_fill_060351C4:
    /* == Ultimate: edit_keys == */
    .4byte edit_keys_edit_fill  /* car setup's call after the key fill, was 06038A82 */
.L_place_corners_060351C8:
    .4byte place_corners
