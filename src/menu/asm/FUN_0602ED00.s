/* FUN_0602ED00: CCE's 0602ED00-0602F53B */
    .global FUN_0602ED00
FUN_0602ED00:
    mov.l r14, @-r15
    mov #0x0, r14
    mov.l .L_pool_0602EDD8, r1
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0602EDB8, r2
    add #-0xC, r15
    mov.l .L_DAT_0604189C_0602EDC0, r13
    mov r15, r4
    mov.l .L_DAT_060418A1_0602EDC4, r8
    add #0x8, r4
    mov.l .L_DAT_06053972_0602EDC8, r9
    mov r4, r3
    mov.l .L_pool_0602EDCC, r10
    add #0x2, r4
    mov.l .L_pool_0602EDD0, r11
    mov.l r3, @(4, r15)
    mov.w @(4, r2), r0
    mov.w r0, @r3
    mov.l r4, @r15
    mov.l .L_pool_0602EDBC, r3
    mov.l .L_DAT_0605369D_0602EDD4, r12
    mov.w @(4, r3), r0
    mov.l .L_DAT_0604236B_0602EDDC, r2
    mov.w r0, @r4
    mov.b @r2, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt/s .L_0602ED6E
    mov.b @r1, r4
    cmp/eq #0x1, r0
    bt .L_0602EDE4
    cmp/eq #0x2, r0
    bf .L_0602ED52
    bra .L_0602F404
    nop
.L_0602ED52:
    cmp/eq #0x3, r0
    bf .L_0602ED5A
    bra .L_0602F464
    nop
.L_0602ED5A:
    cmp/eq #0x4, r0
    bf .L_0602ED62
    bra .L_0602F4F4
    nop
.L_0602ED62:
    cmp/eq #0x6, r0
    bf .L_0602ED6A
    bra .L_0602F508
    nop
.L_0602ED6A:
    bra .L_0602F508
    nop
.L_0602ED6E:
    mov r4, r0
    cmp/eq #0x3, r0
    bf .L_0602ED7A
    mov.l .L_pool_0602EDE0, r3
    mov.b @r3, r0
    mov.b r0, @r8
.L_0602ED7A:
    mov r14, r0
    mov.b r0, @(1, r12)
    mov.b r0, @r12
    mov.b @r11, r3
    mov.b @r8, r2
    extu.b r2, r2
    add #0x7, r2
    cmp/gt r2, r3
    bf .L_0602ED92
    mov.b @r8, r2
    add #0x7, r2
    mov.b r2, @r11
.L_0602ED92:
    mov.b @(1, r11), r0
    mov.b @r8, r3
    extu.b r3, r3
    add #0x7, r3
    cmp/gt r3, r0
    bf .L_0602EDA4
    mov.b @r8, r0
    add #0x7, r0
    mov.b r0, @(1, r11)
.L_0602EDA4:
    bsr FUN_0602F7A0
    mov.b @r11, r4
    mov.l .L_DAT_0604236B_0602EDDC, r3
    mov #0x1, r2
    mov.w .L_wpool_0602EDB4, r1
    mov.b r2, @r3
    bra .L_0602F508
    mov.l r1, @r13
.L_wpool_0602EDB4:
    .2byte 0x0384
    .2byte 0xFFFF
    .balign 4
.L_pool_0602EDB8:
    .4byte 0x060072C4
.L_pool_0602EDBC:
    .4byte 0x060072D0
.L_DAT_0604189C_0602EDC0:
    .4byte DAT_0604189C
.L_DAT_060418A1_0602EDC4:
    .4byte DAT_060418A1
.L_DAT_06053972_0602EDC8:
    .4byte DAT_06053972
.L_pool_0602EDCC:
    .4byte 0x0600584C
.L_pool_0602EDD0:
    .4byte 0x002FC230
.L_DAT_0605369D_0602EDD4:
    .4byte DAT_0605369D
.L_pool_0602EDD8:
    .4byte 0x002FC233
.L_DAT_0604236B_0602EDDC:
    .4byte DAT_0604236B
.L_pool_0602EDE0:
    .4byte 0x002FC221
.L_0602EDE4:
    mov r4, r0
    cmp/eq #0x4, r0
    bf .L_0602EE08
    mov.l @r13, r1
    mov.l .L_pool_0602EE98, r3
    add #0x3B, r1
    jsr @r3
    mov #0x3C, r0
    mov.l .L_FUN_0602D4B8_0602EE9C, r1
    jsr @r1
    mov r0, r4
    mov.l @r13, r3
    add #-0x1, r3
    mov r3, r2
    mov.l r3, @r13
    cmp/pz r2
    bt .L_0602EE08
    mov.l r14, @r13
