/* FUN_0603FBFC: CCE's 0603FBFC-0603FC0F */
    .global FUN_0603FBFC
FUN_0603FBFC:
    sts.l pr, @-r15
    mov.l r14, @-r15
    mov r4, r14
    mov r5, r4
    bsr FUN_0603FC10
    mov r6, r5
    mov.l @r15+, r14
    lds.l @r15+, pr
    rts
    mov r6, r0
