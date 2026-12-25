/* draw_car_cursor: CCE's 0602FF6A-06030103
 * Draws player r4's mark beside the car names. */
    .global draw_car_cursor
draw_car_cursor:
    extu.b r4, r4
    mov.l r14, @-r15
    tst r4, r4
    mov.l .L_DAT_0603F61C_0603003C, r0
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x3, r12
    mov.l .L_pool_0603002C, r13
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_secret_cars_open_06030038, r9
    add #-0x4, r15
    mov.l .L_pool_06030040, r8
    mov.b @r9, r14
    mov.l .L_draw_picture_06030044, r10
    mov.b r14, @r15
    mov.w .L_wpool_0603002A, r11
    extu.b r14, r14
    mov.l .L_menu_state_06030048, r3
    shll2 r14
    mov.l .L_car_cursor_rows_0603004C, r5
    mov.l @(r0, r14), r14
    mov.b @r3, r7
    bf/s .L_06030060
    mov r8, r6
    mov r7, r0
    cmp/eq #0xD, r0
    bf .L_0602FFEA
    mov.l .L_pool_06030034, r2
    mov.b @r2, r0
    cmp/eq #0x1, r0
    bf .L_0602FFEA
    mov.l r5, @r15
    mov.b @r6, r3
    mov r3, r2
    shll r3
    add r2, r3
    add r14, r3
    mov.l r3, @r5
    mov #0x39, r6
    mov.b @r9, r7
    mov r14, r5
    extu.b r7, r7
    add #0x8, r7
    mov r7, r3
    shll r7
    add r3, r7
    add r14, r7
    bsr recolour_box
    mov #0x37, r4
    mov.l r11, @-r15
    mov #0x37, r6
    mov.l .L_pool_06030054, r4
    mov.l .L_pool_06030050, r3
    mov.l r3, @-r15
    mov.l r12, @-r15
    mov.l r12, @-r15
    mov.l @(16, r15), r7
    mov.l @r7, r7
    bra .L_060300AA
    mov r13, r5
.L_0602FFEA:
    mov #0x39, r6
    mov.l .L_clear_box_06030030, r2
    mov r14, r5
    mov.l r11, @-r15
    mov.l r13, @-r15
    mov.b @(8, r15), r0
    mov r0, r7
    extu.b r7, r7
    add #0x8, r7
    mov r7, r3
    shll r7
    add r3, r7
    add r14, r7
    jsr @r2
    mov #0x37, r4
    mov.l r11, @-r15
    mov #0x37, r6
    mov.l .L_pool_0603005C, r4
    mov.l .L_pool_06030058, r3
    mov.l r3, @-r15
    mov.l r12, @-r15
    mov.l r12, @-r15
    mov.b @r8, r7
    mov r7, r2
    shll r7
    add r2, r7
    add r14, r7
    jsr @r10
    mov r13, r5
    bra .L_060300F0
    add #0x18, r15
.L_wpool_06030028:
    .2byte 0x0090
.L_wpool_0603002A:
    .2byte 0x0080
    .balign 4
.L_pool_0603002C:
    .4byte MAP_NBG2
.L_clear_box_06030030:
    .4byte clear_box
.L_pool_06030034:
    .4byte SHARED_MENU_PLAYER
.L_secret_cars_open_06030038:
    .4byte secret_cars_open
.L_DAT_0603F61C_0603003C:
    .4byte DAT_0603F61C
.L_pool_06030040:
    .4byte SHARED_CAR_1
.L_draw_picture_06030044:
    .4byte draw_picture
.L_menu_state_06030048:
    .4byte menu_state
.L_car_cursor_rows_0603004C:
    .4byte car_cursor_rows
.L_pool_06030050:
    .4byte CHARS_OTHER_CONSOLE
.L_pool_06030054:
    .4byte LINKED_CURSOR_1_MAP
.L_pool_06030058:
    .4byte CHARS_TEXT
.L_pool_0603005C:
    .4byte SELECT_CURSOR_1_MAP
.L_06030060:
    mov r7, r0
    cmp/eq #0xD, r0
    bf .L_060300B2
    mov.l .L_pool_060302C8, r2
    mov.b @r2, r1
    tst r1, r1
    bf .L_060300B2
    add #0x4, r5
    mov.l r5, @r15
    mov.b @(1, r6), r0
    mov r0, r3
    shll r0
    add r3, r0
    add r14, r0
    mov.l r0, @r5
    mov #0x4A, r6
    mov.b @r9, r7
    mov r14, r5
    extu.b r7, r7
    add #0x8, r7
    mov r7, r3
    shll r7
    add r3, r7
    add r14, r7
    bsr recolour_box
    mov #0x48, r4
    mov.l r11, @-r15
    mov #0x3, r2
    mov.l .L_pool_060302D0, r4
    mov #0x48, r6
    mov.l .L_pool_060302CC, r3
    mov r13, r5
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.l r2, @-r15
    mov.l @(16, r15), r7
    mov.l @r7, r7
.L_060300AA:
    jsr @r10
    nop
    bra .L_060300F0
    add #0x10, r15
.L_060300B2:
    mov #0x4A, r6
    mov.l .L_clear_box_060302D4, r2
    mov r14, r5
    mov.l r11, @-r15
    mov.l r13, @-r15
    mov.b @(8, r15), r0
    mov r0, r7
    extu.b r7, r7
    add #0x8, r7
    mov r7, r3
    shll r7
    add r3, r7
    add r14, r7
    jsr @r2
    mov #0x48, r4
    mov.l r11, @-r15
    mov #0x48, r6
    mov.l .L_pool_060302DC, r4
    mov.l .L_pool_060302D8, r3
    mov.l r3, @-r15
    mov.l r12, @-r15
    mov.l r12, @-r15
    mov.b @(1, r8), r0
    mov r0, r2
    shll r0
    add r2, r0
    mov r0, r7
    add r14, r7
    jsr @r10
    mov r13, r5
    add #0x18, r15
.L_060300F0:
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
