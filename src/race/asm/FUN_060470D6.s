/* FUN_060470D6: CCE's 060470D6-060470EB */
    .global FUN_060470D6
FUN_060470D6:
    sts.l pr, @-r15
    bsr FUN_06047118
    neg r9, r3
    bsr FUN_06047118
    mov r9, r3
    mov.b @(153, gbr), r0
    add #0x2, r0
    mov.b r0, @(153, gbr)
    lds.l @r15+, pr
    rts
    nop
