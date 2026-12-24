/* FUN_0600EA10: CCE's 0600EA10-0600EC25 */
    .global FUN_0600EA10
FUN_0600EA10:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x0, r12
    mov.l .L_DAT_060136F0_0600EAE0, r3
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_DAT_060136EC_0600EADC, r14
    add #-0x18, r15
    mov.l .L_DAT_060136E8_0600EAE4, r13
    mov.l r5, @(4, r15)
    mov.l r4, @r14
    mov.l r12, @r3
    mov.l .L_FUN_06010040_0600EAE8, r2
    jsr @r2
    mov.l r12, @r13
    mov.l @(4, r15), r4
    bsr FUN_0600E9E8
    nop
    mov r15, r4
    add #0xC, r4
    bsr FUN_0600F0E6
    nop
    mov.l @r13, r4
    tst r4, r4
    bt .L_0600EA4E
    bra .L_0600EC12
    mov r4, r0
.L_0600EA4E:
    mov #0xF, r11
    mov r15, r0
    add #0xC, r0
    mov.b @r0, r0
    extu.b r0, r0
    and r11, r0
    cmp/eq #0x9, r0
    bf .L_0600EA62
    bra .L_0600EC12
    mov #-0xA, r0
.L_0600EA62:
    mov.l .L_FUN_0600C982_0600EAEC, r2
    jsr @r2
    nop
    mov.l .L_FUN_06009DC6_0600EAF0, r3
    mov #0xF, r7
    mov #0x4, r6
    mov #0x0, r5
    jsr @r3
    mov r5, r4
    mov.l r0, @r15
    tst r0, r0
    bt .L_0600EA7E
    bra .L_0600EC12
    mov #-0x2, r0
.L_0600EA7E:
    mov r12, r10
    mov.l .L_FUN_06010850_0600EAF4, r9
.L_0600EA82:
    mov #-0x1, r5
    jsr @r9
    mov #0x0, r4
    mov.l r0, @r15
    tst r0, r0
    bt .L_0600EAA2
    mov.l @r15, r0
    cmp/eq #-0x1, r0
    bf .L_0600EA9A
    mov.l .L_pool_0600EAF8, r2
    cmp/gt r2, r10
    bf .L_0600EA9E
.L_0600EA9A:
    bra .L_0600EC12
    mov #-0x2, r0
.L_0600EA9E:
    bra .L_0600EA82
    add #0x1, r10
.L_0600EAA2:
    mov.l @r14, r3
    mov.l .L_pool_0600EAF8, r2
    mov.l r2, @(60, r3)
    bra .L_0600EABC
    nop
.L_0600EAAC:
    mov.l @r14, r1
    mov.l @(60, r1), r3
    add #-0x1, r3
    tst r3, r3
    bf/s .L_0600EABC
    mov.l r3, @(60, r1)
    bra .L_0600EC12
    mov #-0x2, r0
.L_0600EABC:
    mov.l .L_FUN_0601001A_0600EAFC, r3
    jsr @r3
    mov #0x40, r4
    tst r0, r0
    bt .L_0600EAAC
    mov.l @r14, r3
    mov.l .L_FUN_0600A01A_0600EB00, r2
    mov.l r12, @(60, r3)
    jsr @r2
    mov #-0x19, r4
    mov.w .L_wpool_0600EAD8, r8
    mov r12, r9
    bra .L_0600EB54
    mov r12, r10
.L_wpool_0600EAD8:
    .2byte 0xFBFF
    .2byte 0xFFFF
    .balign 4
.L_DAT_060136EC_0600EADC:
    .4byte DAT_060136EC
.L_DAT_060136F0_0600EAE0:
    .4byte DAT_060136F0
.L_DAT_060136E8_0600EAE4:
    .4byte DAT_060136E8
.L_FUN_06010040_0600EAE8:
    .4byte FUN_06010040
.L_FUN_0600C982_0600EAEC:
    .4byte FUN_0600C982
.L_FUN_06009DC6_0600EAF0:
    .4byte FUN_06009DC6
.L_FUN_06010850_0600EAF4:
    .4byte FUN_06010850
.L_pool_0600EAF8:
    .4byte 0x00030000
.L_FUN_0601001A_0600EAFC:
    .4byte FUN_0601001A
.L_FUN_0600A01A_0600EB00:
    .4byte FUN_0600A01A
.L_0600EB04:
    mov.w .L_wpool_0600EBD0, r4
    mov.l .L_FUN_0601001A_0600EBD8, r2
    jsr @r2
    nop
    tst r0, r0
    bt .L_0600EB54
    mov.l .L_FUN_0600A01A_0600EBDC, r2
    jsr @r2
    mov r8, r4
    add #0x1, r9
    mov.w .L_wpool_0600EBD2, r3
    cmp/gt r3, r9
    bf .L_0600EB22
    bra .L_0600EC12
    mov #-0x2, r0