.L_0602EE08:
    mov.l .L_pool_0602EEA0, r13
    mov.b @r12, r0
    cmp/eq #0x0, r0
    bt .L_0602EE2C
    cmp/eq #0x1, r0
    bf .L_0602EE18
    bra .L_0602EFE8
    nop
.L_0602EE18:
    cmp/eq #0x2, r0
    bf .L_0602EE20
    bra .L_0602F178
    nop
.L_0602EE20:
    cmp/eq #0x3, r0
    bf .L_0602EE28
    bra .L_0602F0F2
    nop
.L_0602EE28:
    bra .L_0602F198
    nop
    /* == Ultimate: car_pictures == */
.L_0602EE2C:
    mov.l .L_pool_0602EE34, r0  /* was the up test, done there */
    jmp @r0
    nop
    .2byte 0x0009
    .balign 4
.L_pool_0602EE34:
    .4byte 0x002BA008
    mov #0x1, r6
    mov r6, r5
    jsr @r13
    mov #0x0, r4
    mov r11, r4
    mov.b @r4, r3
    add #-0x1, r3
    mov.b r3, @r4
    mov.b @r4, r2
    cmp/pz r2
    bt .L_0602EE54
    mov.b @r8, r2
    add #0x7, r2
    mov.b r2, @r11
.L_0602EE54:
    bsr FUN_0602F53C
    nop
    mov.l .L_pool_0602EEA4, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_0602EE66
    mov.l .L_FUN_0602EAE0_0602EEA8, r1
    jsr @r1
    nop
.L_0602EE66:
    mov.l .L_FUN_060303D8_0602EEAC, r3
    jsr @r3
    nop
    mov.l .L_DAT_06042369_0602EEB0, r2
    mov.b @r2, r0
    cmp/eq #0xC, r0
    bt/s .L_0602EE7C
    mov r0, r4
    mov r4, r0
    cmp/eq #0xD, r0
    bf .L_0602EE88
.L_0602EE7C:
    mov.l .L_FUN_0602FF6A_0602EEB4, r3
    jsr @r3
    mov #0x0, r4
    mov #0x1B, r6
    bra .L_0602EE8C
    mov #0x2B, r5
.L_0602EE88:
    mov #0x1B, r6
    mov #0x2E, r5
.L_0602EE8C:
    bsr FUN_0602F83E
    mov #0x0, r4
    bra .L_0602F198
    nop
    .byte 0x10, 0x00, 0xFF, 0xFF
    .balign 4
.L_pool_0602EE98:
    .4byte 0x06008A5C
.L_FUN_0602D4B8_0602EE9C:
    .4byte FUN_0602D4B8
.L_pool_0602EEA0:
    .4byte 0x0600795A
.L_pool_0602EEA4:
    .4byte 0x002FD728
.L_FUN_0602EAE0_0602EEA8:
    .4byte FUN_0602EAE0
.L_FUN_060303D8_0602EEAC:
    .4byte FUN_060303D8
.L_DAT_06042369_0602EEB0:
    .4byte DAT_06042369
.L_FUN_0602FF6A_0602EEB4:
    .4byte FUN_0602FF6A
    mov.l @(4, r15), r1
    mov.w @r1, r3
    mov.w .L_wpool_0602EF9E, r1
    extu.w r3, r3
    tst r1, r3
    bt .L_0602EF14
    mov #0x1, r6
    mov r6, r5
    jsr @r13
    mov #0x0, r4
    mov r11, r4
    mov.b @r4, r3
    add #0x1, r3
    mov.b r3, @r4
    mov.b @r4, r2
    mov.b @r8, r3
    extu.b r3, r3
    add #0x7, r3
    cmp/gt r3, r2
    bf .L_0602EEE2
    mov.b r14, @r11
.L_0602EEE2:
    bsr FUN_0602F53C
    nop
    mov.l .L_FUN_060303D8_0602EFA8, r2
    jsr @r2
    nop
    mov.l .L_DAT_06042369_0602EFAC, r3
    mov.b @r3, r0
    cmp/eq #0xC, r0
    bt/s .L_0602EEFC
    mov r0, r4
    mov r4, r0
    cmp/eq #0xD, r0
    bf .L_0602EF08
.L_0602EEFC:
    mov.l .L_FUN_0602FF6A_0602EFB0, r3
    jsr @r3
    mov #0x0, r4
    mov #0x1B, r6
    bra .L_0602EF0C
    mov #0x2B, r5
.L_0602EF08:
    mov #0x1B, r6
    mov #0x2E, r5
.L_0602EF0C:
    bsr FUN_0602F83E
    mov #0x0, r4
    bra .L_0602F198
    nop
