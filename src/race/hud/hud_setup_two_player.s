/* hud_setup_two_player: CCE's 0602D78C-0602D9EF
 * hud_setup for two views. */
    .global hud_setup_two_player
hud_setup_two_player:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov #0x0, r10
    mov.l .L_pool_0602D98C, r3
    mov r10, r12
    mov.l .L_pool_0602D994, r13
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    sts.l macl, @-r15
    add #-0x4, r15
    mov.l .L_pool_0602D990, r8
    mov.l r3, @r15
.L_0602D7AC:
    mov.l @r15, r0
    mov #0xE, r11
    mov.b @r0, r0
    muls.w r11, r12
    cmp/eq #0x2, r0
    sts macl, r11
    bf/s .L_0602D806
    exts.w r11, r14
    mov.l .L_pool_0602D998, r4
    mov #0x1, r7
    mov #0x7, r6
    mov r14, r5
    add #0x5, r5
    shll2 r5
    shll2 r5
    shll2 r5
    shll r5
    bsr put_tiles
    add r13, r5
    mov #0x2, r7
    mov.l .L_pool_0602D99C, r5
    mov #0x3, r6
    mov.l .L_pool_0602D9A0, r4
    mov r14, r9
    add #0x6, r9
    shll2 r9
    shll2 r9
    shll2 r9
    shll r9
    bsr put_tiles
    add r9, r5
    mov #0x2, r7
    mov.l .L_pool_0602D9A4, r3
    mov r9, r5
    mov.l .L_pool_0602D9A8, r2
    mov r7, r6
    mov.b @r3, r4
    add r13, r5
    add #-0x1, r4
    shll2 r4
    shll r4
    bsr put_tiles
    add r2, r4
    bra .L_0602D850
    nop
.L_0602D806:
    mov #0x1, r7
    mov.l .L_pool_0602D9AC, r4
    mov #0x4, r6
    mov r14, r5
    add #0x1, r5
    shll2 r5
    shll2 r5
    shll2 r5
    shll r5
    bsr put_tiles
    add r13, r5
    mov.l .L_pool_0602D9B0, r3
    mov #0x2, r7
    mov.l .L_pool_0602D9B4, r4
    mov r14, r5
    mov r7, r6
    add #0x2, r5
    shll2 r5
    shll2 r5
    shll2 r5
    shll r5
    bsr put_tiles
    add r3, r5
    mov.l .L_pool_0602D9B8, r3
    extu.w r12, r5
    mov.b @r3, r4
    shll2 r5
    shll2 r5
    add #0x21, r5
    bsr draw_lap_number
    add #0x1, r4
    extu.w r12, r5
    shll2 r5
    shll2 r5
    add #0x20, r5
    bsr draw_lap_number
    mov #0x1, r4
.L_0602D850:
    mov.l .L_pool_0602D9BC, r4
    mov #0x3, r7
    mov #0x12, r6
    exts.w r11, r5
    shll2 r5
    shll2 r5
    shll2 r5
    shll r5
    bsr put_tiles
    add r8, r5
    mov.l .L_pool_0602D9C0, r0
    mov #0x2, r7
    mov.l .L_pool_0602D9D0, r5
    mov r14, r9
    mov.l .L_pool_0602D9C4, r3
    mov #0x3, r6
    mov.l .L_pool_0602D9D4, r4
    add #0x3, r9
    mov.l .L_pool_0602D9C8, r1
    shll2 r9
    mov.w @r3, r2
    shll2 r9
    shll2 r9
    shll r9
    mov.w r2, @(r0, r9)
    add #0x4, r0
    mov.w @r1, r3
    mov.w r3, @(r0, r9)
    mov.l .L_pool_0602D9CC, r2
    add #-0x2, r0
    mov.w @r2, r3
    mov.w r3, @(r0, r9)
    /* == Ultimate: speed_unit == */
    bsr speed_unit_sign
    nop
    bsr put_tiles
    add r9, r5
    mov r11, r5
    bsr draw_speed_two_player
    mov #0x0, r4
    mov #0x1, r7
    mov.l .L_pool_0602D9D8, r4
    mov #0x7, r6
    mov r14, r5
    add #0x9, r5
    shll2 r5
    shll2 r5
    shll2 r5
    shll r5
    bsr put_tiles
    add r13, r5
    mov #0x0, r7
    mov r11, r6
    add #0xA, r6
    mov #0x2, r5
    bsr draw_time
    mov r7, r4
    mov.l .L_pool_0602D9DC, r4
    mov #0x1, r7
    mov #0x7, r6
    mov r14, r5
    add #0xB, r5
    shll2 r5
    shll2 r5
    shll2 r5
    shll r5
    bsr put_tiles
    add r13, r5
    mov #0x0, r7
    mov r11, r6
    add #0xC, r6
    mov #0x2, r5
    bsr draw_time
    mov r7, r4
    mov #0x3, r7
    mov.l .L_pool_0602D9E0, r3
    mov #0x2, r6
    mov.l .L_pool_0602D9E4, r4
    mov r14, r5
    add #0x2, r5
    shll2 r5
    shll2 r5
    shll2 r5
    shll r5
    bsr put_tiles
    add r3, r5
    mov r12, r11
    shll2 r11
    shll2 r11
    shll r11
    mov r11, r5
    add #0x11, r5
    bsr draw_place
    mov #0x2, r4
    mov r11, r5
    add #0x10, r5
    bsr draw_place
    mov #0x1, r4
    mov #0x5, r7
    mov.l .L_pool_0602D9E8, r3
    mov r14, r5
    mov.l .L_pool_0602D9EC, r4
    mov r7, r6
    add #0x6, r5
    shll2 r5
    shll2 r5
    shll2 r5
    shll r5
    bsr put_tiles
    add r3, r5
    mov r12, r3
    mov.l .L_pool_0602D978, r0
    mov r12, r2
    shll r3
    add r2, r3
    exts.b r3, r3
    add #0x1, r12
    mov.b r10, @(r0, r3)
    mov #0x2, r2
    extu.w r12, r3
    cmp/ge r2, r3
    bt .L_0602D942
    bra .L_0602D7AC
    nop
