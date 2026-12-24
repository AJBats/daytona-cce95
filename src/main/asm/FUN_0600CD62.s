/* FUN_0600CD62: CCE's 0600CD62-0600CE39 */
    .global FUN_0600CD62
FUN_0600CD62:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r4, r14
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov r5, r10
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l @r14, r0
    tst r0, r0
    bf/s .L_0600CD8A
    mov r6, r13
    mov.l .L_FUN_06008E48_0600CDD8, r3
    mov r13, r6
    mov #0x0, r5
    jsr @r3
    mov r10, r4
    bra .L_0600CE2A
    mov #0x0, r0
.L_0600CD8A:
    mov.w .L_wpool_0600CDCE, r11
    mov.l @(8, r14), r0
    cmp/eq #-0x1, r0
    bt/s .L_0600CD9A
    mov r0, r4
    mov.w .L_wpool_0600CDCE, r3
    cmp/ge r3, r4
    bf .L_0600CDBC
.L_0600CD9A:
    mov r11, r7
    mov.l @(4, r14), r6
    mov #0x1, r5
    mov.l .L_FUN_0600A95C_0600CDDC, r3
    jsr @r3
    mov.l @r14, r4
    mov r0, r4
    cmp/eq r11, r4
    bt .L_0600CDB8
    cmp/pz r4
    bt .L_0600CDB4
    bra .L_0600CE2A
    mov r4, r0
.L_0600CDB4:
    bra .L_0600CE2A
    mov #-0x1, r0
.L_0600CDB8:
    mov #0x0, r2
    mov.l r2, @(8, r14)
.L_0600CDBC:
    mov.l @(8, r14), r4
    mov.l r4, @r15
    neg r4, r4
    add r11, r4
    cmp/hs r13, r4
    bt .L_0600CDE0
    bra .L_0600CDE2
    mov r4, r12
.L_wpool_0600CDCC:
    .2byte 0x0460
.L_wpool_0600CDCE:
    .2byte 0x0800
    .balign 4
.L_FUN_06009640_0600CDD0:
    .4byte FUN_06009640
.L_DAT_06013620_0600CDD4:
    .4byte DAT_06013620
.L_FUN_06008E48_0600CDD8:
    .4byte FUN_06008E48
.L_FUN_0600A95C_0600CDDC:
    .4byte FUN_0600A95C
.L_0600CDE0:
    mov r13, r12
.L_0600CDE2:
    mov r12, r6
    mov.l @r15, r3
    mov.l @(4, r14), r5
    add r3, r5
    mov.l .L_FUN_06008F54_0600CF50, r3
    jsr @r3
    mov r10, r4
    mov.l @(8, r14), r2
    cmp/hs r13, r12
    add r12, r2
    bt/s .L_0600CE28
    mov.l r2, @(8, r14)
    sub r12, r13
    mov.l @(4, r14), r6
    mov #0x1, r5
    mov.l .L_FUN_0600A95C_0600CF54, r2
    mov r11, r7
    jsr @r2
    mov.l @r14, r4
    mov r0, r4
    cmp/eq r11, r4
    bt .L_0600CE1A
    cmp/pz r4
    bt .L_0600CE16
    bra .L_0600CE2A
    mov r4, r0
.L_0600CE16:
    bra .L_0600CE2A
    mov #-0x1, r0
.L_0600CE1A:
    mov r13, r6
    mov.l @(4, r14), r5
    mov r12, r4
    mov.l .L_FUN_06008F54_0600CF50, r3
    jsr @r3
    add r10, r4
    mov.l r13, @(8, r14)
.L_0600CE28:
    mov #0x0, r0
.L_0600CE2A:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