.L_0602EF14:
    mov.l .L_pool_0602EFB4, r4
    mov.w @(2, r4), r0
    mov.w .L_wpool_0602EFA0, r3
    extu.w r0, r4
    tst r4, r3
    bf .L_0602EF36
    mov.w .L_wpool_0602EFA2, r2
    tst r4, r2
    bf .L_0602EF36
    mov.l .L_DAT_06041898_0602EFB8, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bt .L_0602EF36
    mov.l .L_DAT_0604189C_0602EFBC, r2
    mov.l @r2, r0
    tst r0, r0
    bf .L_0602EF60
.L_0602EF36:
    mov #0x3, r6
    mov #0x1, r5
    jsr @r13
    mov #0x0, r4
    mov #0x1, r3
    mov.b r3, @r12
    bsr FUN_0602FAE6
    mov #0x0, r4
    mov.l .L_FUN_06030462_0602EFC0, r4
    mov.l .L_pool_0602EFC4, r3
    jsr @r3
    nop
    mov #0x0, r2
    mov.l .L_DAT_06053684_0602EFC8, r3
    mov.l r2, @r3
    mov.l .L_DAT_0605367C_0602EFCC, r1
    mov #0x1, r3
    mov.l .L_DAT_0605368C_0602EFD0, r0
    mov.l r2, @r1
    bra .L_0602F198
    mov.l r3, @r0
.L_0602EF60:
    mov.l .L_pool_0602EFB4, r1
    mov.w @(2, r1), r0
    mov.w .L_wpool_0602EFA4, r3
    extu.w r0, r0
    tst r3, r0
    bf .L_0602EF70
    bra .L_0602F198
    nop
.L_0602EF70:
    mov.l .L_pool_0602EFD4, r2
    mov.b @r2, r0
    cmp/eq #0x4, r0
    bf .L_0602EF7C
    bra .L_0602F198
    nop
.L_0602EF7C:
    mov.l .L_FUN_060304D4_0602EFD8, r4
    jsr @r10
    nop
    mov.l .L_FUN_06030148_0602EFDC, r2
    jsr @r2
    nop
    mov #0x0, r6
    mov #0x1, r5
    jsr @r13
    mov r6, r4
    mov.l .L_DAT_06053984_0602EFE0, r2
    mov #0x2, r1
    mov.l .L_DAT_0604236B_0602EFE4, r0
    mov #0xF, r3
    mov.w r3, @r2
    bra .L_0602F198
    mov.b r1, @r0
.L_wpool_0602EF9E:
    .2byte 0x2000
.L_wpool_0602EFA0:
    .2byte 0x0400
.L_wpool_0602EFA2:
    .2byte 0x0200
.L_wpool_0602EFA4:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_FUN_060303D8_0602EFA8:
    .4byte FUN_060303D8
.L_DAT_06042369_0602EFAC:
    .4byte DAT_06042369
.L_FUN_0602FF6A_0602EFB0:
    .4byte FUN_0602FF6A
.L_pool_0602EFB4:
    .4byte 0x060072C4
.L_DAT_06041898_0602EFB8:
    .4byte DAT_06041898
.L_DAT_0604189C_0602EFBC:
    .4byte DAT_0604189C
.L_FUN_06030462_0602EFC0:
    .4byte FUN_06030462
.L_pool_0602EFC4:
    .4byte 0x0600581A
.L_DAT_06053684_0602EFC8:
    .4byte DAT_06053684
.L_DAT_0605367C_0602EFCC:
    .4byte DAT_0605367C
.L_DAT_0605368C_0602EFD0:
    .4byte DAT_0605368C
.L_pool_0602EFD4:
    .4byte 0x002FC233
.L_FUN_060304D4_0602EFD8:
    .4byte FUN_060304D4
.L_FUN_06030148_0602EFDC:
    .4byte FUN_06030148
.L_DAT_06053984_0602EFE0:
    .4byte DAT_06053984
.L_DAT_0604236B_0602EFE4:
    .4byte DAT_0604236B
.L_0602EFE8:
    mov.l .L_pool_0602F0A8, r9
    mov.l @(4, r15), r2
    mov.w @r2, r3
    extu.w r3, r3
    mov.w .L_wpool_0602F0A0, r2
    tst r2, r3
    bt .L_0602F018
    mov.b @r9, r1
    add #-0x1, r1
    mov.b r1, @r9
    mov.b @r9, r3
    cmp/pz r3
    bt .L_0602F008
    mov.l .L_pool_0602F0A8, r3
    bra .L_0602F010
    mov.b r14, @r3
