/* FUN_0602D520: CCE's 0602D520-0602D913 */
    .global FUN_0602D520
FUN_0602D520:
    mov.l r14, @-r15
    mov #0x55, r4
    mov.l .L_DAT_06052CB0_0602D594, r3
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l @r3, r2
    add #0x1, r2
    mov.l r2, @r3
    mov.l .L_pool_0602D598, r8
    mov.l .L_pool_0602D59C, r9
    mov.l .L_DAT_06052CAA_0602D5A0, r11
    mov.l .L_DAT_06052CAC_0602D5A4, r12
    mov.l .L_DAT_06052CAB_0602D5A8, r13
    mov.l .L_DAT_0604189C_0602D5AC, r14
    mov.b @r11, r0
    cmp/eq #0x0, r0
    bt/s .L_0602D5B0
    mov #0x0, r10
    cmp/eq #0x1, r0
    bf .L_0602D556
    bra .L_0602D68C
    nop
.L_0602D556:
    cmp/eq #0x2, r0
    bf .L_0602D55E
    bra .L_0602D73C
    nop
.L_0602D55E:
    cmp/eq #0x3, r0
    bf .L_0602D566
    bra .L_0602D80A
    nop
.L_0602D566:
    cmp/eq #0x4, r0
    bf .L_0602D56E
    bra .L_0602D8A2
    nop
.L_0602D56E:
    cmp/eq #0x5, r0
    bf .L_0602D576
    bra .L_0602D8C2
    nop
.L_0602D576:
    cmp/eq #0x6, r0
    bf .L_0602D57E
    bra .L_0602D8E2
    nop
.L_0602D57E:
    bra .L_0602D902
    nop
    .2byte 0xFFFF
    .balign 4
.L_DAT_060532A0_0602D584:
    .4byte DAT_060532A0
.L_pool_0602D588:
    .4byte 0x25E60000
.L_FUN_06028B80_0602D58C:
    .4byte FUN_06028B80
.L_FUN_06029D46_0602D590:
    .4byte FUN_06029D46
.L_DAT_06052CB0_0602D594:
    .4byte DAT_06052CB0
.L_pool_0602D598:
    .4byte 0x0600581A
.L_pool_0602D59C:
    .4byte 0x0600584C
.L_DAT_06052CAA_0602D5A0:
    .4byte DAT_06052CAA
.L_DAT_06052CAC_0602D5A4:
    .4byte DAT_06052CAC
.L_DAT_06052CAB_0602D5A8:
    .4byte DAT_06052CAB
.L_DAT_0604189C_0602D5AC:
    .4byte DAT_0604189C
