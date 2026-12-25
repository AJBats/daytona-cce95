/* draw_two_player_number: CCE's 0602C4A8-0602C757
 * In step 1B draws the number r4, 1 to 9; else the handicap: its size, and player 1's or player 2's
 * side lit by its sign. */
    .global draw_two_player_number
draw_two_player_number:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_menu_state_0602C4F0, r3
    add #-0x14, r15
    mov.b r4, @r15
    mov r15, r13
    mov.b @r3, r0
    add #0x8, r13
    cmp/eq #0xD, r0
    bf/s .L_0602C4F8
    mov r13, r4
    mov.l .L_pool_0602C4F4, r2
    mov.b @r2, r0
    cmp/eq #0x1, r0
    bf .L_0602C4F8
    mov.w .L_wpool_0602C4DC, r3
    mov.w .L_wpool_0602C4DE, r0
    mov.w r3, @r4
    bra .L_0602C4FE
    nop
.L_wpool_0602C4DC:
    .2byte 0x00C0
.L_wpool_0602C4DE:
    .2byte 0x00D0
    .balign 4
.L_DAT_0603F600_0602C4E0:
    .4byte DAT_0603F600
.L_pool_0602C4E4:
    .4byte SHARED_COURSE
.L_draw_number_0602C4E8:
    .4byte draw_number
.L_pool_0602C4EC:
    .4byte SELECT_TIME_LAG_ROW_MAP
.L_menu_state_0602C4F0:
    .4byte menu_state
.L_pool_0602C4F4:
    .4byte SHARED_MENU_PLAYER
.L_0602C4F8:
    mov.w .L_wpool_0602C60E, r2
    mov.w r2, @r4
    mov.w .L_wpool_0602C610, r0
.L_0602C4FE:
    mov.w r0, @(2, r13)
    mov.l .L_draw_number_0602C614, r8
    add #0x10, r0
    mov.l .L_draw_picture_0602C618, r9
    mov.w r0, @(4, r13)
    mov.l .L_pool_0602C61C, r11
    mov.l .L_pool_0602C620, r14
    mov.b @r15, r10
    mov.l .L_select_state_0602C624, r3
    mov.b @r3, r0
    cmp/eq #0x1B, r0
    bf/s .L_0602C5B4
    mov #0x3, r12
    mov r13, r1
    add #0x2, r1
    mov.l r1, @(4, r15)
    mov r14, r7
    mov.w @r1, r2
    mov #0x23, r6
    extu.w r2, r2
    mov.l r2, @-r15
    mov.b @(4, r15), r0
    mov r0, r4
    jsr @r8
    mov #0x37, r5
    mov.l @(8, r15), r3
    mov #0x23, r7
    mov.l .L_pool_0602C628, r4
    mov #0x3E, r6
    mov.w @r3, r2
    mov #0x7, r3
    extu.w r2, r2
    mov.l r2, @-r15
    mov.l r11, @-r15
    mov.l r12, @-r15
    mov.l r3, @-r15
    jsr @r9
    mov r14, r5
    add #0x4, r13
    mov.l .L_pool_0602C62C, r4
    mov #0x1F, r7
    mov.l r13, @(20, r15)
    mov #0x3E, r6
    mov.w @r13, r3
    extu.w r3, r3
    mov.l r3, @-r15
    mov.l r11, @-r15
    mov.l r12, @-r15
    mov.l r12, @-r15
    jsr @r9
    mov r14, r5
    mov.l @(36, r15), r2
    mov #0x27, r7
    mov.l .L_pool_0602C630, r4
    mov #0x3E, r6
    mov.w @r2, r3
    extu.w r3, r3
    mov.l r3, @-r15
    mov.l r11, @-r15
    mov.l r12, @-r15
    mov.l r12, @-r15
    jsr @r9
    mov r14, r5
    mov r10, r0
    cmp/eq #0x9, r0
    bf/s .L_0602C594
    add #0x34, r15
    mov.w .L_wpool_0602C60E, r3
    mov #0x22, r7
    mov.l r3, @-r15
    mov #0x41, r6
    mov.l r14, @-r15
    mov #0x1F, r5
    bra .L_0602C71C
    mov #0x3E, r4
.L_0602C594:
    mov r10, r0
    cmp/eq #0x1, r0
    bt .L_0602C59E
    bra .L_0602C744
    nop
.L_0602C59E:
    mov #0x2A, r7
    mov.l .L_clear_box_0602C634, r2
    mov #0x41, r6
    mov.w .L_wpool_0602C60E, r3
    mov #0x27, r5
    mov.l r3, @-r15
    mov.l r14, @-r15
    jsr @r2
    mov #0x3E, r4
    bra .L_0602C744
    add #0x8, r15
.L_0602C5B4:
    mov.w .L_wpool_0602C60E, r2
    mov #0x26, r7
    mov.l .L_clear_box_0602C634, r1
    mov #0x3A, r6
    mov.l r2, @-r15
    mov #0x23, r5
    mov.l r14, @-r15
    jsr @r1
    mov #0x37, r4
    add #0x8, r15
    mov r15, r4
    add #0x10, r4
    cmp/pl r10
    bf .L_0602C5EE
    mov.w @(4, r13), r0
    mov r14, r7
    mov.w r0, @r4
    mov #0x23, r6
    mov.w @r13, r0
    mov.w r0, @(18, r15)
    mov.w @(2, r13), r0
    extu.w r0, r0
    mov.l r0, @-r15
    mov.b @(4, r15), r0
    mov r0, r4
    jsr @r8
    mov #0x37, r5
    bra .L_0602C654
    add #0x4, r15
