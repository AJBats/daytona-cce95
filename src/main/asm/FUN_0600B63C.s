/* FUN_0600B63C: CCE's 0600B63C-0600B6C5 */
    .global FUN_0600B63C
FUN_0600B63C:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    add #-0x10, r15
    mov.l r4, @r15
    mov r15, r4
    add #0x4, r4
    bsr FUN_0600B5A0
    nop
    mov r0, r13
    tst r13, r13
    bt .L_0600B67C
    bra .L_0600B68C
    mov #0x0, r14
.L_wpool_0600B658:
    .2byte 0x00C4
.L_wpool_0600B65A:
    .2byte 0x0460
.L_wpool_0600B65C:
    .2byte 0x009C
.L_wpool_0600B65E:
    .2byte 0x0096
.L_wpool_0600B660:
    .2byte 0x00A6
.L_wpool_0600B662:
    .2byte 0x0800
.L_wpool_0600B664:
    .2byte 0x0080
    .2byte 0xFFFF
    .balign 4
.L_DAT_06011B14_0600B668:
    .4byte DAT_06011B14
.L_FUN_06008F20_0600B66C:
    .4byte FUN_06008F20
.L_DAT_06013620_0600B670:
    .4byte DAT_06013620
.L_FUN_06008F54_0600B674:
    .4byte FUN_06008F54
.L_FUN_06008E60_0600B678:
    .4byte FUN_06008E60
.L_0600B67C:
    bsr FUN_0600B2C4
    nop
    mov r0, r4
    mov r15, r5
    add #0x4, r5
    bsr FUN_0600B49C
    mov #0x0, r6
    mov r0, r14
.L_0600B68C:
    mov.l .L_DAT_06013620_0600B784, r3
    mov.l @r3, r0
    mov.w .L_wpool_0600B77C, r1
    mov.l @(r0, r1), r0
    tst #0x1, r0
    bt .L_0600B6A0
    tst r14, r14
    bf .L_0600B6A0
    bra .L_0600B6BC
    mov r13, r0
.L_0600B6A0:
    mov.l @r15, r5
    mov r15, r6
    mov.l .L_FUN_0600CAB8_0600B788, r3
    add #0x4, r6
    mov.l @(4, r6), r6
    jsr @r3
    mov r14, r4
    tst r14, r14
    mov.l r0, @r15
    bt .L_0600B6BA
    mov.l .L_FUN_0600A62C_0600B78C, r3
    jsr @r3
    mov r14, r4
.L_0600B6BA:
    mov.l @r15, r0
.L_0600B6BC:
    add #0x10, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
