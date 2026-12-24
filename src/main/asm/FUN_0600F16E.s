/* FUN_0600F16E: CCE's 0600F16E-0600F1D5 */
    .global FUN_0600F16E
FUN_0600F16E:
    sts.l pr, @-r15
    mov.l .L_DAT_060136EC_0600F1A4, r2
    add #-0x10, r15
    mov.l r4, @r15
    mov.l @r2, r3
    mov.l @(56, r3), r1
    cmp/eq r5, r1
    bt .L_0600F186
    add #0x10, r15
    lds.l @r15+, pr
    rts
    mov #-0x9, r0
.L_0600F186:
    mov r15, r4
    add #0x4, r4
    bsr FUN_0600F0E6
    nop
    mov.l .L_DAT_060136E8_0600F1B8, r3
    mov.l @r3, r4
    tst r4, r4
    bt .L_0600F1C4
    add #0x10, r15
    lds.l @r15+, pr
    rts
    mov r4, r0
.L_wpool_0600F19E:
    .2byte 0x0338
.L_wpool_0600F1A0:
    .2byte 0x033C
    .2byte 0xFFFF
    .balign 4
.L_DAT_060136EC_0600F1A4:
    .4byte DAT_060136EC
.L_DAT_060136F0_0600F1A8:
    .4byte DAT_060136F0
.L_FUN_06009C18_0600F1AC:
    .4byte FUN_06009C18
.L_FUN_06009BD8_0600F1B0:
    .4byte FUN_06009BD8
.L_FUN_0600A012_0600F1B4:
    .4byte FUN_0600A012
.L_DAT_060136E8_0600F1B8:
    .4byte DAT_060136E8
.L_FUN_06009FAE_0600F1BC:
    .4byte FUN_06009FAE
.L_FUN_06010124_0600F1C0:
    .4byte FUN_06010124
.L_0600F1C4:
    mov.l @r15, r4
    mov.l .L_FUN_06009FAE_0600F2CC, r3
    jsr @r3
    nop
    mov #0x0, r0
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
