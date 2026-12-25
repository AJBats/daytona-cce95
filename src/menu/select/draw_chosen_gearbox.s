/* draw_chosen_gearbox: CCE's 0602FCAE-0602FE93
 * Draws only the gearbox player r4 has chosen. */
    .global draw_chosen_gearbox
draw_chosen_gearbox:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x14, r15
    bsr clear_gearboxes
    mov r4, r13
    mov.l .L_pool_0602FD34, r14
    mov #0x0, r0
    mov.l .L_secret_cars_open_0602FD38, r3
    exts.b r13, r2
    mov.l r2, @(4, r15)
    add r2, r14
    mov.b @r3, r5
    extu.b r5, r4
    mov.l .L_DAT_0603F61C_0602FD3C, r3
    shll2 r4
    mov.b @r14, r1
    add r3, r4
    extu.b r5, r3
    add #0x7, r3
    cmp/gt r3, r0
    addc r0, r3
    shar r3
    cmp/ge r3, r1
    bt/s .L_0602FCF0
    exts.b r13, r5
    bra .L_0602FCF6
    mov.l @r4, r7
.L_0602FCF0:
    mov.l @r4, r7
    mov.l .L_pool_0602FD40, r3
    add r3, r7
.L_0602FCF6:
    tst r5, r5
    mov.l .L_menu_state_0602FD48, r3
    mov.b @r3, r2
    mov.l r2, @r15
    bf .L_0602FD74
    mov #0x10, r0
    mov.w r0, @(16, r15)
    mov.l r2, @r15
    mov r2, r0
    cmp/eq #0xC, r0
    bt .L_0602FD12
    mov.l @r15, r0
    cmp/eq #0xD, r0
    bf .L_0602FD70
.L_0602FD12:
    bra .L_0602FD7A
    mov #0x32, r6
    .2byte 0xFFFF
    .balign 4
.L_pool_0602FD18:
    .4byte SELECT_HORSE_1_SIZE
.L_pool_0602FD1C:
    .4byte SELECT_HORSE_1_CHARS
.L_pool_0602FD20:
    .4byte SELECT_HORSE_1_MAP
.L_pool_0602FD24:
    .4byte SELECT_HORSE_2_SIZE
.L_pool_0602FD28:
    .4byte SELECT_HORSE_2_CHARS
.L_pool_0602FD2C:
    .4byte SELECT_HORSE_2_MAP
.L_put_box_256_0602FD30:
    .4byte put_box_256
.L_pool_0602FD34:
    .4byte SHARED_CAR_1
.L_secret_cars_open_0602FD38:
    .4byte secret_cars_open
.L_DAT_0603F61C_0602FD3C:
    .4byte DAT_0603F61C
.L_pool_0602FD40:
    .4byte 0x0000FFFD
.L_pool_0602FD44:
    .4byte SHARED_GEARBOX_1
.L_menu_state_0602FD48:
    .4byte menu_state
.L_pool_0602FD4C:
    .4byte MAP_NBG2
.L_draw_picture_0602FD50:
    .4byte draw_picture
.L_pool_0602FD54:
    .4byte SELECT_AT_MAP
.L_pool_0602FD58:
    .4byte SHARED_MENU_PLAYER
.L_pool_0602FD5C:
    .4byte CHARS_TEXT
.L_pool_0602FD60:
    .4byte SELECT_MT_MAP
.L_pool_0602FD64:
    .4byte CHARS_OTHER_CONSOLE
.L_pool_0602FD68:
    .4byte LINKED_AT_MAP
.L_pool_0602FD6C:
    .4byte LINKED_MT_MAP
.L_0602FD70:
    bra .L_0602FD7A
    mov #0x4D, r6
.L_0602FD74:
    mov #0x30, r0
    mov #0x4C, r6
    mov.w r0, @(16, r15)