.L_0602F008:
    mov #0x1, r6
    mov r6, r5
    jsr @r13
    mov #0x0, r4
.L_0602F010:
    bsr FUN_0602FAE6
    mov #0x0, r4
    bra .L_0602F198
    nop
.L_0602F018:
    mov.l @(4, r15), r3
    mov.w @r3, r1
    mov.w .L_wpool_0602F0A2, r3
    extu.w r1, r1
    tst r3, r1
    bt .L_0602F048
    mov.b @r9, r1
    add #0x1, r1
    mov.b r1, @r9
    mov #0x1, r1
    mov.b @r9, r0
    cmp/gt r1, r0
    bf .L_0602F038
    mov.l .L_pool_0602F0A8, r0
    bra .L_0602F040
    mov.b r1, @r0
.L_0602F038:
    mov r1, r6
    mov r1, r5
    jsr @r13
    mov #0x0, r4
.L_0602F040:
    bsr FUN_0602FAE6
    mov #0x0, r4
    bra .L_0602F198
    nop
.L_0602F048:
    mov.l .L_pool_0602F0AC, r4
    mov.w @(2, r4), r0
    mov.w .L_wpool_0602F0A4, r1
    extu.w r0, r4
    tst r4, r1
    bf .L_0602F06A
    mov.w .L_wpool_0602F0A6, r2
    tst r4, r2
    bf .L_0602F06A
    mov.l .L_DAT_06041898_0602F0B0, r1
    mov.b @r1, r0
    cmp/eq #0x1, r0
    bt .L_0602F06A
    mov.l .L_DAT_0604189C_0602F0B4, r2
    mov.l @r2, r0
    tst r0, r0
    bf .L_0602F0C8
.L_0602F06A:
    mov #0x3, r6
    mov #0x1, r5
    jsr @r13
    mov #0x0, r4
    mov.l .L_DAT_06042369_0602F0B8, r3
    mov.b @r3, r0
    cmp/eq #0xC, r0
    bt/s .L_0602F082
    mov r0, r4
    mov r4, r0
    cmp/eq #0xD, r0
    bf .L_0602F088
.L_0602F082:
    mov #0x2, r3
    bra .L_0602F08C
    mov.b r3, @r12
.L_0602F088:
    mov #0x3, r1
    mov.b r1, @r12
.L_0602F08C:
    bsr FUN_0602FCAE
    mov #0x0, r4
    mov.l .L_DAT_0605368C_0602F0BC, r3
    mov #0x3, r2
    mov.l .L_DAT_06053684_0602F0C0, r1
    mov.l r2, @r3
    mov.l r14, @r1
    mov.l .L_DAT_0605367C_0602F0C4, r2
    bra .L_0602F198
    mov.l r14, @r2
.L_wpool_0602F0A0:
    .2byte 0x1000
.L_wpool_0602F0A2:
    .2byte 0x2000
.L_wpool_0602F0A4:
    .2byte 0x0400
.L_wpool_0602F0A6:
    .2byte 0x0200
    .balign 4
.L_pool_0602F0A8:
    .4byte 0x002FC3A7
.L_pool_0602F0AC:
    .4byte 0x060072C4
.L_DAT_06041898_0602F0B0:
    .4byte DAT_06041898
.L_DAT_0604189C_0602F0B4:
    .4byte DAT_0604189C
.L_DAT_06042369_0602F0B8:
    .4byte DAT_06042369
.L_DAT_0605368C_0602F0BC:
    .4byte DAT_0605368C
.L_DAT_06053684_0602F0C0:
    .4byte DAT_06053684
.L_DAT_0605367C_0602F0C4:
    .4byte DAT_0605367C
.L_0602F0C8:
    mov.l .L_pool_0602F158, r1
    mov.w @(2, r1), r0
    mov.w .L_wpool_0602F154, r3
    extu.w r0, r0
    tst r3, r0
    bt .L_0602F198
    mov #0x0, r6
    mov #0x1, r5
    jsr @r13
    mov r6, r4
    mov.l .L_DAT_06053984_0602F15C, r2
    mov #0xF, r3
    mov.w r3, @r2
    mov.b r14, @r12
    bsr FUN_0602FE94
    mov r14, r4
    mov.l .L_FUN_06030462_0602F160, r4
    jsr @r10
    nop
    bra .L_0602F198
    nop
.L_0602F0F2:
    mov.l .L_pool_0602F158, r3
    mov.w .L_wpool_0602F154, r2
    mov.w @(2, r3), r0
    extu.w r0, r0
    tst r2, r0
    bt .L_0602F116
    mov #0x0, r6
    mov #0x1, r5
    jsr @r13
    mov r6, r4
    mov.b r14, @r12
    bsr FUN_0602FE94
    mov r14, r4
    mov.l .L_FUN_06030462_0602F160, r4
    jsr @r10
    nop
    bra .L_0602F198
    nop
