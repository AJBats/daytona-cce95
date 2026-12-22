/* FUN_0603EC40: CCE's 0603EC40-0603EC53 */
    .global FUN_0603EC40
FUN_0603EC40:
    add #-0xC, r15
    mov r15, r5
    mov.l r1, @(0, r5)
    sts.l pr, @-r15
    bsr FUN_0603EC54
    mov.l r3, @(8, r5)
    lds.l @r15+, pr
    rts
    add #0xC, r15
    nop
