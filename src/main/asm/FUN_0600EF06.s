/* FUN_0600EF06: CCE's 0600EF06-0600EF71 */
    .global FUN_0600EF06
FUN_0600EF06:
    sts.l pr, @-r15
    mov.l .L_DAT_060136EC_0600EF4C, r2
    add #-0x10, r15
    mov.l r4, @r15
    mov.l @r2, r3
    mov.l @(56, r3), r1
    cmp/eq r5, r1
    bt .L_0600EF1E
    add #0x10, r15
    lds.l @r15+, pr
    rts
    mov #-0x9, r0
.L_0600EF1E:
    mov r15, r4
    add #0x4, r4
    bsr FUN_0600F0E6
    nop
    mov.l .L_DAT_060136E8_0600EF50, r3
    mov.l @r3, r4
    tst r4, r4
    bt .L_0600EF54
    add #0x10, r15
    lds.l @r15+, pr
    rts
    mov r4, r0
.L_wpool_0600EF36:
    .2byte 0x00FF
.L_wpool_0600EF38:
    .2byte 0x0304
    .2byte 0xFFFF
    .balign 4
.L_FUN_060095B8_0600EF3C:
    .4byte FUN_060095B8
.L_FUN_06010550_0600EF40:
    .4byte FUN_06010550
.L_FUN_060104D0_0600EF44:
    .4byte FUN_060104D0
.L_FUN_060100B8_0600EF48:
    .4byte FUN_060100B8
.L_DAT_060136EC_0600EF4C:
    .4byte DAT_060136EC
.L_DAT_060136E8_0600EF50:
    .4byte DAT_060136E8
.L_0600EF54:
    mov.l .L_FUN_0600A01A_0600F088, r3
    jsr @r3
    mov #-0x15, r4
    mov.l @r15, r4
    mov.l .L_FUN_06009F10_0600F08C, r3
    jsr @r3
    nop
    mov #0x1, r2
    mov.l .L_DAT_060136F0_0600F090, r3
    mov #0x0, r0
    mov.l r2, @r3
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