.L_0602F116:
    mov.l .L_DAT_06042370_0602F164, r4
    mov.l .L_DAT_06042369_0602F168, r1
    mov.b @r1, r0
    cmp/eq #0xC, r0
    bt/s .L_0602F128
    mov r0, r5
    mov r5, r0
    cmp/eq #0xD, r0
    bf .L_0602F13E
.L_0602F128:
    mov.b @(1, r12), r0
    cmp/eq #0x3, r0
    bf .L_0602F198
    mov #0x3, r2
    mov.l .L_DAT_0604236B_0602F16C, r3
    mov.b r14, @r4
    mov.b r2, @r3
    mov.w r14, @r9
    mov.l .L_DAT_0605369C_0602F170, r2
    bra .L_0602F198
    mov.b r14, @r2
.L_0602F13E:
    mov #0x3, r2
    mov.l .L_DAT_0604236B_0602F16C, r3
    mov #0x3, r1
    mov.l .L_DAT_06053974_0602F174, r0
    mov.b r14, @r4
    mov.b r2, @r3
    mov.w r14, @r9
    mov.l .L_DAT_0605369C_0602F170, r2
    mov.b r14, @r2
    bra .L_0602F198
    mov.l r1, @r0
.L_wpool_0602F154:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_pool_0602F158:
    .4byte 0x060072C4
.L_DAT_06053984_0602F15C:
    .4byte DAT_06053984
.L_FUN_06030462_0602F160:
    .4byte FUN_06030462
.L_DAT_06042370_0602F164:
    .4byte DAT_06042370
.L_DAT_06042369_0602F168:
    .4byte DAT_06042369
.L_DAT_0604236B_0602F16C:
    .4byte DAT_0604236B
.L_DAT_0605369C_0602F170:
    .4byte DAT_0605369C
.L_DAT_06053974_0602F174:
    .4byte DAT_06053974
.L_0602F178:
    mov.l .L_DAT_0605367C_0602F260, r3
    mov.l @r3, r2
    tst r2, r2
    bf .L_0602F198
    mov.l .L_DAT_06053684_0602F264, r2
    mov.l @r2, r1
    add #0x1, r1
    mov r1, r0
    mov.l r1, @r2
    cmp/eq #0x3, r0
    bf .L_0602F198
    mov.l .L_FUN_06030462_0602F268, r4
    jsr @r10
    nop
    mov #0x3, r3
    mov.b r3, @r12
.L_0602F198:
    mov.l .L_DAT_06042369_0602F26C, r1
    mov.b @r1, r0
    cmp/eq #0xC, r0
    bt/s .L_0602F1AC
    mov r0, r4
    mov r4, r0
    cmp/eq #0xD, r0
    bt .L_0602F1AC
    bra .L_0602F508
    nop
.L_0602F1AC:
    mov.l .L_DAT_06053688_0602F270, r9
    mov.l .L_pool_0602F274, r4
    mov.b @(1, r12), r0
    cmp/eq #0x0, r0
    bt .L_0602F1D2
    cmp/eq #0x1, r0
    bf .L_0602F1BE
    bra .L_0602F2C8
    nop
.L_0602F1BE:
    cmp/eq #0x2, r0
    bf .L_0602F1C6
    bra .L_0602F3DC
    nop
.L_0602F1C6:
    cmp/eq #0x3, r0
    bf .L_0602F1CE
    bra .L_0602F3B4
    nop
.L_0602F1CE:
    bra .L_0602F508
    nop
    /* == Ultimate: car_pictures == */
.L_0602F1D2:
    mov.l .L_pool_0602F1D8, r0  /* was the up test, done there */
    jmp @r0
    nop
    .balign 4
.L_pool_0602F1D8:
    .4byte 0x002BA00C
    bt .L_0602F210
    mov #0x1, r6
    mov r6, r5
    jsr @r13
    mov #0x0, r4
    mov r11, r4
    add #0x1, r4
    mov.b @r4, r3
    add #-0x1, r3
    mov.b r3, @r4
    mov.b @r4, r2
    cmp/pz r2
    bt/s .L_0602F1FE
    mov #0x1, r4
    mov.b @r8, r0
    add #0x7, r0
    mov.b r0, @(1, r11)
.L_0602F1FE:
    bsr FUN_0602FF6A
    nop
    bsr FUN_0602F53C
    nop
    mov.l .L_FUN_060303D8_0602F278, r3
    jsr @r3
    nop
    bra .L_0602F24E
    nop
