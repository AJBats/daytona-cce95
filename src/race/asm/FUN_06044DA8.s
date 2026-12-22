/* FUN_06044DA8: CCE's 06044DA8-06044DB7 */
    .global FUN_06044DA8
FUN_06044DA8:
    sts.l pr, @-r15
    bsr FUN_06044DB8
    nop
    mov r4, r0
    lds.l @r15+, pr
    rts
    nop
    nop
