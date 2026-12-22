/* FUN_06040018: CCE's 06040018-0604002B */
    .global FUN_06040018
FUN_06040018:
    add #-0xC, r15
    mov r15, r5
    mov.l r1, @(0, r5)
    mov.l r2, @(4, r5)
    sts.l pr, @-r15
    bsr FUN_0604002C
    mov.l r3, @(8, r5)
    lds.l @r15+, pr
    rts
    add #0xC, r15
