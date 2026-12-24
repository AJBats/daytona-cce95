/* FUN_0602991C: CCE's 0602991C-06029951 */
    .global FUN_0602991C
FUN_0602991C:
    sts.l pr, @-r15
    add #-0xC, r15
    mov.l r5, @r15
    mov.l r6, @(4, r15)
    mov.l r7, @(8, r15)
    mov #0x0, r6
    mov.l @(28, r15), r3
    mov.l r3, @-r15
    mov.l @(28, r15), r2
    mov.l r2, @-r15
    mov.l @(28, r15), r3
    mov.l r3, @-r15
    mov.l @(28, r15), r2
    mov.l r2, @-r15
    mov.l @(24, r15), r3
    mov.l r3, @-r15
    mov.l @(24, r15), r2
    mov.l r2, @-r15
    mov.l @(24, r15), r3
    mov.l r3, @-r15
    mov.l @(44, r15), r7
    bsr FUN_060290DA
    mov r6, r5
    add #0x28, r15
    lds.l @r15+, pr
    rts
    nop
