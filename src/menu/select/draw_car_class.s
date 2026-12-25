/* draw_car_class: CCE's 0603029A-060303D7
 * Draws one of four words per player by the car: one for 0, 1 and 7, one for 2 and 6, one for 3-5,
 * one for the secret cars. What they say is not in the code. */
    .global draw_car_class
draw_car_class:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0xC, r15
    bsr clear_car_class
    nop
    mov.l .L_menu_state_060302E8, r2
    mov #0x0, r5
    mov.b @r2, r0
    cmp/eq #0xC, r0
    bt/s .L_060302C2
    mov r0, r4
    mov r4, r0
    cmp/eq #0xD, r0
    bf .L_060302FC
.L_060302C2:
    bra .L_060302FE
    mov r5, r11
    .2byte 0xFFFF
    .balign 4
.L_pool_060302C8:
    .4byte SHARED_MENU_PLAYER
.L_pool_060302CC:
    .4byte CHARS_OTHER_CONSOLE
.L_pool_060302D0:
    .4byte LINKED_CURSOR_2_MAP
.L_clear_box_060302D4:
    .4byte clear_box
.L_pool_060302D8:
    .4byte CHARS_TEXT
.L_pool_060302DC:
    .4byte SELECT_CURSOR_2_MAP
.L_pool_060302E0:
    .4byte MAP_NBG2
.L_clear_mirror_mark_060302E4:
    .4byte clear_mirror_mark
.L_menu_state_060302E8:
    .4byte menu_state
.L_pool_060302EC:
    .4byte SHARED_CAR_1
.L_pool_060302F0:
    .4byte SELECT_STAR_MAP
.L_draw_picture_060302F4:
    .4byte draw_picture
.L_DAT_0603F62C_060302F8:
    .4byte DAT_0603F62C
.L_060302FC:
    mov #0x9, r11
.L_060302FE:
    mov r5, r4
    mov.l .L_pool_0603032C, r8
    mov #0x2, r12
    mov.l .L_pool_06030330, r9
    mov r15, r14
    mov.l .L_pool_06030334, r10
    add #0x4, r14
    mov r14, r13
    mov r14, r5
    mov r14, r7
    mov r14, r6
.L_06030314:
    mov.l .L_pool_06030338, r0
    mov.b @(r0, r4), r0
    mov #0xB, r1
    cmp/hs r1, r0
    bt .L_06030366
    shll r0
    mov r0, r1
    mova DAT_0603033C, r0
    mov.w @(r0, r1), r0
    braf r0
    nop
.L_base_0603032A:
    .2byte 0xFFFF
    .balign 4
.L_pool_0603032C:
    .4byte SELECT_SPECIAL_MAP
.L_pool_06030330:
    .4byte SELECT_NORMAL_MAP
.L_pool_06030334:
    .4byte SELECT_EXPERT_MAP
.L_pool_06030338:
    .4byte SHARED_CAR_1
    .balign 4
DAT_0603033C:
    .2byte .L_0603035C - .L_base_0603032A
    .2byte .L_0603035C - .L_base_0603032A
    .2byte .L_06030352 - .L_base_0603032A
    .2byte .L_06030360 - .L_base_0603032A
    .2byte .L_06030360 - .L_base_0603032A
    .2byte .L_06030360 - .L_base_0603032A
    .2byte .L_06030352 - .L_base_0603032A
    .2byte .L_0603035C - .L_base_0603032A
    .2byte .L_06030364 - .L_base_0603032A
    .2byte .L_06030364 - .L_base_0603032A
    .2byte .L_06030364 - .L_base_0603032A
.L_06030352:
    mov r4, r0
    mov.l .L_pool_06030584, r3
    shll2 r0
    bra .L_06030366
    mov.l r3, @(r0, r14)
.L_0603035C:
    bra .L_06030366
    mov.l r9, @r6
.L_06030360:
    bra .L_06030366
    mov.l r10, @r7
.L_06030364:
    mov.l r8, @r5
.L_06030366:
    add #0x1, r4
    add #0x4, r5
    add #0x4, r7
    cmp/ge r12, r4
    bf/s .L_06030314
    add #0x4, r6
    mov #0x60, r3
    mov.l .L_pool_06030588, r2
    mov #0x3, r1
    mov.l .L_pool_0603058C, r5
    mov #0x21, r7
    mov.l r3, @-r15
    exts.b r11, r6
    mov.l r2, @-r15
    mov #0xF, r3
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l r6, @(16, r15)
    add #0x4, r6
    mov.l .L_draw_picture_06030590, r2
    jsr @r2
    mov.l @r13, r4
    add #0x10, r15
    mov.l .L_menu_state_06030594, r3
    mov.b @r3, r0
    cmp/eq #0xC, r0
    bt/s .L_060303A4
    mov r0, r4
    mov r4, r0
    cmp/eq #0xD, r0
    bf .L_060303C4
.L_060303A4:
    mov.l .L_pool_06030588, r2
    mov #0x3, r1
    mov.l .L_pool_0603058C, r5
    mov #0x60, r3
    mov.l r3, @-r15
    mov #0x21, r7
    mov.l r2, @-r15
    mov #0xF, r3
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l @(16, r15), r6
    add #0x15, r6
    mov.l .L_draw_picture_06030590, r2
    jsr @r2
    mov.l @(4, r14), r4
    add #0x10, r15
.L_060303C4:
    add #0xC, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