.L_0602D5B0:
    mov.l .L_FUN_06037334_0602D6B4, r3
    jsr @r3
    nop
    mov.l .L_FUN_060373EE_0602D6B8, r2
    jsr @r2
    nop
    mov.l .L_FUN_06029494_0602D6BC, r3
    jsr @r3
    nop
    mov #0xD, r2
    mov.l .L_pool_0602D6C0, r3
    mov.w r2, @r3
    mov.l .L_FUN_06028D46_0602D6C4, r14
    mov.l .L_pool_0602D6C8, r2
    mov.l .L_pool_0602D6CC, r5
    mov.l .L_pool_0602D6D0, r4
    jsr @r14
    mov.l @r2, r6
    mov.w .L_wpool_0602D6AE, r3
    mov.l .L_pool_0602D6CC, r7
    mov.l .L_pool_0602D6D4, r6
    mov.l .L_pool_0602D6D8, r5
    mov.l .L_pool_0602D6DC, r4
    mov.l .L_FUN_06028D60_0602D6E0, r2
    jsr @r2
    mov.l r3, @-r15
    mov.l .L_FUN_06028808_0602D6E4, r9
    mov.w .L_wpool_0602D6AE, r6
    mov.l .L_pool_0602D6E8, r4
    jsr @r9
    mov r6, r5
    mov.l .L_pool_0602D6EC, r3
    mov.l .L_pool_0602D6F0, r5
    mov.l .L_pool_0602D6F4, r4
    jsr @r14
    mov.l @r3, r6
    mov.l .L_pool_0602D6F8, r4
    mov #0x10, r6
    jsr @r9
    mov #0x0, r5
    mov.l .L_pool_0602D6FC, r4
    mov #0x10, r6
    jsr @r9
    mov r6, r5
    mov.l .L_pool_0602D6F0, r3
    mov #0x8, r1
    mov.l .L_pool_0602D700, r5
    mov #0x0, r2
    mov.l .L_pool_0602D704, r4
    mov #0x20, r7
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.l r1, @-r15
    mov #0x18, r3
    mov.l .L_FUN_0602991C_0602D708, r2
    mov.l r3, @-r15
    jsr @r2
    mov #0x26, r6
    mov.l .L_pool_0602D6F0, r2
    mov #0x9, r1
    mov.l .L_pool_0602D700, r5
    mov #0x10, r3
    mov.l .L_pool_0602D70C, r4
    mov #0x1A, r7
    mov.l r3, @-r15
    mov #0x19, r3
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l .L_FUN_0602991C_0602D708, r2
    jsr @r2
    mov #0x3E, r6
    mov.l .L_pool_0602D710, r3
    add #0x24, r15
    mov.l .L_pool_0602D714, r5
    mov.l .L_pool_0602D718, r4
    jsr @r14
    mov.l @r3, r6
    mov.l .L_pool_0602D71C, r2
    mov.l .L_pool_0602D720, r5
    mov.l .L_pool_0602D724, r4
    jsr @r14
    mov.l @r2, r6
    mov #0x10, r6
    mov.l .L_pool_0602D728, r4
    jsr @r9
    mov #0x20, r5
    mov #0x10, r6
    mov.l .L_pool_0602D72C, r4
    jsr @r9
    mov #0x30, r5
    bsr FUN_0602DAD0
    nop
    bsr FUN_0602D9A0
    nop
    mov.l .L_FUN_06034B86_0602D730, r3
    jsr @r3
    nop
    mov.l .L_FUN_0602DCDC_0602D734, r4
    jsr @r8
    nop
    mov #0x0, r2
    mov.l .L_DAT_06052CB0_0602D738, r1
    mov r2, r3
    mov.l r2, @r12
    mov #0x1, r3
    mov.l r2, @r1
    mov.b r10, @r13
    bra .L_0602D902
    mov.b r3, @r11
.L_0602D68C:
    mov.b @r13, r1
    add #0x1, r1
    mov.b r1, @r13
    mov.l @r12, r3
    add #0x1, r3
    mov.l r3, @r12
    mov.b @r13, r2
    extu.b r2, r2
    cmp/gt r4, r2
    bt .L_0602D6A4
    bra .L_0602D902
    nop
.L_0602D6A4:
    mov.w .L_wpool_0602D6B0, r2
    mov #0x2, r3
    mov.l r2, @r14
    bra .L_0602D902
    mov.b r3, @r11
.L_wpool_0602D6AE:
    .2byte 0x0100
.L_wpool_0602D6B0:
    .2byte 0x0708
    .2byte 0xFFFF
    .balign 4
.L_FUN_06037334_0602D6B4:
    .4byte FUN_06037334
.L_FUN_060373EE_0602D6B8:
    .4byte FUN_060373EE
.L_FUN_06029494_0602D6BC:
    .4byte FUN_06029494
.L_pool_0602D6C0:
    .4byte 0x25F80020
.L_FUN_06028D46_0602D6C4:
    .4byte FUN_06028D46
.L_pool_0602D6C8:
    .4byte 0x002D7DB0
.L_pool_0602D6CC:
    .4byte 0x25E20000
.L_pool_0602D6D0:
    .4byte 0x002C3370
.L_pool_0602D6D4:
    .4byte 0x25E66000
.L_pool_0602D6D8:
    .4byte 0x25E64000
.L_pool_0602D6DC:
    .4byte 0x002D7DB4
.L_FUN_06028D60_0602D6E0:
    .4byte FUN_06028D60
.L_FUN_06028808_0602D6E4:
    .4byte FUN_06028808
.L_pool_0602D6E8:
    .4byte 0x002DA434
.L_pool_0602D6EC:
    .4byte 0x002DB594
.L_pool_0602D6F0:
    .4byte 0x25E00000
.L_pool_0602D6F4:
    .4byte 0x002DA634
