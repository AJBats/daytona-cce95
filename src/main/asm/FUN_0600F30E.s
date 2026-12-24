/* FUN_0600F30E: CCE's 0600F30E-0600F3F5 */
    .global FUN_0600F30E
FUN_0600F30E:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_DAT_060136EC_0600F39C, r14
    mov.l @r14, r7
    mov.w .L_wpool_0600F398, r0
    mov.w .L_wpool_0600F39A, r13
    cmp/eq r13, r4
    bt/s .L_0600F336
    mov.l @(r0, r7), r12
    mov r4, r0
    cmp/eq #-0x2, r0
    bt .L_0600F336
    cmp/pz r4
    bf .L_0600F352
    mov #0x18, r2
    cmp/ge r2, r4
    bt .L_0600F352
.L_0600F336:
    cmp/pz r5
    bf .L_0600F352
    mov #0x18, r3
    cmp/ge r3, r5
    bt .L_0600F352
    cmp/eq r13, r6
    bt .L_0600F356
    mov r6, r0
    cmp/eq #-0x2, r0
    bt .L_0600F356
    cmp/pz r6
    bf .L_0600F352
    cmp/ge r3, r6
    bf .L_0600F356
.L_0600F352:
    bra .L_0600F3EA
    mov #-0x6, r0
.L_0600F356:
    cmp/eq r13, r4
    bt .L_0600F36A
    mov r4, r0
    cmp/eq #-0x2, r0
    bt .L_0600F36A
    mov r7, r0
    add #0x18, r0
    mov.b @(r0, r4), r0
    cmp/eq #0x1, r0
    bf .L_0600F386
.L_0600F36A:
    cmp/eq r13, r6
    bt .L_0600F37E
    mov r6, r0
    cmp/eq #-0x2, r0
    bt .L_0600F37E
    mov r7, r0
    add #0x18, r0
    mov.b @(r0, r6), r0
    cmp/eq #0x1, r0
    bf .L_0600F386
.L_0600F37E:
    mov r7, r0
    mov.b @(r0, r5), r0
    cmp/eq #0x1, r0
    bt .L_0600F38A
.L_0600F386:
    bra .L_0600F3EA
    mov #-0x7, r0
.L_0600F38A:
    mov #0x18, r2
    cmp/ge r2, r12
    bf .L_0600F3A0
    bra .L_0600F3EA
    mov #-0x8, r0
.L_wpool_0600F394:
    .2byte 0x0360
.L_wpool_0600F396:
    .2byte 0x0364
.L_wpool_0600F398:
    .2byte 0x01DC
.L_wpool_0600F39A:
    .2byte 0x00FF
    .balign 4
.L_DAT_060136EC_0600F39C:
    .4byte DAT_060136EC
.L_0600F3A0:
    mov.w .L_wpool_0600F486, r0
    mov.l @(r0, r7), r1
    tst r1, r1
    bf .L_0600F3AE
    mov.w .L_wpool_0600F486, r0
    mov #0x1, r3
    mov.l r3, @(r0, r7)
.L_0600F3AE:
    mov r12, r7
    mov.w .L_wpool_0600F48A, r0
    mov r12, r3
    mov.l @r14, r2
    shll r7
    add r3, r7
    shll2 r7
    mov.w .L_wpool_0600F488, r3
    exts.w r7, r7
    add r3, r2
    add r7, r2
    mov.l r4, @r2
    mov r3, r1
    mov.l @r14, r2
    mov r15, r4
    add r2, r1
    add r7, r1
    mov.l r5, @(4, r1)
    mov r3, r1
    mov.l @r14, r2
    add r2, r1
    add r1, r7
    mov.l r6, @(8, r7)
    mov.l @r14, r2
    mov.l @(r0, r2), r1
    add #0x1, r1
    mov.l r1, @(r0, r2)
    bsr FUN_0600FE9C
    nop
    mov #0x0, r0
.L_0600F3EA:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
