/* FUN_060306FC: CCE's 060306FC-06030D0F */
    .global FUN_060306FC
FUN_060306FC:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06030764, r5
    add #-0x14, r15
    mov.l .L_FUN_06035778_06030768, r10
    mov.w @(4, r5), r0
    mov.l .L_DAT_0605394C_0603076C, r8
    extu.w r0, r4
    mov.l .L_pool_06030770, r13
    mov.l .L_DAT_060536A1_06030774, r11
    mov.l .L_DAT_060536A0_06030778, r14
    mov.l .L_DAT_0604236A_0603077C, r3
    mov.b @r3, r0
    cmp/eq #0x0, r0
    bt .L_06030780
    cmp/eq #0x3, r0
    bf .L_0603072E
    bra .L_06030A4C
    nop
.L_0603072E:
    cmp/eq #0x5, r0
    bf .L_06030736
    bra .L_06030AC0
    nop
.L_06030736:
    cmp/eq #0x6, r0
    bf .L_0603073E
    bra .L_06030C3E
    nop
.L_0603073E:
    cmp/eq #0x13, r0
    bf .L_06030746
    bra .L_06030C60
    nop
.L_06030746:
    cmp/eq #0x14, r0
    bf .L_0603074E
    bra .L_06030C74
    nop
.L_0603074E:
    cmp/eq #0x15, r0
    bf .L_06030756
    bra .L_06030C88
    nop
.L_06030756:
    cmp/eq #0x16, r0
    bf .L_0603075E
    bra .L_06030CA8
    nop
.L_0603075E:
    bra .L_06030CCE
    nop
    .2byte 0xFFFF
    .balign 4
.L_pool_06030764:
    .4byte 0x060072C4
.L_FUN_06035778_06030768:
    .4byte FUN_06035778
.L_DAT_0605394C_0603076C:
    .4byte DAT_0605394C
.L_pool_06030770:
    .4byte 0x0600795A
.L_DAT_060536A1_06030774:
    .4byte DAT_060536A1
.L_DAT_060536A0_06030778:
    .4byte DAT_060536A0
.L_DAT_0604236A_0603077C:
    .4byte DAT_0604236A
.L_06030780:
    mov.l .L_pool_060308C4, r2
    mov #0x0, r6
    mov r6, r5
    jsr @r2
    mov r6, r4
    mov #0x1, r6
    mov #0x0, r5
    jsr @r13
    mov r5, r4
    mov.l .L_pool_060308C8, r3
    mov.l .L_pool_060308CC, r2
    jsr @r2
    mov.b @r3, r4
    jsr @r10
    nop
    mov.l .L_pool_060308D0, r0
    mov.b @r0, r0
    extu.b r0, r0
    cmp/eq #0x13, r0
    bf .L_060307AE
    mov.l .L_pool_060308D4, r2
    jsr @r2
    mov #0x19, r4
