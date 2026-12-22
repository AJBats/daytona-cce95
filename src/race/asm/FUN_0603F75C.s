/* FUN_0603F75C: CCE's 0603F75C-0603F76F */
    .global FUN_0603F75C
FUN_0603F75C:
    add #-0xC, r15
    mov r15, r5
    mov.l r1, @(0, r5)
    sts.l pr, @-r15
    bsr FUN_0603F770
    mov.l r3, @(8, r5)
    lds.l @r15+, pr
    rts
    add #0xC, r15
    nop
