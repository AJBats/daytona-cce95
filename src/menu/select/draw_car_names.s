/* draw_car_names: CCE's 0602F53C-0602F79F
 * Draws the names of the cars that are open (8, and up to 3 secret ones), the chosen ones lit. */
    .global draw_car_names
draw_car_names:
    mov.l r14, @-r15
    mov #0x3E, r0
    mov.l .L_secret_cars_open_0602F5D8, r3
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_DAT_0603F61C_0602F5DC, r1
    add #-0x24, r15
    mov.w r0, @(8, r15)
    mov r15, r14
    mov.b @r3, r0
    add #0xC, r14
    extu.b r0, r0
    shll2 r0
    mov.l @(r0, r1), r0
    mov r14, r4
    mov.w r0, @(4, r15)
    mov r4, r6
    mov.l r4, @r15
    add #0x18, r6
    cmp/hs r6, r4
    bt .L_0602F582
    mov.w .L_wpool_0602F5D4, r5
.L_0602F572:
    mov.w r5, @r4
    add #0x2, r4
    mov.w r5, @r4
    add #0x2, r4
    mov.w r5, @r4
    add #0x2, r4
    cmp/hs r6, r4
    bf .L_0602F572
.L_0602F582:
    mov #0x3A, r7
    mov.l .L_pool_0602F5E0, r5
    mov r7, r4
    mov.l .L_menu_state_0602F5E4, r3
    add #0x66, r4
    mov.b @r3, r6
    mov r6, r0
    cmp/eq #0xC, r0
    bf/s .L_0602F5A8
    mov r5, r13
    mov r7, r0
    mov.w r0, @(8, r15)
    mov.b @r13, r0
    shll r0
    mov.w r4, @(r0, r14)
    mov.b @(1, r5), r0
    shll r0
    bra .L_0602F5F2
    mov.w r4, @(r0, r14)
.L_0602F5A8:
    mov r6, r0
    cmp/eq #0xD, r0
    bf .L_0602F5EC
    mov r7, r0
    mov.w .L_wpool_0602F5D6, r6
    mov.w r0, @(8, r15)
    mov.l .L_pool_0602F5E8, r1
    mov.b @r1, r2
    tst r2, r2
    bf .L_0602F5C6
    mov.b @(1, r13), r0
    shll r0
    mov.w r6, @(r0, r14)
    bra .L_0602F5CE
    mov.b @r5, r0
.L_0602F5C6:
    mov.b @r13, r0
    shll r0
    mov.w r6, @(r0, r14)
    mov.b @(1, r5), r0
.L_0602F5CE:
    shll r0
    bra .L_0602F5F2
    mov.w r4, @(r0, r14)
.L_wpool_0602F5D4:
    .2byte 0x0090
.L_wpool_0602F5D6:
    .2byte 0x00D0
    .balign 4
.L_secret_cars_open_0602F5D8:
    .4byte secret_cars_open
.L_DAT_0603F61C_0602F5DC:
    .4byte DAT_0603F61C
.L_pool_0602F5E0:
    .4byte SHARED_CAR_1
.L_menu_state_0602F5E4:
    .4byte menu_state
.L_pool_0602F5E8:
    .4byte SHARED_MENU_PLAYER
.L_0602F5EC:
    mov.b @r13, r0
    shll r0
    mov.w r4, @(r0, r14)
