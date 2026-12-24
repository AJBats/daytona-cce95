/* FUN_0600EF72: CCE's 0600EF72-0600EFCB */
    .global FUN_0600EF72
FUN_0600EF72:
    mov.l r14, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_DAT_060136EC_0600F094, r14
    mov.l @r14, r1
    mov.w .L_wpool_0600F07E, r0
    mov.l @(r0, r1), r0
    tst r0, r0
    bt .L_0600EF8E
    mov #-0x1, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600EF8E:
    mov #0x1, r3
    mov.w .L_wpool_0600F07E, r0
    mov.l r3, @(r0, r1)
    mov.l @r14, r2
    add #0x4, r0
    mov.l r4, @(r0, r2)
    add #0x4, r0
    mov.l @r14, r3
    mov #0x0, r2
    mov.l r5, @(r0, r3)
    mov r15, r4
    mov.l @r14, r3
    add #0x4, r0
    mov.l r6, @(r0, r3)
    add #0x4, r0
    mov.l @r14, r3
    mov.l r2, @(r0, r3)
    mov.l @r14, r3
    add #0x4, r0
    mov.l r7, @(r0, r3)
    mov.l @r14, r3
    mov.l @(12, r15), r2
    mov.w .L_wpool_0600F080, r0
    mov.l r2, @(r0, r3)
    bsr FUN_0600F8AA
    nop
    mov #0x0, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
