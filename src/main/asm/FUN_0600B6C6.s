/* FUN_0600B6C6: CCE's 0600B6C6-0600B75D */
    .global FUN_0600B6C6
FUN_0600B6C6:
    mov #0x50, r0
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov r4, r13
    sts.l pr, @-r15
    add #0xC, r13
    add #-0x4, r15
    mov.l @(r0, r13), r0
    cmp/eq #0x4, r0
    bf/s .L_0600B6E4
    mov r4, r12
    mov #0x50, r0
    bra .L_0600B752
    mov.l @(r0, r13), r0
.L_0600B6E4:
    mov.l .L_DAT_06013620_0600B784, r14
    mov.l @r14, r4
    mov.w .L_wpool_0600B77E, r0
    mov.l @(r0, r4), r5
    tst r5, r5
    bt .L_0600B6F8
    cmp/eq r12, r5
    bt .L_0600B6F8
    bra .L_0600B752
    mov #0x7, r0
.L_0600B6F8:
    mov.l @(28, r13), r2
    mov r4, r3
    shll2 r2
    shll2 r2
    add #0x4, r3
    add r3, r2
    mov.l r2, @r15
    mov r2, r3
    mov.l @r3, r2
    jsr @r2
    mov r13, r4
    cmp/eq #0x1, r0
    bf/s .L_0600B71C
    mov r0, r5
    mov.l @r14, r2
    mov.w .L_wpool_0600B77E, r0
    bra .L_0600B740
    mov.l r12, @(r0, r2)
.L_0600B71C:
    mov r5, r0
    cmp/eq #0x4, r0
    bf .L_0600B740
    mov.l @r14, r3
    mov.w .L_wpool_0600B77E, r0
    mov.l @(r0, r3), r2
    cmp/eq r12, r2
    bf .L_0600B740
    mov.l @r14, r2
    mov #0x0, r4
    mov.w .L_wpool_0600B77E, r0
    mov.l r4, @(r0, r2)
    mov.l @r14, r3
    add #0x8, r0
    mov r3, r2
    mov.l r4, @(r0, r2)
    add #-0x4, r0
    mov.l r4, @(r0, r3)
.L_0600B740:
    mov #0x50, r0
    mov r12, r4
    mov.l r5, @(r0, r13)
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra FUN_0600B988
    mov.l @r15+, r14
.L_0600B752:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