.L_060307AE:
    mov.l .L_FUN_06029494_060308D8, r3
    jsr @r3
    nop
    mov.w .L_wpool_060308B2, r7
    mov #0x0, r5
    mov.l .L_FUN_06028AC0_060308DC, r2
    mov.w .L_wpool_060308B4, r6
    jsr @r2
    mov r5, r4
    mov.l .L_pool_060308E0, r2
    mov #0x0, r3
    mov.w .L_wpool_060308B2, r1
    mov.w r3, @r2
    mov.l .L_pool_060308E4, r0
    mov.w r1, @r0
    mov.l .L_pool_060308E8, r1
    mov.w r3, @r1
    mov.w .L_wpool_060308B6, r2
    mov.l .L_pool_060308EC, r7
    mov.l .L_pool_060308F0, r6
    mov.l .L_pool_060308F4, r5
    mov.l .L_pool_060308F8, r4
    mov.l .L_FUN_06028D60_060308FC, r3
    jsr @r3
    mov.l r2, @-r15
    mov.w .L_wpool_060308B6, r6
    add #0x4, r15
    mov.l .L_pool_06030900, r4
    mov.l .L_FUN_06028808_06030904, r2
    jsr @r2
    mov r6, r5
    mov.w .L_wpool_060308B8, r5
    mov.l .L_pool_06030908, r4
    mov.l .L_FUN_06028808_06030904, r3
    jsr @r3
    mov #0x10, r6
    mov.l .L_pool_0603090C, r2
    mov.l .L_pool_060308EC, r5
    mov.l .L_pool_06030910, r4
    mov.l .L_FUN_06028D46_06030914, r3
    jsr @r3
    mov.l @r2, r6
    mov.l .L_pool_06030918, r2
    mov.l .L_pool_0603091C, r5
    mov.l .L_pool_06030920, r4
    mov.l .L_FUN_06028D46_06030914, r3
    jsr @r3
    mov.l @r2, r6
    mov #0x10, r6
    mov.l .L_pool_06030924, r4
    mov.l .L_FUN_06028808_06030904, r2
    jsr @r2
    mov r6, r5
    mov.w .L_wpool_060308BA, r5
    mov.l .L_pool_06030928, r4
    mov.l .L_FUN_06028808_06030904, r3
    jsr @r3
    mov #0x10, r6
    mov.w .L_wpool_060308BC, r5
    mov.l .L_pool_0603092C, r4
    mov.l .L_FUN_06028808_06030904, r2
    jsr @r2
    mov #0x10, r6
    mov.w .L_wpool_060308BE, r5
    mov.l .L_pool_06030930, r4
    mov.l .L_FUN_06028808_06030904, r3
    jsr @r3
    mov #0x10, r6
    mov #0x0, r10
    mov.w .L_wpool_060308C2, r2
    mov.w .L_wpool_060308C0, r9
    mov.l .L_DAT_060536AC_06030934, r4
    mov r4, r13
    add r2, r4
    mov r4, r3
    mov.l r4, @(16, r15)
    cmp/hs r3, r13
    bf/s .L_06030850
    mov #0xF, r12
    bra .L_060309F0
    nop
.L_06030850:
    mov.l r10, @r15
    mov r10, r6
    mov.l .L_FUN_06028848_06030938, r2
    mov r13, r5
    mov.l .L_pool_06030930, r0
    mov.w @(r0, r10), r7
    mov.l .L_pool_0603092C, r3
    add r3, r6
    mov.w @r6, r6
    jsr @r2
    mov #0xA, r4
    mov.l .L_pool_06030928, r3
    mov.l @r15, r0
    mov.w @(r0, r3), r0
    extu.w r0, r0
    mov.l r0, @(4, r15)
    mov.l @(4, r15), r2
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    and r12, r0
    shll8 r0
    shll2 r0
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    and r12, r2
    shll2 r2
    shll2 r2
    shll r2
    or r2, r0
    mov r0, r2
    mov.l @(4, r15), r0
    shar r0
    and #0xF, r0
    or r2, r0
    bra .L_0603093C
    nop
.L_wpool_060308B2:
    .2byte 0x01E0
.L_wpool_060308B4:
    .2byte 0x02C0
.L_wpool_060308B6:
    .2byte 0x0100
.L_wpool_060308B8:
    .2byte 0x00C0
.L_wpool_060308BA:
    .2byte 0x0090
.L_wpool_060308BC:
    .2byte 0x00A0
.L_wpool_060308BE:
    .2byte 0x00B0
.L_wpool_060308C0:
    .2byte 0x0080
.L_wpool_060308C2:
    .2byte 0x0280
    .balign 4
.L_pool_060308C4:
    .4byte 0x060079E8
.L_pool_060308C8:
    .4byte 0x002FC3A1
.L_pool_060308CC:
    .4byte 0x06007C90
.L_pool_060308D0:
    .4byte 0x060131C4
.L_pool_060308D4:
    .4byte 0x060067BC
.L_FUN_06029494_060308D8:
    .4byte FUN_06029494
.L_FUN_06028AC0_060308DC:
    .4byte FUN_06028AC0
