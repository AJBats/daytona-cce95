/* FUN_06007BE6: CCE's 06007BE6-06007C4F */
    .global FUN_06007BE6
FUN_06007BE6:
    extu.b r4, r0
    sts.l pr, @-r15
    tst r0, r0
    add #-0x10, r15
    bt .L_06007BF6
    mov.w .L_wpool_06007C1C, r5
    bra .L_06007BF8
    nop
.L_06007BF6:
    mov #0x0, r5
.L_06007BF8:
    mov.l .L_pool_06007C48, r2
    extu.b r4, r4
    tst r4, r4
    bf/s .L_06007C12
    mov.b r5, @r2
    mov.l .L_FUN_06007C50_06007C4C, r4
    mov.l .L_FUN_06013B78_06007C34, r3
    jsr @r3
    nop
    mov r0, r4
    add #0x10, r4
    mov #0x2, r2
    mov.b r2, @r4
.L_06007C12:
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
.L_wpool_06007C1A:
    .2byte 0x00FF
.L_wpool_06007C1C:
    .2byte 0x0080
    .2byte 0xFFFF
    .balign 4
.L_DAT_06013367_06007C20:
    .4byte DAT_06013367
.L_DAT_06013368_06007C24:
    .4byte DAT_06013368
.L_DAT_06013364_06007C28:
    .4byte DAT_06013364
.L_DAT_06013365_06007C2C:
    .4byte DAT_06013365
.L_FUN_06007B2E_06007C30:
    .4byte FUN_06007B2E
.L_FUN_06013B78_06007C34:
    .4byte FUN_06013B78
.L_FUN_06009BD8_06007C38:
    .4byte FUN_06009BD8
.L_FUN_06009F10_06007C3C:
    .4byte FUN_06009F10
.L_FUN_06013BB4_06007C40:
    .4byte FUN_06013BB4
.L_FUN_06009FAE_06007C44:
    .4byte FUN_06009FAE
.L_pool_06007C48:
    .4byte 0x25A00483
.L_FUN_06007C50_06007C4C:
    .4byte FUN_06007C50