.L_0602D942:
    extu.w r12, r12
    mov.l .L_pool_0602D974, r0
    mov #0x1, r3
    mov.l .L_pool_0602D980, r1
    mov.b r10, @(r0, r12)
    mov.l .L_pool_0602D97C, r2
    mov.b r10, @r2
    mov.b r3, @r1
    mov.l .L_pool_0602D984, r0
    mov.l .L_pool_0602D988, r3
    mov.b r10, @r0
    mov.b r10, @r3
    add #0x4, r15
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
    .balign 4
.L_draw_course_picture_0602D970:
    .4byte draw_course_picture
.L_pool_0602D974:
    .4byte STEERING_ALLOWED
.L_pool_0602D978:
    .4byte WRONG_WAY_SIGN
.L_pool_0602D97C:
    .4byte SECTION_SIGN_SHOWN
.L_pool_0602D980:
    .4byte SECTION_SIGN_BLINK_TICKS
.L_pool_0602D984:
    .4byte CLOCK_HIDDEN
.L_pool_0602D988:
    .4byte CLOCK_BLINK_TICKS
.L_pool_0602D98C:
    .4byte SHARED_TWO_PLAYER_TYPE
.L_pool_0602D990:
    .4byte HUD_SCREEN + 13*2
.L_pool_0602D994:
    .4byte HUD_SCREEN + 2*2
.L_pool_0602D998:
    .4byte SIGN_TIME_DIFF_WORD
.L_pool_0602D99C:
    .4byte HUD_SCREEN + 4*2
.L_pool_0602D9A0:
    .4byte SIGN_SEC_WORD
.L_pool_0602D9A4:
    .4byte SHARED_LEAD_SECONDS
.L_pool_0602D9A8:
    .4byte SIGN_LEAD_DIGITS
.L_pool_0602D9AC:
    .4byte SIGN_LAP_WORD
.L_pool_0602D9B0:
    .4byte HUD_SCREEN + 3*2
.L_pool_0602D9B4:
    .4byte SIGN_LAP_SLASH
.L_pool_0602D9B8:
    .4byte RACE_LAPS_LOW
.L_pool_0602D9BC:
    .4byte SIGN_REV_COUNTER
.L_pool_0602D9C0:
    .4byte HUD_SCREEN + 25*2
.L_pool_0602D9C4:
    .4byte SIGN_GEAR_BRACKET_LEFT
.L_pool_0602D9C8:
    .4byte SIGN_GEAR_BRACKET_RIGHT
.L_pool_0602D9CC:
    .4byte SIGN_GEAR_DIGITS
.L_pool_0602D9D0:
    .4byte HUD_SCREEN + 21*2
.L_pool_0602D9D4:
    .4byte SIGN_KMH
.L_pool_0602D9D8:
    .4byte SIGN_LAP_TIME_WORD
.L_pool_0602D9DC:
    .4byte SIGN_BEST_LAP_WORD
.L_pool_0602D9E0:
    .4byte HUD_SCREEN + 38*2
.L_pool_0602D9E4:
    .4byte SIGN_POSITION_SLASH
.L_pool_0602D9E8:
    .4byte HUD_SCREEN + 37*2
.L_pool_0602D9EC:
    .4byte SIGN_PLACE_BOX