.L_pool_0602D6F8:
    .4byte 0x002DB8DA
.L_pool_0602D6FC:
    .4byte 0x002DB8FA
.L_pool_0602D700:
    .4byte 0x25E60000
.L_pool_0602D704:
    .4byte 0x002DB598
.L_FUN_0602991C_0602D708:
    .4byte FUN_0602991C
.L_pool_0602D70C:
    .4byte 0x002DB718
.L_pool_0602D710:
    .4byte 0x002DDD1C
.L_pool_0602D714:
    .4byte 0x25E02000
.L_pool_0602D718:
    .4byte 0x002DB91A
.L_pool_0602D71C:
    .4byte 0x002DE63C
.L_pool_0602D720:
    .4byte 0x25E01000
.L_pool_0602D724:
    .4byte 0x002DDFFC
.L_pool_0602D728:
    .4byte 0x002DDFDC
.L_pool_0602D72C:
    .4byte 0x002DE6E8
.L_FUN_06034B86_0602D730:
    .4byte FUN_06034B86
.L_FUN_0602DCDC_0602D734:
    .4byte FUN_0602DCDC
.L_DAT_06052CB0_0602D738:
    .4byte DAT_06052CB0
.L_0602D73C:
    mov.l .L_FUN_06037406_0602D830, r1
    jsr @r1
    nop
    exts.b r0, r0
    tst r0, r0
    bf .L_0602D7AE
    bsr FUN_0602DC2A
    nop
    mov.l .L_FUN_060375C4_0602D834, r2
    jsr @r2
    nop
    mov.l .L_pool_0602D838, r3
    mov.b r0, @r3
    exts.b r0, r0
    tst r0, r0
    bf .L_0602D776
    mov.l .L_pool_0602D83C, r1
    mov #0x3, r3
    mov.l .L_pool_0602D840, r5
    mov #0x30, r2
    mov.l .L_pool_0602D844, r4
    mov #0x18, r7
    mov.l r2, @-r15
    mov #0xE, r2
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l r2, @-r15
    bra .L_0602D78E
    mov #0x37, r6
.L_0602D776:
    mov #0x30, r1
    mov.l .L_pool_0602D83C, r2
    mov #0x3, r3
    mov.l .L_pool_0602D840, r5
    mov #0x18, r7
    mov.l .L_pool_0602D848, r4
    mov #0x37, r6
    mov.l r1, @-r15
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov #0xE, r2
    mov.l r2, @-r15
.L_0602D78E:
    mov.l .L_FUN_0602991C_0602D84C, r3
    jsr @r3
    nop
    mov.l .L_FUN_0602DC7A_0602D850, r4
    jsr @r8
    add #0x10, r15
    mov.l .L_FUN_0602D914_0602D854, r4
    jsr @r8
    nop
    mov.l .L_DAT_06057134_0602D858, r3
    mov #0x1, r2
    mov.b r2, @r3
    mov #0x3, r2
    mov.l r10, @r14
    bra .L_0602D7F4
    mov.b r2, @r11
.L_0602D7AE:
    mov.l @r14, r1
    mov.l .L_pool_0602D85C, r3
    add #0x3B, r1
    jsr @r3
    mov #0x3C, r0
    bsr FUN_0602DC48
    mov r0, r4
    mov.l @r14, r0
    tst r0, r0
    bf .L_0602D7D6
    mov #0x0, r6
    mov.l .L_pool_0602D860, r3
    mov #0x1, r5
    jsr @r3
    mov r6, r4
    mov #0x4, r2
    mov #0x0, r3
    mov.b r2, @r11
    bra .L_0602D7F4
    mov.l r3, @r14
.L_0602D7D6:
    mov.l .L_pool_0602D864, r1
    mov.w .L_wpool_0602D82C, r3
    mov.w @(2, r1), r0
    extu.w r0, r0
    tst r3, r0
    bt .L_0602D7F4
    mov #0x0, r6
    mov.l .L_pool_0602D860, r2
    mov #0x1, r5
    jsr @r2
    mov r6, r4
    mov #0x4, r3
    mov #0x0, r2
    mov.b r3, @r11
    mov.l r2, @r14