.L_pool_060308E0:
    .4byte 0x25F800CA
.L_pool_060308E4:
    .4byte 0x25F800CE
.L_pool_060308E8:
    .4byte 0x25F80108
.L_pool_060308EC:
    .4byte 0x25E20000
.L_pool_060308F0:
    .4byte 0x25E66000
.L_pool_060308F4:
    .4byte 0x25E64000
.L_pool_060308F8:
    .4byte 0x00262284
.L_FUN_06028D60_060308FC:
    .4byte FUN_06028D60
.L_pool_06030900:
    .4byte 0x00264904
.L_FUN_06028808_06030904:
    .4byte FUN_06028808
.L_pool_06030908:
    .4byte 0x00299BC2
.L_pool_0603090C:
    .4byte 0x00262280
.L_pool_06030910:
    .4byte 0x00250000
.L_FUN_06028D46_06030914:
    .4byte FUN_06028D46
.L_pool_06030918:
    .4byte 0x0026C164
.L_pool_0603091C:
    .4byte 0x25E0A000
.L_pool_06030920:
    .4byte 0x00264B04
.L_pool_06030924:
    .4byte 0x00241298
.L_pool_06030928:
    .4byte 0x00299B62
.L_pool_0603092C:
    .4byte 0x00299BA2
.L_pool_06030930:
    .4byte 0x00299B82
.L_DAT_060536AC_06030934:
    .4byte DAT_060536AC
.L_FUN_06028848_06030938:
    .4byte FUN_06028848
.L_0603093C:
    mov.w r0, @(12, r15)
    mov r0, r7
    mov.l .L_DAT_0605392C_06030A6C, r2
    mov r0, r6
    mov.l @r15, r5
    add r2, r5
    mov.l r5, @(8, r15)
    mov.l .L_FUN_060289A0_06030A70, r2
    jsr @r2
    mov #0x1, r4
    mov.l @(8, r15), r6
    mov #0x1, r5
    mov.l .L_FUN_06028828_06030A74, r3
    mov #0x0, r7
    jsr @r3
    mov r9, r4
    mov.l .L_pool_06030A78, r0
    add #0x1, r9
    mov.l .L_pool_06030A7C, r3
    add #0x28, r13
    mov.l .L_FUN_06028848_06030A80, r2
    add #0x2, r10
    mov.l r10, @r15
    mov r10, r6
    mov.w @(r0, r10), r7
    mov r13, r5
    add r3, r6
    mov.w @r6, r6
    jsr @r2
    mov #0xA, r4
    mov.l .L_pool_06030A84, r3
    mov.l @r15, r0
    mov.w @(r0, r3), r0
    extu.w r0, r0
    mov.l r0, @(4, r15)
    shar r0
    mov.l @(4, r15), r2
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    shar r0
    and r12, r0
    shll8 r0
    shll2 r0
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    shar r2
    and r12, r2
    shll2 r2
    shll2 r2
    shll r2
    or r2, r0
    mov r0, r2
    mov.l @(4, r15), r0
    shar r0
    and #0xF, r0
    or r2, r0
    mov.w r0, @(8, r15)
    mov r0, r7
    mov.l .L_DAT_0605392C_06030A6C, r2
    mov r0, r6
    mov.l @r15, r5
    add r2, r5
    mov.l r5, @(12, r15)
    mov.l .L_FUN_060289A0_06030A70, r2
    jsr @r2
    mov #0x1, r4
    mov.l @(12, r15), r6
    mov #0x1, r5
    mov.l .L_FUN_06028828_06030A74, r3
    mov #0x0, r7
    jsr @r3
    mov r9, r4
    mov.l @(16, r15), r2
    add #0x1, r9
    add #0x28, r13
    cmp/hs r2, r13
    bt/s .L_060309F0
    add #0x2, r10
    bra .L_06030850
    nop
