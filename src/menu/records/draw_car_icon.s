/* draw_car_icon: CCE's 06034948-06034AEB
 * Draws the small picture of car r4 (0-0A) at column r6, row r7. */
    .global draw_car_icon
draw_car_icon:
    mov.l r14, @-r15
    extu.w r7, r14
    mov.l .L_pool_06034990, r0
    mov.l r13, @-r15
    mov.l r12, @-r15
    extu.w r6, r13
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov #0x3, r10
    mov.l .L_pool_06034988, r11
    mov r5, r9
    mov.l .L_draw_picture_0603498C, r12
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    mov.w .L_wpool_06034984, r8
    mov.l r0, @r15
    exts.b r4, r0
    mov #0xB, r1
    cmp/hs r1, r0
    bf .L_06034978
    bra .L_06034A92
    nop
.L_06034978:
    shll r0
    mov r0, r1
    mova DAT_06034994, r0
    mov.w @(r0, r1), r0
    braf r0
    nop
.L_base_06034984:
.L_wpool_06034984:
    .2byte 0x00A0
    .2byte 0xFFFF
    .balign 4
.L_pool_06034988:
    .4byte CHARS_TEXT
.L_draw_picture_0603498C:
    .4byte draw_picture
.L_pool_06034990:
    .4byte REC_HORSE_2_MAP
    .balign 4
DAT_06034994:
    .2byte .L_060349AA - .L_base_06034984
    .2byte .L_060349BE - .L_base_06034984
    .2byte .L_060349D2 - .L_base_06034984
    .2byte .L_060349E8 - .L_base_06034984
    .2byte .L_060349FE - .L_base_06034984
    .2byte .L_06034A14 - .L_base_06034984
    .2byte .L_06034A2A - .L_base_06034984
    .2byte .L_06034A3E - .L_base_06034984
    .2byte .L_06034A7E - .L_base_06034984
    .2byte .L_06034A52 - .L_base_06034984
    .2byte .L_06034A68 - .L_base_06034984
.L_060349AA:
    mov #0x5, r3
    mov.l .L_pool_06034AC4, r4
    mov r14, r7
    mov.l r8, @-r15
    mov r13, r6
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    bra .L_06034AA6
    mov r9, r5
.L_060349BE:
    mov #0x5, r3
    mov.l .L_pool_06034AC8, r4
    mov r14, r7
    mov.l r8, @-r15
    mov r13, r6
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    bra .L_06034AA6
    mov r9, r5
.L_060349D2:
    mov #0x5, r2
    mov.l .L_pool_06034ACC, r4
    mov r14, r7
    mov.w .L_wpool_06034ABE, r3
    mov r13, r6
    mov.l r3, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r2, @-r15
    bra .L_06034AA6
    mov r9, r5
.L_060349E8:
    mov.w .L_wpool_06034AC0, r2
    mov #0x5, r3
    mov.l .L_pool_06034AD0, r4
    mov r14, r7
    mov.l r2, @-r15
    mov r13, r6
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    bra .L_06034AA6
    mov r9, r5
.L_060349FE:
    mov #0x5, r2
    mov.l .L_pool_06034AD4, r4
    mov r14, r7
    mov.w .L_wpool_06034ABE, r3
    mov r13, r6
    mov.l r3, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r2, @-r15
    bra .L_06034AA6
    mov r9, r5
.L_06034A14:
    mov.w .L_wpool_06034AC0, r2
    mov #0x5, r3
    mov.l .L_pool_06034AD8, r4
    mov r14, r7
    mov.l r2, @-r15
    mov r13, r6
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    bra .L_06034AA6
    mov r9, r5
.L_06034A2A:
    mov #0x5, r3
    mov.l .L_pool_06034ADC, r4
    mov r14, r7
    mov.l r8, @-r15
    mov r13, r6
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    bra .L_06034AA6
    mov r9, r5
.L_06034A3E:
    mov #0x5, r3
    mov.l .L_pool_06034AE0, r4
    mov r14, r7
    mov.l r8, @-r15
    mov r13, r6
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    bra .L_06034AA6
    mov r9, r5
.L_06034A52:
    mov #0x5, r2
    mov.l .L_pool_06034AE4, r4
    mov r14, r7
    mov.w .L_wpool_06034AC2, r3
    mov r13, r6
    mov.l r3, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r2, @-r15
    bra .L_06034AA6
    mov r9, r5
.L_06034A68:
    mov.w .L_wpool_06034AC2, r2
    mov #0x5, r3
    mov.l r2, @-r15
    mov r14, r7
    mov.l r11, @-r15
    mov r13, r6
    mov.l r10, @-r15
    mov.l r3, @-r15
    mov.l @(16, r15), r4
    bra .L_06034AA6
    mov r9, r5
.L_06034A7E:
    mov #0x5, r2
    mov.l .L_pool_06034AE8, r4
    mov r14, r7
    mov.l r8, @-r15
    mov r13, r6
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r2, @-r15
    bra .L_06034AA6
    mov r9, r5
.L_06034A92:
    mov #0x5, r3
    mov.w .L_wpool_06034AC2, r2
    mov r14, r7
    mov.l r2, @-r15
    mov r13, r6
    mov.l r11, @-r15
    mov r9, r5
    mov.l r10, @-r15
    mov.l r3, @-r15
    mov.l @(16, r15), r4
.L_06034AA6:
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
.L_wpool_06034ABE:
    .2byte 0x00C0
.L_wpool_06034AC0:
    .2byte 0x00B0
.L_wpool_06034AC2:
    .2byte 0x00D0
    .balign 4
.L_pool_06034AC4:
    .4byte REC_HORNET_MAP
.L_pool_06034AC8:
    .4byte REC_GALLOP_MAP
.L_pool_06034ACC:
    .4byte REC_MAX_MAP
.L_pool_06034AD0:
    .4byte REC_PHOENIX_MAP
.L_pool_06034AD4:
    .4byte REC_ORIOLE_MAP
.L_pool_06034AD8:
    .4byte REC_MAGIC_MAP
.L_pool_06034ADC:
    .4byte REC_WOLF_MAP
.L_pool_06034AE0:
    .4byte REC_BALANCE_MAP
.L_pool_06034AE4:
    .4byte REC_HORSE_1_MAP
.L_pool_06034AE8:
    .4byte REC_DAYTONA_MAP
