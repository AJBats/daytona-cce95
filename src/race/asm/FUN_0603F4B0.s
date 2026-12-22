/* FUN_0603F4B0: CCE's 0603F4B0-0603F4BD */
    .global FUN_0603F4B0
FUN_0603F4B0:
    sts.l pr, @-r15
    mov.l .L_pool_0603F71C, r0
    jsr @r0
    nop
    lds.l @r15+, pr
    rts
    mov r2, r0