.L_060309F0:
    mov.w .L_wpool_06030A66, r6
    mov.w .L_wpool_06030A68, r5
    mov.l .L_pool_06030A88, r4
    mov.l .L_FUN_06028808_06030A8C, r2
    jsr @r2
    nop
    mov.l .L_pool_06030A90, r3
    mov.l .L_pool_06030A94, r5
    mov.l .L_pool_06030A98, r4
    mov.l .L_FUN_06028D46_06030A9C, r2
    jsr @r2
    mov.l @r3, r6
    mov.l .L_DAT_06053972_06030AA0, r2
    mov #0x0, r3
    mov.l .L_FUN_06032428_06030AA4, r4
    mov.w r3, @r2
    mov.l .L_pool_06030AA8, r3
    jsr @r3
    nop
    mov #0x0, r2
    mov.l .L_pool_06030AAC, r3
    mov.l .L_FUN_06034B86_06030AB0, r1
    jsr @r1
    mov.w r2, @r3
    mov.l .L_pool_06030AB4, r2
    mov #0x0, r0
    mov.b r0, @r8
    mov #0xA, r3
    mov.b r3, @r14
    mov.b @r2, r3
    bsr FUN_06030D10
    mov.b r3, @r11
    mov.l .L_DAT_0604236A_06030AB8, r1
    mov #0x3, r2
    mov.l .L_FUN_06036D00_06030ABC, r3
    mov.b r2, @r1
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
.L_06030A4C:
    mov.b @r8, r2
    add #0x1, r2
    mov.b r2, @r8
    mov.b @r8, r0
    extu.b r0, r0
    cmp/eq #0x55, r0
    bt .L_06030A5E
    bra .L_06030CCE
    nop
.L_06030A5E:
    mov #0x5, r1
    mov.l .L_DAT_0604236A_06030AB8, r2
    bra .L_06030CCE
    mov.b r1, @r2
.L_wpool_06030A66:
    .2byte 0x0100
.L_wpool_06030A68:
    .2byte 0x0200
    .2byte 0xFFFF
    .balign 4
.L_DAT_0605392C_06030A6C:
    .4byte DAT_0605392C
.L_FUN_060289A0_06030A70:
    .4byte FUN_060289A0
.L_FUN_06028828_06030A74:
    .4byte FUN_06028828
.L_pool_06030A78:
    .4byte 0x00299B82
.L_pool_06030A7C:
    .4byte 0x00299BA2
.L_FUN_06028848_06030A80:
    .4byte FUN_06028848
.L_pool_06030A84:
    .4byte 0x00299B62
.L_pool_06030A88:
    .4byte 0x002AD268
.L_FUN_06028808_06030A8C:
    .4byte FUN_06028808
.L_pool_06030A90:
    .4byte 0x002AC364
.L_pool_06030A94:
    .4byte 0x25E40000
.L_pool_06030A98:
    .4byte 0x00299BE4
.L_FUN_06028D46_06030A9C:
    .4byte FUN_06028D46
.L_DAT_06053972_06030AA0:
    .4byte DAT_06053972
.L_FUN_06032428_06030AA4:
    .4byte FUN_06032428
.L_pool_06030AA8:
    .4byte 0x0600581A
.L_pool_06030AAC:
    .4byte 0x25F8010A
.L_FUN_06034B86_06030AB0:
    .4byte FUN_06034B86
.L_pool_06030AB4:
    .4byte 0x002FC398
.L_DAT_0604236A_06030AB8:
    .4byte DAT_0604236A
.L_FUN_06036D00_06030ABC:
    .4byte FUN_06036D00
.L_06030AC0:
    mov.l .L_DAT_06053998_06030BA8, r12
    mov.w .L_wpool_06030B9A, r2
    tst r4, r2
    bt .L_06030AE6
    mov #0x1, r6
    mov r6, r5
    jsr @r13
    mov #0x0, r4
    mov.b @r14, r3
    add #-0x1, r3
    mov.b r3, @r14
    mov #0xA, r3
    mov.b @r14, r2
    cmp/ge r3, r2
    bt .L_06030B06
    mov #0x15, r1
    mov.b r1, @r14
    bra .L_06030B06
    nop
