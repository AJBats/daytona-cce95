/* FUN_0603FFBC: CCE's 0603FFBC-0603FFCF */
    .global FUN_0603FFBC
FUN_0603FFBC:
    add #-0xC, r15
    mov r15, r5
    mov.l r1, @(0, r5)
    mov.l r2, @(4, r5)
    sts.l pr, @-r15
    bsr FUN_0603FFD0
    mov.l r3, @(8, r5)
    lds.l @r15+, pr
    rts
    add #0xC, r15