.L_0602D7F4:
    mov.l @r12, r3
    add #0x1, r3
    mov.l r3, @r12
    mov.l @r14, r2
    add #-0x1, r2
    mov r2, r3
    mov.l r2, @r14
    cmp/pz r3
    bt .L_0602D902
    bra .L_0602D902
    mov.l r10, @r14
.L_0602D80A:
    mov.l @r12, r1
    add #0x1, r1
    mov.l r1, @r12
    mov.l @r14, r0
    cmp/eq #0x27, r0
    bf .L_0602D870
    mov.l .L_FUN_0602DCDC_0602D868, r4
    jsr @r9
    nop
    mov.l .L_FUN_0602DC7A_0602D850, r4
    jsr @r9
    nop
    mov.l .L_FUN_0602DD6C_0602D86C, r4
    jsr @r8
    nop
    bra .L_0602D89A
    nop
.L_wpool_0602D82C:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_FUN_06037406_0602D830:
    .4byte FUN_06037406
.L_FUN_060375C4_0602D834:
    .4byte FUN_060375C4
.L_pool_0602D838:
    .4byte 0x002FD731
.L_pool_0602D83C:
    .4byte 0x25E01000
.L_pool_0602D840:
    .4byte 0x25E60000
.L_pool_0602D844:
    .4byte 0x002DE640
.L_pool_0602D848:
    .4byte 0x002DE694
.L_FUN_0602991C_0602D84C:
    .4byte FUN_0602991C
.L_FUN_0602DC7A_0602D850:
    .4byte FUN_0602DC7A
.L_FUN_0602D914_0602D854:
    .4byte FUN_0602D914
.L_DAT_06057134_0602D858:
    .4byte DAT_06057134
.L_pool_0602D85C:
    .4byte 0x06008A5C
.L_pool_0602D860:
    .4byte 0x0600795A
.L_pool_0602D864:
    .4byte 0x060072C4
.L_FUN_0602DCDC_0602D868:
    .4byte FUN_0602DCDC
.L_FUN_0602DD6C_0602D86C:
    .4byte FUN_0602DD6C
.L_0602D870:
    mov.l @r14, r0
    cmp/eq #0x4A, r0
    bf .L_0602D886
    mov.l .L_FUN_0602DD6C_0602D974, r4
    jsr @r9
    nop
    mov.l .L_FUN_0602D914_0602D978, r4
    jsr @r9
    nop
    bra .L_0602D89A
    nop
.L_0602D886:
    mov.w .L_wpool_0602D970, r3
    mov.l @r14, r2
    cmp/eq r3, r2
    bf .L_0602D89A
    mov.l .L_FUN_06034B94_0602D97C, r2
    jsr @r2
    nop
    mov.b r10, @r13
    mov #0x5, r3
    mov.b r3, @r11
.L_0602D89A:
    mov.l @r14, r2
    add #0x1, r2
    bra .L_0602D902
    mov.l r2, @r14
.L_0602D8A2:
    mov.l .L_FUN_06034B94_0602D97C, r1
    jsr @r1
    nop
    mov.b r10, @r13
    mov #0x6, r3
    mov.l .L_FUN_0603746C_0602D980, r2
    mov.b r3, @r11
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0602D8C2:
    mov.l @r12, r0
    add #0x1, r0
    mov.l r0, @r12
    mov.b @r13, r3
    add #0x1, r3
    mov.b r3, @r13
    mov.b @r13, r2
    extu.b r2, r2
    cmp/gt r4, r2
    bf .L_0602D902
    mov #0x1F, r3
    mov.l .L_DAT_0604236A_0602D988, r1
    mov.l .L_pool_0602D984, r2
    mov.b r10, @r2
    bra .L_0602D902
    mov.b r3, @r1
.L_0602D8E2:
    mov.b @r13, r0
    add #0x1, r0
    mov.b r0, @r13
    mov.b @r13, r3
    extu.b r3, r3
    cmp/gt r4, r3
    bf .L_0602D902
    mov.l .L_FUN_0602DCDC_0602D98C, r4
    jsr @r9
    nop
    mov.l .L_FUN_0602D914_0602D978, r4
    jsr @r9
    nop
    mov.l .L_DAT_06042369_0602D990, r2
    mov #0x3, r3
    mov.b r3, @r2
.L_0602D902:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