.L_06030AE6:
    mov.w .L_wpool_06030B9C, r2
    tst r4, r2
    bt .L_06030B22
    mov #0x1, r6
    mov r6, r5
    jsr @r13
    mov #0x0, r4
    mov.b @r14, r3
    add #0x1, r3
    mov.b r3, @r14
    mov #0x15, r3
    mov.b @r14, r2
    cmp/gt r3, r2
    bf .L_06030B06
    mov #0xA, r1
    mov.b r1, @r14
.L_06030B06:
    mov.b @r14, r0
    add #-0xA, r0
    mov.b @(r0, r12), r3
    mov.b r3, @r11
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra FUN_06030D10
    mov.l @r15+, r14
.L_06030B22:
    mov.w @(2, r5), r0
    mov.w .L_wpool_06030B9E, r2
    extu.w r0, r6
    tst r6, r2
    bf .L_06030B32
    mov.w .L_wpool_06030BA0, r1
    tst r6, r1
    bt .L_06030B62
.L_06030B32:
    mov #0x13, r1
    mov.l .L_DAT_060536A0_06030BAC, r2
    mov.b @r2, r3
    cmp/ge r1, r3
    bf .L_06030B62
    mov.b @r14, r0
    cmp/eq #0x15, r0
    bf .L_06030B4A
    mov #0x0, r6
    mov #0x1, r5
    bra .L_06030B50
    mov r6, r4
.L_06030B4A:
    mov #0x3, r6
    mov #0x1, r5
    mov #0x0, r4
.L_06030B50:
    jsr @r13
    nop
    mov.b @r14, r3
    mov #0x0, r1
    mov.l .L_DAT_06042554_06030BB4, r0
    mov.l .L_DAT_0604236A_06030BB0, r2
    mov.b r3, @r2
    bra .L_06030CCE
    mov.b r1, @r0
.L_06030B62:
    mov.w @(2, r5), r0
    mov.w .L_wpool_06030BA2, r3
    extu.w r0, r6
    tst r6, r3
    bf .L_06030B72
    mov.w .L_wpool_06030BA4, r2
    tst r6, r2
    bt .L_06030BBC
.L_06030B72:
    mov #0x0, r6
    mov #0x1, r5
    jsr @r13
    mov r6, r4
    mov #0x0, r3
    mov.l .L_DAT_0604236A_06030BB0, r1
    mov #0x6, r2
    mov.b r3, @r8
    mov.b r2, @r1
    mov.l .L_FUN_06034B94_06030BB8, r3
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
.L_wpool_06030B9A:
    .2byte 0x1000
.L_wpool_06030B9C:
    .2byte 0x2000
.L_wpool_06030B9E:
    .2byte 0x0400
.L_wpool_06030BA0:
    .2byte 0x0200
.L_wpool_06030BA2:
    .2byte 0x0100
.L_wpool_06030BA4:
    .2byte 0x0800
    .2byte 0xFFFF
    .balign 4
.L_DAT_06053998_06030BA8:
    .4byte DAT_06053998
.L_DAT_060536A0_06030BAC:
    .4byte DAT_060536A0
.L_DAT_0604236A_06030BB0:
    .4byte DAT_0604236A
.L_DAT_06042554_06030BB4:
    .4byte DAT_06042554
.L_FUN_06034B94_06030BB8:
    .4byte FUN_06034B94
.L_06030BBC:
    mov.w .L_wpool_06030CE2, r3
    tst r4, r3
    bt/s .L_06030BFE
    mov #0x13, r5
    mov.b @r14, r2
    cmp/ge r5, r2
    bf .L_06030BCE
    bra .L_06030CCE
    nop
.L_06030BCE:
    mov #0x1, r6
    mov r6, r5
    jsr @r13
    mov #0x0, r4
    mov.b @r11, r2
    add #-0x1, r2
    mov.b r2, @r11
    mov.b @r11, r3
    cmp/pz r3
    bt .L_06030BEC
    mov.b @r14, r3
    mov.l .L_DAT_06042556_06030CE4, r0
    add #-0xA, r3
    mov.b @(r0, r3), r2
    mov.b r2, @r11
