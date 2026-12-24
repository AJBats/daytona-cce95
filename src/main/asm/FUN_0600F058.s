/* FUN_0600F058: CCE's 0600F058-0600F0C7 */
    .global FUN_0600F058
FUN_0600F058:
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_DAT_060136EC_0600F094, r1
    mov.l @r1, r7
    mov.w .L_wpool_0600F084, r0
    mov.l @(r0, r7), r0
    tst r0, r0
    bt .L_0600F070
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov #-0x1, r0
.L_0600F070:
    mov.l @(52, r7), r3
    cmp/eq r4, r3
    bf .L_0600F0A0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov #-0x5, r0
.L_wpool_0600F07E:
    .2byte 0x030C
.L_wpool_0600F080:
    .2byte 0x0324
.L_wpool_0600F082:
    .2byte 0x0328
.L_wpool_0600F084:
    .2byte 0x0338
    .2byte 0xFFFF
    .balign 4
.L_FUN_0600A01A_0600F088:
    .4byte FUN_0600A01A
.L_FUN_06009F10_0600F08C:
    .4byte FUN_06009F10
.L_DAT_060136F0_0600F090:
    .4byte DAT_060136F0
.L_DAT_060136EC_0600F094:
    .4byte DAT_060136EC
.L_FUN_06009EBA_0600F098:
    .4byte FUN_06009EBA
.L_FUN_060100B8_0600F09C:
    .4byte FUN_060100B8
.L_0600F0A0:
    mov.w .L_wpool_0600F19E, r0
    mov #0x1, r3
    mov.l r3, @(r0, r7)
    add #0x4, r0
    mov.l @r1, r2
    mov.l r4, @(r0, r2)
    mov.l @r1, r3
    add #0x4, r0
    mov.l r5, @(r0, r3)
    mov r15, r4
    mov.l @r1, r3
    add #0x4, r0
    mov.l r6, @(r0, r3)
    bsr FUN_0600FA8C
    nop
    mov #0x0, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
