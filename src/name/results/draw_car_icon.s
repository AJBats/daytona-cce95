/* draw_car_icon: CCE's 0602E2B8-0602E45B
 * Draws the small picture of car r4 (0-0A) at column r6, row r7 of the map r5. */
    .global draw_car_icon
draw_car_icon:
    mov.l r14, @-r15
    extu.w r7, r14
    mov.l .L_pool_0602E300, r0
    mov.l r13, @-r15
    mov.l r12, @-r15
    extu.w r6, r13
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov #0x3, r10
    mov.l .L_pool_0602E2F8, r11
    mov r5, r9
    mov.l .L_draw_picture_0602E2FC, r12
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    mov.w .L_wpool_0602E2F4, r8
    mov.l r0, @r15
    exts.b r4, r0
    mov #0xB, r1
    cmp/hs r1, r0
    bf .L_0602E2E8
    bra .L_0602E402
    nop
.L_0602E2E8:
    shll r0
    mov r0, r1
    mova DAT_0602E304, r0
    mov.w @(r0, r1), r0
    braf r0
    nop
.L_base_0602E2F4:
.L_wpool_0602E2F4:
    .2byte 0x00A0
    .2byte 0xFFFF
    .balign 4
.L_pool_0602E2F8:
    .4byte CHARS_TEXT
.L_draw_picture_0602E2FC:
    .4byte draw_picture
.L_pool_0602E300:
    .4byte NAMED_HORSE_2_SMALL_MAP
    .balign 4
DAT_0602E304:
    .2byte .L_0602E31A - .L_base_0602E2F4
    .2byte .L_0602E32E - .L_base_0602E2F4
    .2byte .L_0602E342 - .L_base_0602E2F4
    .2byte .L_0602E358 - .L_base_0602E2F4
    .2byte .L_0602E36E - .L_base_0602E2F4
    .2byte .L_0602E384 - .L_base_0602E2F4
    .2byte .L_0602E39A - .L_base_0602E2F4
    .2byte .L_0602E3AE - .L_base_0602E2F4
    .2byte .L_0602E3EE - .L_base_0602E2F4
    .2byte .L_0602E3C2 - .L_base_0602E2F4
    .2byte .L_0602E3D8 - .L_base_0602E2F4
.L_0602E31A:
    mov #0x5, r3
    mov.l .L_pool_0602E434, r4
    mov r14, r7
    mov.l r8, @-r15
    mov r13, r6
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    bra .L_0602E416
    mov r9, r5
.L_0602E32E:
    mov #0x5, r3
    mov.l .L_pool_0602E438, r4
    mov r14, r7
    mov.l r8, @-r15
    mov r13, r6
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    bra .L_0602E416
    mov r9, r5
.L_0602E342:
    mov #0x5, r2
    mov.l .L_pool_0602E43C, r4
    mov r14, r7
    mov.w .L_wpool_0602E42E, r3
    mov r13, r6
    mov.l r3, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r2, @-r15
    bra .L_0602E416
    mov r9, r5
.L_0602E358:
    mov.w .L_wpool_0602E430, r2
    mov #0x5, r3
    mov.l .L_pool_0602E440, r4
    mov r14, r7
    mov.l r2, @-r15
    mov r13, r6
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    bra .L_0602E416
    mov r9, r5
.L_0602E36E:
    mov #0x5, r2
    mov.l .L_pool_0602E444, r4
    mov r14, r7
    mov.w .L_wpool_0602E42E, r3
    mov r13, r6
    mov.l r3, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r2, @-r15
    bra .L_0602E416
    mov r9, r5
.L_0602E384:
    mov.w .L_wpool_0602E430, r2
    mov #0x5, r3
    mov.l .L_pool_0602E448, r4
    mov r14, r7
    mov.l r2, @-r15
    mov r13, r6
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    bra .L_0602E416
    mov r9, r5
.L_0602E39A:
    mov #0x5, r3
    mov.l .L_pool_0602E44C, r4
    mov r14, r7
    mov.l r8, @-r15
    mov r13, r6
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    bra .L_0602E416
    mov r9, r5
.L_0602E3AE:
    mov #0x5, r3
    mov.l .L_pool_0602E450, r4
    mov r14, r7
    mov.l r8, @-r15
    mov r13, r6
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    bra .L_0602E416
    mov r9, r5
.L_0602E3C2:
    mov #0x5, r2
    mov.l .L_pool_0602E454, r4
    mov r14, r7
    mov.w .L_wpool_0602E432, r3
    mov r13, r6
    mov.l r3, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r2, @-r15
    bra .L_0602E416
    mov r9, r5
.L_0602E3D8:
    mov.w .L_wpool_0602E432, r2
    mov #0x5, r3
    mov.l r2, @-r15
    mov r14, r7
    mov.l r11, @-r15
    mov r13, r6
    mov.l r10, @-r15
    mov.l r3, @-r15
    mov.l @(16, r15), r4
    bra .L_0602E416
    mov r9, r5
.L_0602E3EE:
    mov #0x5, r2
    mov.l .L_pool_0602E458, r4
    mov r14, r7
    mov.l r8, @-r15
    mov r13, r6
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r2, @-r15
    bra .L_0602E416
    mov r9, r5
.L_0602E402:
    mov #0x5, r3
    mov.w .L_wpool_0602E432, r2
    mov r14, r7
    mov.l r2, @-r15
    mov r13, r6
    mov.l r11, @-r15
    mov r9, r5
    mov.l r10, @-r15
    mov.l r3, @-r15
    mov.l @(16, r15), r4
.L_0602E416:
    jsr @r12
    nop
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
.L_wpool_0602E42E:
    .2byte 0x00C0
.L_wpool_0602E430:
    .2byte 0x00B0
.L_wpool_0602E432:
    .2byte 0x00D0
    .balign 4
.L_pool_0602E434:
    .4byte NAMED_HORNET_SMALL_MAP
.L_pool_0602E438:
    .4byte NAMED_GALLOP_SMALL_MAP
.L_pool_0602E43C:
    .4byte NAMED_MAX_SMALL_MAP
.L_pool_0602E440:
    .4byte NAMED_PHOENIX_SMALL_MAP
.L_pool_0602E444:
    .4byte NAMED_ORIOLE_SMALL_MAP
.L_pool_0602E448:
    .4byte NAMED_MAGIC_SMALL_MAP
.L_pool_0602E44C:
    .4byte NAMED_WOLF_SMALL_MAP
.L_pool_0602E450:
    .4byte NAMED_BALANCE_SMALL_MAP
.L_pool_0602E454:
    .4byte NAMED_HORSE_1_SMALL_MAP
.L_pool_0602E458:
    .4byte NAMED_DAYTONA_SMALL_MAP
