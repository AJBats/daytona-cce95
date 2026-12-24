/* FUN_0600B75E: CCE's 0600B75E-0600B801 */
    .global FUN_0600B75E
FUN_0600B75E:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r4, r14
    mov.w .L_wpool_0600B780, r0
    sts.l pr, @-r15
    mov.l .L_DAT_06013620_0600B784, r13
    add #-0x8, r15
    mov.l @r13, r4
    mov.l @(r0, r4), r4
    cmp/eq r14, r4
    bt .L_0600B790
    tst r4, r4
    bt .L_0600B790
    bra .L_0600B7F8
    mov #0x1, r0
.L_wpool_0600B77C:
    .2byte 0x00C4
.L_wpool_0600B77E:
    .2byte 0x00A8
.L_wpool_0600B780:
    .2byte 0x00B4
    .2byte 0xFFFF
    .balign 4
.L_DAT_06013620_0600B784:
    .4byte DAT_06013620
.L_FUN_0600CAB8_0600B788:
    .4byte FUN_0600CAB8
.L_FUN_0600A62C_0600B78C:
    .4byte FUN_0600A62C
.L_0600B790:
    mov r15, r3
    mov #0x0, r7
    mov.l r3, @-r15
    mov r7, r6
    mov r7, r5
    bsr FUN_0600A826
    mov r14, r4
    add #0x4, r15
    mov.l @r15, r0
    tst #0x40, r0
    bt .L_0600B7AA
    bra .L_0600B7F8
    mov #0x6, r0
.L_0600B7AA:
    mov r14, r4
    mov.l .L_FUN_0600DB9A_0600B894, r3
    jsr @r3
    add #0x6C, r4
    mov r0, r4
    tst r4, r4
    bf .L_0600B7C2
    mov.l .L_FUN_0600D542_0600B898, r3
    jsr @r3
    mov r14, r4
    bra .L_0600B7CC
    nop
.L_0600B7C2:
    mov r15, r5
    mov.l .L_FUN_0600D4D0_0600B89C, r3
    add #0x4, r5
    jsr @r3
    mov r14, r4
.L_0600B7CC:
    cmp/eq #0x6, r0
    bf/s .L_0600B7E6
    mov r0, r4
    mov.l @r13, r3
    mov.w .L_wpool_0600B892, r0
    mov.l @(r0, r3), r2
    cmp/eq r14, r2
    bf .L_0600B7F6
    mov.l @r13, r1
    mov #0x0, r3
    mov.w .L_wpool_0600B892, r0
    bra .L_0600B7F6
    mov.l r3, @(r0, r1)
.L_0600B7E6:
    mov.l @r13, r1
    mov.w .L_wpool_0600B892, r0
    mov.l @(r0, r1), r0
    tst r0, r0
    bf .L_0600B7F6
    mov.l @r13, r3
    mov.w .L_wpool_0600B892, r0
    mov.l r14, @(r0, r3)
.L_0600B7F6:
    mov r4, r0
.L_0600B7F8:
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
