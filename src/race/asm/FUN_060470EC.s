/* FUN_060470EC: CCE's 060470EC-060470FD */
    .global FUN_060470EC
FUN_060470EC:
    sts.l pr, @-r15
    bsr FUN_06047118
    mov r9, r3
    mov.b @(153, gbr), r0
    add #0x1, r0
    mov.b r0, @(153, gbr)
    lds.l @r15+, pr
    rts
    nop
