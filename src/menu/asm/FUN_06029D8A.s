/* FUN_06029D8A: CCE's 06029D8A-06029DEF */
    .global FUN_06029D8A
FUN_06029D8A:
    mov r5, r0
    sts.l pr, @-r15
    add #-0xC, r15
    mov.b r4, @r15
    mov.b r0, @(4, r15)
    mov r6, r0
    mov.b r0, @(8, r15)
    mov.b @r15, r4
    bsr FUN_06029420
    nop
    extu.b r0, r0
    mov #0xA, r2
    cmp/ge r2, r0
    bt .L_06029DE8
    mov #0x7, r2
    mov.l .L_pool_06029E5C, r1
    mov #0x18, r0
    mov.l .L_pool_06029E60, r3
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov #0x5, r3
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.b @(r0, r15), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov #0x18, r0
    mov.l .L_pool_06029E54, r2
    mov.b @(r0, r15), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.l r2, @-r15
    mov #0x1C, r0
    mov.b @(r0, r15), r4
    bsr FUN_06029420
    nop
    extu.b r0, r0
    mov.l .L_pool_06029E64, r4
    mov #0x0, r5
    mov r0, r3
    shll2 r0
    shll r0
    sub r3, r0
    mov r0, r6
    bsr FUN_060290DA
    mov #0x5, r7
    add #0x1C, r15
.L_06029DE8:
    add #0xC, r15
    lds.l @r15+, pr
    rts
    nop
