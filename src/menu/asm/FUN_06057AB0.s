/* FUN_06057AB0: CCE's 06057AB0-06057ADD */
    .global FUN_06057AB0
FUN_06057AB0:
    sts.l pr, @-r15
    add #-0xC, r15
    mov.l r4, @(4, r15)
    mov.w r5, @r15
    bsr FUN_06057998
    nop
    mov.l r0, @(8, r15)
    mov.l .L_pool_06057C8C, r2
    mov.w @r15, r5
    mov.l @r2, r3
    mov.l @(4, r15), r4
    mov.l @(4, r3), r1
    jsr @r1
    nop
    mov.l r0, @r15
    mov.l @(8, r15), r4
    bsr FUN_060579E8
    nop
    mov.l @r15, r0
    add #0xC, r15
    lds.l @r15+, pr
    rts
    nop
