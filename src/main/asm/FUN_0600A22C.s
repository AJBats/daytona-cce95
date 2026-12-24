/* FUN_0600A22C: CCE's 0600A22C-0600A313 */
    .global FUN_0600A22C
FUN_0600A22C:
    mov.l r14, @-r15
    mov #0x0, r3
    mov.l .L_DAT_06013628_0600A2FC, r2
    mov #0x1, r1
    mov.l r13, @-r15
    mov r4, r13
    sts.l pr, @-r15
    cmp/ge r1, r13
    add #-0x4, r15
    mov.l r5, @r15
    mov.l r3, @r2
    bf/s .L_0600A24C
    mov r6, r14
    mov #0x18, r0
    cmp/gt r0, r13
    bf .L_0600A250
.L_0600A24C:
    bra .L_0600A2EC
    mov #-0x5, r0
.L_0600A250:
    mov.l @r15, r0
    tst #0x3, r0
    bt .L_0600A25A
    bra .L_0600A2EC
    mov #-0x15, r0
.L_0600A25A:
    tst r14, r14
    bt .L_0600A27C
    mov.l @r14, r4
    tst r4, r4
    bt .L_0600A26A
    mov r4, r0
    cmp/eq #0x1, r0
    bf .L_0600A278
.L_0600A26A:
    mov #0x2, r2
    mov.l @(4, r14), r3
    cmp/ge r2, r3
    bf .L_0600A278
    mov.l @(8, r14), r0
    tst r0, r0
    bf .L_0600A27C
.L_0600A278:
    bra .L_0600A2EC
    mov #-0x4, r0
.L_0600A27C:
    mov.l .L_pool_0600A300, r2
    mov.l @r2, r3
    mov.w .L_wpool_0600A2F6, r4
    jsr @r3
    mov #0x0, r5
    mov.l @r15, r3
    mov.l .L_DAT_06013620_0600A304, r2
    mov.l r3, @r2
    mov.l .L_FUN_0600B1E8_0600A308, r3
    jsr @r3
    mov r13, r4
    tst r14, r14
    bf .L_0600A29A
    bra .L_0600A29C
    mov #0x1, r4
.L_0600A29A:
    mov #0x0, r4
.L_0600A29C:
    mov.l .L_FUN_0600DC38_0600A30C, r2
    jsr @r2
    nop
    mov r0, r4
    tst r4, r4
    bf .L_0600A2CE
    mov.l .L_DAT_06013620_0600A304, r3
    mov.l @r3, r0
    mov.w .L_wpool_0600A2F8, r1
    mov.l @(r0, r1), r0
    tst #0x1, r0
    bf .L_0600A2C2
    mov.l .L_FUN_0600B388_0600A310, r2
    mov #-0x2, r4
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0600A2C2:
    bsr FUN_0600B108
    mov r14, r4
    mov r0, r14
    cmp/pz r14
    bt .L_0600A2DA
    mov r14, r4
.L_0600A2CE:
    add #0x4, r15
    mov.l .L_FUN_0600B388_0600A310, r3
    lds.l @r15+, pr
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
.L_0600A2DA:
    mov.l .L_FUN_0600B388_0600A310, r2
    jsr @r2
    mov #0x0, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600A2EA
    bra .L_0600A2EC
    mov r4, r0
.L_0600A2EA:
    mov r14, r0
.L_0600A2EC:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0600A2F6:
    .2byte 0xF7FF
.L_wpool_0600A2F8:
    .2byte 0x00C4
    .2byte 0xFFFF
    .balign 4
.L_DAT_06013628_0600A2FC:
    .4byte DAT_06013628
.L_pool_0600A300:
    .4byte 0x06000344
.L_DAT_06013620_0600A304:
    .4byte DAT_06013620
.L_FUN_0600B1E8_0600A308:
    .4byte FUN_0600B1E8
.L_FUN_0600DC38_0600A30C:
    .4byte FUN_0600DC38
.L_FUN_0600B388_0600A310:
    .4byte FUN_0600B388