.L_0602C5EE:
    tst r10, r10
    bf .L_0602C638
    mov r13, r5
    mov.w @r5, r3
    mov r14, r7
    mov.w r3, @r4
    mov #0x23, r6
    mov.w @r5, r0
    mov.w r0, @(18, r15)
    mov.w @(2, r13), r0
    extu.w r0, r0
    mov.l r0, @-r15
    mov.b @(4, r15), r0
    mov r0, r4
    bra .L_0602C64E
    mov #0x37, r5
.L_wpool_0602C60E:
    .2byte 0x0090
.L_wpool_0602C610:
    .2byte 0x00A0
    .2byte 0xFFFF
    .balign 4
.L_draw_number_0602C614:
    .4byte draw_number
.L_draw_picture_0602C618:
    .4byte draw_picture
.L_pool_0602C61C:
    .4byte CHARS_TEXT
.L_pool_0602C620:
    .4byte MAP_NBG2
.L_select_state_0602C624:
    .4byte select_state
.L_pool_0602C628:
    .4byte SELECT_SEC_MAP
.L_pool_0602C62C:
    .4byte SELECT_ARROW_UP_MAP
.L_pool_0602C630:
    .4byte SELECT_ARROW_DOWN_MAP
.L_clear_box_0602C634:
    .4byte clear_box
.L_0602C638:
    mov.w @r13, r2
    mov r14, r7
    mov.w r2, @r4
    mov #0x23, r6
    mov.w @(4, r13), r0
    mov #0x37, r5
    mov.w r0, @(18, r15)
    neg r10, r4
    mov.w @(2, r13), r0
    extu.w r0, r0
    mov.l r0, @-r15
.L_0602C64E:
    jsr @r8
    nop
    add #0x4, r15
.L_0602C654:
    mov.w @(2, r13), r0
    mov #0x7, r3
    mov.l .L_pool_0602C7C8, r4
    mov #0x23, r7
    extu.w r0, r0
    mov #0x3E, r6
    mov.l r0, @-r15
    mov.l r11, @-r15
    mov.l r12, @-r15
    mov.l r3, @-r15
    jsr @r9
    mov r14, r5
    mov r15, r2
    add #0x20, r2
    mov.l r2, @(16, r15)
    mov r14, r7
    mov.w @r2, r3
    mov #0x1B, r6
    extu.w r3, r3
    mov #0x41, r5
    mov.l r3, @-r15
    jsr @r8
    mov #0x1, r4
    mov #0x1B, r7
    mov.l .L_pool_0602C7CC, r4
    mov #0x37, r6
    mov.l @(20, r15), r2
    mov.w @r2, r3
    extu.w r3, r3
    mov #0xC, r2
    mov.l r3, @-r15
    mov.l r11, @-r15
    mov.l r12, @-r15
    mov.l r2, @-r15
    jsr @r9
    mov r14, r5
    mov r15, r3
    add #0x36, r3
    mov.l r3, @(36, r15)
    mov r14, r7
    mov.w @r3, r2
    mov #0x2B, r6
    extu.w r2, r2
    mov #0x41, r5
    mov.l r2, @-r15
    jsr @r8
    mov #0x2, r4
    mov #0x2B, r7
    mov.l .L_pool_0602C7CC, r4
    mov #0x37, r6
    mov.l @(40, r15), r3
    mov.w @r3, r2
    extu.w r2, r2
    mov #0xC, r3
    mov.l r2, @-r15
    mov.l r11, @-r15
    mov.l r12, @-r15
    mov.l r3, @-r15
    jsr @r9
    mov r14, r5
    mov.l .L_pool_0602C7D0, r4
    mov r13, r2
    add #0x4, r2
    mov #0x1F, r7
    mov.l r2, @(56, r15)
    mov #0x3E, r6
    mov.w @r2, r3
    extu.w r3, r3
    mov.l r3, @-r15
    mov.l r11, @-r15
    mov.l r12, @-r15
    mov.l r12, @-r15
    jsr @r9
    mov r14, r5
    mov.l .L_pool_0602C7D4, r4
    mov #0x48, r0
    mov.l @(r0, r15), r2
    mov #0x27, r7
    mov.w @r2, r3
    mov #0x3E, r6
    extu.w r3, r3
    mov.l r3, @-r15
    mov.l r11, @-r15
    mov.l r12, @-r15
    mov.l r12, @-r15
    jsr @r9
    mov r14, r5
    mov.l .L_number_highest_0602C7D8, r3
    mov.b @r3, r2
    cmp/eq r2, r10
    bf/s .L_0602C726
    add #0x58, r15
    mov.w @(2, r13), r0
    mov #0x22, r7
    extu.w r0, r0
    mov #0x41, r6
    mov.l r0, @-r15
    mov #0x1F, r5
    mov.l r14, @-r15
    mov #0x3C, r4
.L_0602C71C:
    mov.l .L_clear_box_0602C7DC, r2
    jsr @r2
    nop
    bra .L_0602C744
    add #0x8, r15
.L_0602C726:
    mov.l .L_number_lowest_0602C7E0, r1
    mov.b @r1, r2
    cmp/eq r2, r10
    bf .L_0602C744
    mov #0x2A, r7
    mov.l .L_clear_box_0602C7DC, r2
    mov #0x41, r6
    mov.w @(2, r13), r0
    mov #0x27, r5
    extu.w r0, r0
    mov.l r0, @-r15
    mov.l r14, @-r15
    jsr @r2
    mov #0x3C, r4
    add #0x8, r15
.L_0602C744:
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