.L_0602F210:
    mov.l @r15, r2
    mov.w @r2, r1
    mov.w .L_wpool_0602F25C, r2
    extu.w r1, r1
    tst r2, r1
    bt .L_0602F27C
    mov #0x1, r6
    mov r6, r5
    jsr @r13
    mov #0x0, r4
    mov r11, r4
    add #0x1, r4
    mov.b @r4, r3
    add #0x1, r3
    mov.b r3, @r4
    mov.b @r4, r2
    mov.b @r8, r3
    extu.b r3, r3
    add #0x7, r3
    cmp/gt r3, r2
    bf/s .L_0602F240
    mov #0x1, r4
    mov r14, r0
    mov.b r0, @(1, r11)
.L_0602F240:
    bsr FUN_0602FF6A
    nop
    bsr FUN_0602F53C
    nop
    mov.l .L_FUN_060303D8_0602F278, r3
    jsr @r3
    nop
.L_0602F24E:
    mov #0x1B, r6
    mov #0x49, r5
    bsr FUN_0602F83E
    mov #0x1, r4
    bra .L_0602F508
    nop
    .2byte 0x1000
.L_wpool_0602F25C:
    .2byte 0x2000
    .2byte 0xFFFF
    .balign 4
.L_DAT_0605367C_0602F260:
    .4byte DAT_0605367C
.L_DAT_06053684_0602F264:
    .4byte DAT_06053684
.L_FUN_06030462_0602F268:
    .4byte FUN_06030462
.L_DAT_06042369_0602F26C:
    .4byte DAT_06042369
.L_DAT_06053688_0602F270:
    .4byte DAT_06053688
.L_pool_0602F274:
    .4byte 0x060072D0
.L_FUN_060303D8_0602F278:
    .4byte FUN_060303D8
.L_0602F27C:
    mov.w @(2, r4), r0
    extu.w r0, r5
    mov.w .L_wpool_0602F328, r1
    tst r5, r1
    bf .L_0602F2A0
    mov.w .L_wpool_0602F32A, r3
    tst r5, r3
    bf .L_0602F2A0
    mov.l .L_DAT_06041898_0602F330, r1
    mov.b @r1, r0
    cmp/eq #0x1, r0
    bt .L_0602F2A0
    mov.l .L_DAT_0604189C_0602F334, r3
    mov.l @r3, r0
    tst r0, r0
    bt .L_0602F2A0
    bra .L_0602F508
    nop
.L_0602F2A0:
    mov #0x3, r6
    mov #0x1, r5
    jsr @r13
    mov #0x0, r4
    mov #0x1, r0
    mov.b r0, @(1, r12)
    bsr FUN_0602FAE6
    mov r0, r4
    mov.l .L_FUN_060304D4_0602F338, r4
    mov.l .L_pool_0602F33C, r2
    jsr @r2
    nop
    mov.l .L_DAT_06053680_0602F340, r2
    mov #0x1, r1
    mov.l .L_DAT_06053690_0602F344, r0
    mov #0x0, r3
    mov.l r3, @r9
    mov.l r3, @r2
    bra .L_0602F508
    mov.l r1, @r0
.L_0602F2C8:
    mov.l .L_pool_0602F348, r11
    mov.l @r15, r2
    mov.w @r2, r3
    extu.w r3, r3
    mov.w .L_wpool_0602F32C, r2
    tst r2, r3
    bt .L_0602F2F8
    mov.b @r11, r1
    add #-0x1, r1
    mov.b r1, @r11
    mov.b @r11, r3
    cmp/pz r3
    bt .L_0602F2E8
    mov.l .L_pool_0602F348, r3
    bra .L_0602F2F0
    mov.b r14, @r3
.L_0602F2E8:
    mov #0x1, r6
    mov r6, r5
    jsr @r13
    mov #0x0, r4
.L_0602F2F0:
    bsr FUN_0602FAE6
    mov #0x1, r4
    bra .L_0602F508
    nop
.L_0602F2F8:
    mov.l @r15, r3
    mov.w @r3, r1
    mov.w .L_wpool_0602F32E, r3
    extu.w r1, r1
    tst r3, r1
    bt .L_0602F34C
    mov.b @r11, r1
    add #0x1, r1
    mov.b r1, @r11
    mov #0x1, r1
    mov.b @r11, r0
    cmp/gt r1, r0
    bf .L_0602F318
    mov.l .L_pool_0602F348, r0
    bra .L_0602F320
    mov.b r1, @r0
.L_0602F318:
    mov r1, r6
    mov r1, r5
    jsr @r13
    mov #0x0, r4
.L_0602F320:
    bsr FUN_0602FAE6
    mov #0x1, r4
    bra .L_0602F508
    nop
