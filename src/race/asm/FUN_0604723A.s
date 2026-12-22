/* FUN_0604723A: CCE's 0604723A-0604724F */
    .global FUN_0604723A
FUN_0604723A:
    sts.l pr, @-r15
    bsr FUN_0604727C
    neg r8, r3
    bsr FUN_0604727C
    mov r8, r3
    mov.b @(154, gbr), r0
    add #0x2, r0
    mov.b r0, @(154, gbr)
    lds.l @r15+, pr
    rts
    nop