.L_0600EB22:
    mov r15, r4
    add #0xC, r4
    bsr FUN_0600F0E6
    nop
    mov.l @r13, r0
    tst r0, r0
    bt .L_0600EB34
    bra .L_0600EC12
    mov.l @r13, r0
.L_0600EB34:
    mov r15, r0
    add #0xC, r0
    mov.b @r0, r0
    extu.b r0, r0
    and r11, r0
    cmp/eq #0x1, r0
    bt .L_0600EB52
    cmp/eq #0x2, r0
    bt .L_0600EB52
    cmp/eq #0x9, r0
    bt .L_0600EB4E
    bra .L_0600EB54
    nop
.L_0600EB4E:
    bra .L_0600EC12
    mov #-0xA, r0
.L_0600EB52:
    mov #0x1, r10
.L_0600EB54:
    tst r10, r10
    bt .L_0600EB04
    mov.l .L_FUN_06009EBA_0600EBE0, r3
    mov r15, r4
    jsr @r3
    nop
    mov.l .L_DAT_06013620_0600EBE4, r3
    mov.l @r3, r11
    mov.w .L_wpool_0600EBD4, r2
    add r2, r11
    mov.l .L_FUN_06009D40_0600EBE8, r1
    jsr @r1
    mov r11, r4
    tst r0, r0
    mov.l r0, @r15
    bt .L_0600EB78
    bra .L_0600EC12
    mov #-0x2, r0
.L_0600EB78:
    mov.l .L_FUN_06009D84_0600EBEC, r3
    mov r15, r5
    add #0x8, r5
    jsr @r3
    mov #0x0, r4
    mov r15, r5
    mov.l .L_FUN_06009D84_0600EBEC, r3
    mov r15, r4
    add #0x8, r5
    add #0x8, r4
    mov.b @r4, r4
    jsr @r3
    extu.b r4, r4
    mov r15, r0
    mov.l .L_pool_0600EBF0, r2
    add #0x8, r0
    mov.b @r0, r0
    extu.b r0, r0
    add #-0x1, r0
    shll2 r0
    mov.l @(r0, r11), r3
    tst r2, r3
    bf .L_0600EBAA
    bra .L_0600EC12
    mov #-0xF, r0
.L_0600EBAA:
    mov.w .L_wpool_0600EBD6, r5
    mov.l .L_FUN_06010616_0600EBF4, r3
    mov r5, r4
    jsr @r3
    add #-0x3, r4
    mov.l r0, @r15
    mov.l @r14, r3
    mov.l .L_pool_0600EBF8, r2
    mov.l r2, @(60, r3)
    bra .L_0600EBFC
    nop
.L_0600EBC0:
    mov.l @r14, r1
    mov.l @(60, r1), r3
    add #-0x1, r3
    tst r3, r3
    bf/s .L_0600EBFC
    mov.l r3, @(60, r1)
    bra .L_0600EC12
    mov #-0x2, r0
.L_wpool_0600EBD0:
    .2byte 0x0400
.L_wpool_0600EBD2:
    .2byte 0x0258
.L_wpool_0600EBD4:
    .2byte 0x0460
.L_wpool_0600EBD6:
    .2byte 0x00FF
    .balign 4
.L_FUN_0601001A_0600EBD8:
    .4byte FUN_0601001A
.L_FUN_0600A01A_0600EBDC:
    .4byte FUN_0600A01A
.L_FUN_06009EBA_0600EBE0:
    .4byte FUN_06009EBA
.L_DAT_06013620_0600EBE4:
    .4byte DAT_06013620
.L_FUN_06009D40_0600EBE8:
    .4byte FUN_06009D40
.L_FUN_06009D84_0600EBEC:
    .4byte FUN_06009D84
.L_pool_0600EBF0:
    .4byte 0x40000000
.L_FUN_06010616_0600EBF4:
    .4byte FUN_06010616
.L_pool_0600EBF8:
    .4byte 0x00030000
.L_0600EBFC:
    mov.l .L_FUN_0601001A_0600EDF4, r3
    jsr @r3
    mov #0x40, r4
    tst r0, r0
    bt .L_0600EBC0
    mov.l @r14, r3
    mov.l r12, @(60, r3)
    mov.l @r14, r4
    bsr FUN_0600F0E6
    add #0x40, r4
    mov.l @r13, r0
.L_0600EC12:
    add #0x18, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