.L_wpool_0602F328:
    .2byte 0x0400
.L_wpool_0602F32A:
    .2byte 0x0200
.L_wpool_0602F32C:
    .2byte 0x1000
.L_wpool_0602F32E:
    .2byte 0x2000
    .balign 4
.L_DAT_06041898_0602F330:
    .4byte DAT_06041898
.L_DAT_0604189C_0602F334:
    .4byte DAT_0604189C
.L_FUN_060304D4_0602F338:
    .4byte FUN_060304D4
.L_pool_0602F33C:
    .4byte 0x0600581A
.L_DAT_06053680_0602F340:
    .4byte DAT_06053680
.L_DAT_06053690_0602F344:
    .4byte DAT_06053690
.L_pool_0602F348:
    .4byte 0x002FC3A8
.L_0602F34C:
    mov.w @(2, r4), r0
    extu.w r0, r5
    mov.w .L_wpool_0602F438, r1
    tst r5, r1
    bf .L_0602F36C
    mov.w .L_wpool_0602F43A, r2
    tst r5, r2
    bf .L_0602F36C
    mov.l .L_DAT_06041898_0602F440, r1
    mov.b @r1, r0
    cmp/eq #0x1, r0
    bt .L_0602F36C
    mov.l .L_DAT_0604189C_0602F444, r2
    mov.l @r2, r0
    tst r0, r0
    bf .L_0602F38C
.L_0602F36C:
    mov #0x3, r6
    mov #0x1, r5
    jsr @r13
    mov #0x0, r4
    bsr FUN_0602FCAE
    mov #0x1, r4
    mov.l .L_DAT_06053690_0602F448, r3
    mov #0x0, r1
    mov #0x3, r2
    mov #0x2, r0
    mov.l r2, @r3
    mov.l r1, @r9
    mov.l .L_DAT_06053680_0602F44C, r2
    mov.l r1, @r2
    bra .L_0602F508
    mov.b r0, @(1, r12)
.L_0602F38C:
    mov.w @(2, r4), r0
    extu.w r0, r0
    mov.w .L_wpool_0602F43C, r3
    tst r3, r0
    bf .L_0602F39A
    bra .L_0602F508
    nop
.L_0602F39A:
    mov #0x0, r6
    mov #0x1, r5
    jsr @r13
    mov r6, r4
    mov r14, r0
    mov.b r0, @(1, r12)
    bsr FUN_0602FE94
    mov #0x1, r4
    mov.l .L_FUN_060304D4_0602F450, r4
    jsr @r10
    nop
    bra .L_0602F508
    nop
.L_0602F3B4:
    mov.w @(2, r4), r0
    extu.w r0, r0
    mov.w .L_wpool_0602F43C, r3
    tst r3, r0
    bf .L_0602F3C2
    bra .L_0602F508
    nop
.L_0602F3C2:
    mov #0x0, r6
    mov #0x1, r5
    jsr @r13
    mov r6, r4
    mov r14, r0
    mov.b r0, @(1, r12)
    bsr FUN_0602FE94
    mov #0x1, r4
    mov.l .L_FUN_060304D4_0602F450, r4
    jsr @r10
    nop
    bra .L_0602F508
    nop
.L_0602F3DC:
    mov.l .L_DAT_06053680_0602F44C, r3
    mov.l @r3, r0
    tst r0, r0
    bt .L_0602F3E8
    bra .L_0602F508
    nop
.L_0602F3E8:
    mov.l @r9, r2
    add #0x1, r2
    mov r2, r0
    cmp/eq #0x3, r0
    bt/s .L_0602F3F8
    mov.l r2, @r9
    bra .L_0602F508
    nop
.L_0602F3F8:
    mov.l .L_FUN_060304D4_0602F450, r4
    jsr @r10
    nop
    mov #0x3, r0
    bra .L_0602F508
    mov.b r0, @(1, r12)
.L_0602F404:
    mov.l .L_DAT_06053984_0602F454, r3
    mov.w @r3, r0
    cmp/eq #0xF, r0
    bf/s .L_0602F41A
    mov r0, r4
    mov.l .L_FUN_06034C4C_0602F458, r4
    mov.l .L_pool_0602F45C, r2
    jsr @r2
    nop
    bra .L_0602F42E
    nop
.L_0602F41A:
    cmp/pl r4
    bt .L_0602F42E
    mov.l .L_DAT_06053984_0602F454, r0
    mov.l .L_FUN_06034C4C_0602F458, r4
    jsr @r10
    mov.w r14, @r0
    mov #0x10, r3
    mov.l .L_DAT_0604236A_0602F460, r2
    bra .L_0602F508
    mov.b r3, @r2
