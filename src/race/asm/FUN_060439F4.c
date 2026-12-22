/* FUN_060439F4  0x060439F4-0x06043B03  (generated naked asm shim) */
int FUN_060439F4(void) asm {
        mov.l r14, @-r15
        mov.l r13, @-r15
        mov.l r12, @-r15
        mov.l r11, @-r15
        mov.l r10, @-r15
        mov.l r9, @-r15
        mov.l r8, @-r15
        sts.l pr, @-r15
        mov r5, r8
        mov r6, r9
        mov.l .L_pool_06043A40, r0
        jsr @r0
        mov r4, r5
        mov.l .L_pool_06043A44, r3
        jsr @r3
        mov r8, r5
        mov.w .L_wpool_06043A3E, r5
        mov.l .L_pool_06043A48, r0
        jsr @r0
        shll8 r5
        bf .L_06043A2A
        mov.l .L_pool_06043A4C, r3
        jsr @r3
        mov.w @(12, r8), r0
        mov.l .L_pool_06043A50, r0
        jsr @r0
        mov r9, r5
    .L_06043A2A:
        add #-0x30, r4
        lds.l @r15+, pr
        mov.l @r15+, r8
        mov.l @r15+, r9
        mov.l @r15+, r10
        mov.l @r15+, r11
        mov.l @r15+, r12
        mov.l @r15+, r13
        rts
        mov.l @r15+, r14
    .L_wpool_06043A3E:
        .2byte 0x00EC
    .L_pool_06043A40:
        .4byte FUN_06044DBA
    .L_pool_06043A44:
        .4byte FUN_06044E3C
    .L_pool_06043A48:
        .4byte FUN_06047670
    .L_pool_06043A4C:
        .4byte FUN_0604507E
    .L_pool_06043A50:
        .4byte FUN_060457DC
    DAT_06043A54:
        mov.l .L_pool_06043A60, r6
        mov.w .L_wpool_06043A5C, r7
        bra FUN_06043B04
        shll8 r7
    .L_wpool_06043A5C:
        .2byte 0x02FE
    .L_wpool_06043A5E:
        .2byte 0x0000
    .L_pool_06043A60:
        .4byte 0x06056998
    DAT_06043A64:
        mov.l .L_pool_06043A70, r6
        mov.w .L_wpool_06043A6C, r7
        bra FUN_06043B04
        shll8 r7
    .L_wpool_06043A6C:
        .2byte 0x0494
    .L_wpool_06043A6E:
        .2byte 0x0000
    .L_pool_06043A70:
        .4byte 0x060569A4
    DAT_06043A74:
        mov.l .L_pool_06043A80, r6
        mov.w .L_wpool_06043A7C, r7
        bra FUN_06043B04
        shll8 r7
    .L_wpool_06043A7C:
        .2byte 0x042C
    .L_wpool_06043A7E:
        .2byte 0x0000
    .L_pool_06043A80:
        .4byte 0x060569A8
    DAT_06043A84:
        mov.l .L_pool_06043A90, r6
        mov.w .L_wpool_06043A8C, r7
        bra FUN_06043B04
        shll8 r7
    .L_wpool_06043A8C:
        .2byte 0x0711
    .L_wpool_06043A8E:
        .2byte 0x0000
    .L_pool_06043A90:
        .4byte 0x060569AC
    DAT_06043A94:
        mov.l .L_pool_06043AA0, r6
        mov.w .L_wpool_06043A9C, r7
        bra FUN_06043B04
        shll8 r7
    .L_wpool_06043A9C:
        .2byte 0x0711
    .L_wpool_06043A9E:
        .2byte 0x0000
    .L_pool_06043AA0:
        .4byte 0x060569D0
    DAT_06043AA4:
        mov.l .L_pool_06043AB0, r6
        mov.w .L_wpool_06043AAC, r7
        bra FUN_06043B04
        shll8 r7
    .L_wpool_06043AAC:
        .2byte 0x0494
    .L_wpool_06043AAE:
        .2byte 0x0000
    .L_pool_06043AB0:
        .4byte 0x060569C4
    DAT_06043AB4:
        mov.l .L_pool_06043AC0, r6
        mov.w .L_wpool_06043ABC, r7
        bra FUN_06043B04
        shll8 r7
    .L_wpool_06043ABC:
        .2byte 0x0494
    .L_wpool_06043ABE:
        .2byte 0x0000
    .L_pool_06043AC0:
        .4byte 0x060569CC
    DAT_06043AC4:
        mov.l .L_pool_06043AD0, r6
        mov.w .L_wpool_06043ACC, r7
        bra FUN_06043B04
        shll8 r7
    .L_wpool_06043ACC:
        .2byte 0x0494
    .L_wpool_06043ACE:
        .2byte 0x0000
    .L_pool_06043AD0:
        .4byte 0x06056A10
    DAT_06043AD4:
        mov.l .L_pool_06043AE0, r6
        mov.w .L_wpool_06043ADC, r7
        bra FUN_06043B04
        shll8 r7
    .L_wpool_06043ADC:
        .2byte 0x0494
    .L_wpool_06043ADE:
        .2byte 0x0000
    .L_pool_06043AE0:
        .4byte 0x06056A0C
    DAT_06043AE4:
        mov.l .L_pool_06043AF0, r6
        mov.w .L_wpool_06043AEC, r7
        bra FUN_06043B04
        shll8 r7
    .L_wpool_06043AEC:
        .2byte 0x0711
    .L_wpool_06043AEE:
        .2byte 0x0000
    .L_pool_06043AF0:
        .4byte 0x06056A18
    DAT_06043AF4:
        mov.l .L_pool_06043B00, r6
        mov.w .L_wpool_06043AFC, r7
        bra FUN_06043B04
        shll8 r7
    .L_wpool_06043AFC:
        .2byte 0x0711
    .L_wpool_06043AFE:
        .2byte 0x0000
    .L_pool_06043B00:
        .4byte 0x06056A1C
}