.L_0602F5F2:
    mov #0x3, r11
    mov.l .L_pool_0602F768, r12
    mov.l .L_draw_picture_0602F764, r10
    mov.l .L_pool_0602F76C, r13
    mov.l @r15, r3
    mov.l .L_pool_0602F770, r4
    mov.w @r3, r2
    extu.w r2, r2
    mov #0xE, r3
    mov.l r2, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r3, @-r15
    mov.w @(20, r15), r0
    mov r0, r9
    mov.w @(24, r15), r0
    extu.w r9, r9
    mov r9, r7
    mov r0, r8
    extu.w r8, r8
    mov r8, r6
    jsr @r10
    mov r13, r5
    mov.w @(2, r14), r0
    mov #0xE, r3
    mov.l .L_pool_0602F774, r4
    mov r9, r7
    extu.w r0, r0
    add #0x3, r7
    mov.l r0, @-r15
    mov r8, r6
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r3, @-r15
    jsr @r10
    mov r13, r5
    mov #0xE, r3
    mov.l .L_pool_0602F778, r4
    mov r9, r7
    mov.w @(4, r14), r0
    mov r8, r6
    extu.w r0, r0
    add #0x6, r7
    mov.l r0, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r3, @-r15
    jsr @r10
    mov r13, r5
    mov.w @(6, r14), r0
    mov #0xE, r3
    mov.l .L_pool_0602F77C, r4
    mov r9, r7
    extu.w r0, r0
    add #0x9, r7
    mov.l r0, @-r15
    mov r8, r6
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r3, @-r15
    jsr @r10
    mov r13, r5
    mov #0xE, r3
    mov.l .L_pool_0602F780, r4
    mov r9, r7
    mov.w @(8, r14), r0
    mov r8, r6
    extu.w r0, r0
    add #0xC, r7
    mov.l r0, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r3, @-r15
    jsr @r10
    mov r13, r5
    mov.w @(10, r14), r0
    mov #0xE, r3
    mov.l .L_pool_0602F784, r4
    mov r9, r7
    extu.w r0, r0
    add #0xF, r7
    mov.l r0, @-r15
    mov r8, r6
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r3, @-r15
    jsr @r10
    mov r13, r5
    mov #0xE, r3
    mov.l .L_pool_0602F788, r4
    mov r9, r7
    mov.w @(12, r14), r0
    mov r8, r6
    extu.w r0, r0
    add #0x12, r7
    mov.l r0, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r3, @-r15
    jsr @r10
    mov r13, r5
    mov.l .L_pool_0602F78C, r4
    add #0x70, r15
    mov.w @(14, r14), r0
    mov #0xE, r3
    extu.w r0, r0
    mov r9, r7
    mov.l r0, @-r15
    mov r8, r6
    mov.l r12, @-r15
    add #0x15, r7
    mov.l r11, @-r15
    mov.l r3, @-r15
    jsr @r10
    mov r13, r5
    mov.l .L_secret_cars_open_0602F790, r3
    mov.b @r3, r2
    extu.b r2, r2
    cmp/pl r2
    bf/s .L_0602F700
    add #0x10, r15
    mov.w @(16, r14), r0
    mov #0xE, r2
    mov.l .L_pool_0602F794, r4
    mov r9, r7
    extu.w r0, r0
    add #0x18, r7
    mov.l r0, @-r15
    mov r8, r6
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r2, @-r15
    jsr @r10
    mov r13, r5
    add #0x10, r15
.L_0602F700:
    mov.l .L_secret_cars_open_0602F790, r2
    mov #0x1, r1
    mov.b @r2, r3
    extu.b r3, r3
    cmp/gt r1, r3
    bf .L_0602F728
    mov.w @(18, r14), r0
    mov #0xE, r3
    mov.l .L_pool_0602F798, r4
    mov r9, r7
    extu.w r0, r0
    add #0x1B, r7
    mov.l r0, @-r15
    mov r8, r6
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r3, @-r15
    jsr @r10
    mov r13, r5
    add #0x10, r15
.L_0602F728:
    mov.l .L_secret_cars_open_0602F790, r3
    mov #0x2, r1
    mov.b @r3, r2
    extu.b r2, r2
    cmp/gt r1, r2
    bf .L_0602F750
    mov.w @(20, r14), r0
    mov #0xB, r2
    mov.l .L_pool_0602F79C, r4
    mov r9, r7
    extu.w r0, r0
    add #0x1E, r7
    mov.l r0, @-r15
    mov r8, r6
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r2, @-r15
    jsr @r10
    mov r13, r5
    add #0x10, r15
.L_0602F750:
    add #0x24, r15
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
.L_draw_picture_0602F764:
    .4byte draw_picture
.L_pool_0602F768:
    .4byte CHARS_TEXT
.L_pool_0602F76C:
    .4byte MAP_NBG2
.L_pool_0602F770:
    .4byte SELECT_HORNET_NAME_MAP
.L_pool_0602F774:
    .4byte SELECT_GALLOP_NAME_MAP
.L_pool_0602F778:
    .4byte SELECT_MAX_NAME_MAP
.L_pool_0602F77C:
    .4byte SELECT_PHOENIX_NAME_MAP
.L_pool_0602F780:
    .4byte SELECT_ORIOLE_NAME_MAP
.L_pool_0602F784:
    .4byte SELECT_MAGIC_NAME_MAP
.L_pool_0602F788:
    .4byte SELECT_WOLF_NAME_MAP
.L_pool_0602F78C:
    .4byte SELECT_BALANCE_NAME_MAP
.L_secret_cars_open_0602F790:
    .4byte secret_cars_open
.L_pool_0602F794:
    .4byte SELECT_DAYTONA_NAME_MAP
.L_pool_0602F798:
    .4byte SELECT_UMA_NAME_MAP
.L_pool_0602F79C:
    .4byte SELECT_UMA_2_NAME_MAP