.L_0602FD7A:
    mov #0x3, r10
    mov.l .L_pool_0602FEE8, r3
    extu.w r7, r11
    mov.l .L_pool_0602FEEC, r4
    mov.l .L_draw_picture_0602FEE0, r8
    mov.l .L_pool_0602FEE4, r9
    mov.l @(4, r15), r2
    mov.l .L_pool_0602FEF0, r1
    add r3, r2
    mov.l r2, @(8, r15)
    mov.w @(16, r15), r0
    mov.l r1, @(12, r15)
    mov r0, r13
    mov.l @r15, r0
    extu.w r13, r13
    cmp/eq #0xD, r0
    bf/s .L_0602FE38
    extu.w r6, r12
    mov.l .L_pool_0602FEF4, r1
    mov.l @(8, r15), r3
    mov.b @r3, r3
    tst r3, r3
    bf/s .L_0602FDEE
    mov.b @r1, r6
    cmp/eq r5, r6
    bf .L_0602FDCA
    mov #0x5, r3
    mov.l r13, @-r15
    mov r12, r6
    mov.l .L_pool_0602FEF8, r0
    mov.l r0, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    mov.b @r14, r7
    mov r7, r2
    shll r7
    add r2, r7
    add r11, r7
    bra .L_0602FDE6
    mov r9, r5
.L_0602FDCA:
    mov #0x5, r3
    mov.l .L_pool_0602FF00, r4
    mov r12, r6
    mov.l r13, @-r15
    mov r9, r5
    mov.l .L_pool_0602FEFC, r0
    mov.l r0, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    mov.b @r14, r7
    mov r7, r2
    shll r7
    add r2, r7
    add r11, r7
.L_0602FDE6:
    jsr @r8
    nop
    bra .L_0602FE80
    add #0x10, r15
.L_0602FDEE:
    cmp/eq r5, r6
    bf .L_0602FE12
    mov #0x5, r2
    mov.l r13, @-r15
    mov r12, r6
    mov.l .L_pool_0602FEF8, r3
    mov.l r3, @-r15
    mov.l r10, @-r15
    mov.l r2, @-r15
    mov.b @r14, r7
    mov r7, r1
    mov.l @(28, r15), r4
    shll r7
    add r1, r7
    add r11, r7
    add #0x3, r7
    bra .L_0602FE30
    mov r9, r5
.L_0602FE12:
    mov #0x5, r3
    mov.l .L_pool_0602FF04, r4
    mov r12, r6
    mov.l r13, @-r15
    mov r9, r5
    mov.l .L_pool_0602FEFC, r0
    mov.l r0, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    mov.b @r14, r7
    mov r7, r2
    shll r7
    add r2, r7
    add r11, r7
    add #0x3, r7
.L_0602FE30:
    jsr @r8
    nop
    bra .L_0602FE80
    add #0x10, r15
.L_0602FE38:
    mov.l @(8, r15), r1
    mov.b @r1, r3
    tst r3, r3
    bf .L_0602FE5C
    mov.l r13, @-r15
    mov #0x5, r1
    mov.l .L_pool_0602FEF8, r3
    mov r12, r6
    mov.l r3, @-r15
    mov.l r10, @-r15
    mov.l r1, @-r15
    mov.b @r14, r7
    mov r7, r2
    shll r7
    add r2, r7
    add r11, r7
    bra .L_0602FE7A
    mov r9, r5
.L_0602FE5C:
    mov.l r13, @-r15
    mov #0x5, r3
    mov.l .L_pool_0602FEF8, r1
    mov r12, r6
    mov.l r1, @-r15
    mov r9, r5
    mov.l r10, @-r15
    mov.l r3, @-r15
    mov.b @r14, r7
    mov r7, r2
    mov.l @(28, r15), r4
    shll r7
    add r2, r7
    add r11, r7
    add #0x3, r7
.L_0602FE7A:
    jsr @r8
    nop
    add #0x10, r15
.L_0602FE80:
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