.L_06030BEC:
    mov.b @r14, r0
    add #-0xA, r0
    mov.b @r11, r3
    bsr FUN_06030D10
    mov.b r3, @(r0, r12)
    jsr @r10
    nop
    bra .L_06030CCE
    nop
.L_06030BFE:
    mov.l .L_pool_06030CE8, r2
    tst r2, r4
    bt .L_06030CCE
    mov.b @r14, r3
    cmp/ge r5, r3
    bt .L_06030CCE
    mov #0x1, r6
    mov r6, r5
    jsr @r13
    mov #0x0, r4
    mov.b @r11, r3
    mov.l .L_DAT_06042556_06030CE4, r0
    add #0x1, r3
    mov.b r3, @r11
    mov.b @r11, r2
    mov.b @r14, r3
    add #-0xA, r3
    mov.b @(r0, r3), r1
    extu.b r1, r1
    cmp/gt r1, r2
    bf .L_06030C2C
    mov #0x0, r2
    mov.b r2, @r11
.L_06030C2C:
    mov.b @r14, r0
    add #-0xA, r0
    mov.b @r11, r3
    bsr FUN_06030D10
    mov.b r3, @(r0, r12)
    jsr @r10
    nop
    bra .L_06030CCE
    nop
.L_06030C3E:
    mov.b @r8, r2
    add #0x1, r2
    mov.b r2, @r8
    mov.b @r8, r0
    extu.b r0, r0
    cmp/eq #0x55, r0
    bf .L_06030CCE
    mov.l .L_DAT_0604236A_06030CEC, r2
    mov #0x16, r1
    mov.b r1, @r2
    mov.l .L_FUN_060356A6_06030CF0, r1
    jsr @r1
    nop
    mov.l .L_DAT_06053950_06030CF4, r0
    mov #0x1, r3
    bra .L_06030CCE
    mov.l r3, @r0
.L_06030C60:
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra FUN_0603176C
    mov.l @r15+, r14
.L_06030C74:
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra FUN_06031AE8
    mov.l @r15+, r14
.L_06030C88:
    mov.l .L_DAT_0604236A_06030CEC, r0
    mov #0x0, r1
    mov.b r1, @r8
    mov #0x6, r2
    mov.l .L_FUN_06034B94_06030CF8, r1
    mov.b r2, @r0
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r1
    mov.l @r15+, r14
.L_06030CA8:
    mov.l .L_FUN_060365F2_06030CFC, r1
    jsr @r1
    nop
    mov #0x3, r3
    mov.l .L_DAT_06042369_06030D00, r1
    mov.b r3, @r1
    mov.l .L_FUN_06032428_06030D04, r4
    mov.l .L_pool_06030D08, r3
    jsr @r3
    nop
    mov.l .L_pool_06030D0C, r2
    mov #0x1, r6
    mov #0x0, r5
    jsr @r2
    mov r5, r4
    mov #0x0, r6
    mov r6, r5
    jsr @r13
    mov r6, r4
.L_06030CCE:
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
.L_wpool_06030CE2:
    .2byte 0x4000
    .balign 4
.L_DAT_06042556_06030CE4:
    .4byte DAT_06042556
.L_pool_06030CE8:
    .4byte 0x00008000
.L_DAT_0604236A_06030CEC:
    .4byte DAT_0604236A
.L_FUN_060356A6_06030CF0:
    .4byte FUN_060356A6
.L_DAT_06053950_06030CF4:
    .4byte DAT_06053950
.L_FUN_06034B94_06030CF8:
    .4byte FUN_06034B94
.L_FUN_060365F2_06030CFC:
    .4byte FUN_060365F2
.L_DAT_06042369_06030D00:
    .4byte DAT_06042369
.L_FUN_06032428_06030D04:
    .4byte FUN_06032428
.L_pool_06030D08:
    .4byte 0x0600584C
.L_pool_06030D0C:
    .4byte 0x060079E8