.L_0602F42E:
    mov.l .L_DAT_06053984_0602F454, r0
    mov.w @r0, r1
    add #-0x3, r1
    bra .L_0602F508
    mov.w r1, @r0
.L_wpool_0602F438:
    .2byte 0x0400
.L_wpool_0602F43A:
    .2byte 0x0200
.L_wpool_0602F43C:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_DAT_06041898_0602F440:
    .4byte DAT_06041898
.L_DAT_0604189C_0602F444:
    .4byte DAT_0604189C
.L_DAT_06053690_0602F448:
    .4byte DAT_06053690
.L_DAT_06053680_0602F44C:
    .4byte DAT_06053680
.L_FUN_060304D4_0602F450:
    .4byte FUN_060304D4
.L_DAT_06053984_0602F454:
    .4byte DAT_06053984
.L_FUN_06034C4C_0602F458:
    .4byte FUN_06034C4C
.L_pool_0602F45C:
    .4byte 0x0600581A
.L_DAT_0604236A_0602F460:
    .4byte DAT_0604236A
.L_0602F464:
    mov.l .L_DAT_06042369_0602F51C, r0
    mov.b @r0, r0
    cmp/eq #0xC, r0
    bt/s .L_0602F474
    mov r0, r5
    mov r5, r0
    cmp/eq #0xD, r0
    bf .L_0602F49C
.L_0602F474:
    mov r4, r0
    cmp/eq #0x4, r0
    bf .L_0602F482
    mov #0x18, r2
    mov.l .L_DAT_0604236A_0602F520, r3
    bra .L_0602F488
    mov.b r2, @r3
.L_0602F482:
    mov #0x14, r0
    mov.l .L_DAT_0604236A_0602F520, r1
    mov.b r0, @r1
.L_0602F488:
    bsr FUN_06030148
    nop
    mov.l .L_FUN_06030462_0602F524, r4
    jsr @r10
    nop
    mov.l .L_FUN_060304D4_0602F528, r4
    jsr @r10
    nop
    bra .L_0602F508
    nop
.L_0602F49C:
    mov.w @r9, r3
    add #0x1, r3
    mov.w r3, @r9
    mov #0xA, r3
    mov.w @r9, r2
    extu.w r2, r2
    cmp/gt r3, r2
    bf .L_0602F508
    mov.w r14, @r9
    mov.l .L_DAT_0605369C_0602F52C, r1
    mov.b @r1, r2
    add #0x1, r2
    mov.b r2, @r1
    exts.b r2, r0
    cmp/eq #0x3, r0
    bf .L_0602F508
    mov.l .L_FUN_06030462_0602F524, r4
    jsr @r10
    nop
    mov #0x1, r3
    mov.l .L_DAT_06053974_0602F530, r2
    mov.l r3, @r2
    mov.l .L_DAT_06042369_0602F51C, r1
    mov.b @r1, r0
    cmp/eq #0xA, r0
    bt .L_0602F4D8
    cmp/eq #0xB, r0
    bt .L_0602F4E8
    bra .L_0602F508
    nop
.L_0602F4D8:
    mov.l .L_DAT_0604236B_0602F534, r0
    mov #0x4, r3
    mov.b r3, @r0
    mov.l .L_FUN_06034B94_0602F538, r3
    jsr @r3
    mov.w r14, @r9
    bra .L_0602F508
    nop
.L_0602F4E8:
    mov.l .L_DAT_0604236A_0602F520, r0
    mov #0x14, r3
    bsr FUN_06030148
    mov.b r3, @r0
    bra .L_0602F508
    nop
.L_0602F4F4:
    mov.w @r9, r3
    add #0x1, r3
    mov.w r3, @r9
    mov.w @r9, r0
    extu.w r0, r0
    cmp/eq #0x55, r0
    bf .L_0602F508
    mov #0x1C, r0
    mov.l .L_DAT_0604236A_0602F520, r3
    mov.b r0, @r3
.L_0602F508:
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
    .balign 4
.L_DAT_06042369_0602F51C:
    .4byte DAT_06042369
.L_DAT_0604236A_0602F520:
    .4byte DAT_0604236A
.L_FUN_06030462_0602F524:
    .4byte FUN_06030462
.L_FUN_060304D4_0602F528:
    .4byte FUN_060304D4
.L_DAT_0605369C_0602F52C:
    .4byte DAT_0605369C
.L_DAT_06053974_0602F530:
    .4byte DAT_06053974
.L_DAT_0604236B_0602F534:
    .4byte DAT_0604236B
.L_FUN_06034B94_0602F538:
    .4byte FUN_06034B94
