/* FUN_060400AE: CCE's 060400AE-060400C3 */
    .global FUN_060400AE
FUN_060400AE:
    add #-0xC, r15
    mov r15, r5
    mov.l r1, @(0, r5)
    mov.l r2, @(4, r5)
    sts.l pr, @-r15
    bsr FUN_060400C4
    mov.l r3, @(8, r5)
    lds.l @r15+, pr
    rts
    add #0xC, r15
    nop
