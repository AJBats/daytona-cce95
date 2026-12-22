/* FUN_06044D64: CCE's 06044D64-06044D73 */
    .global FUN_06044D64
FUN_06044D64:
    sts.l pr, @-r15
    bsr FUN_06044D74
    nop
    mov r4, r0
    lds.l @r15+, pr
    rts
    nop
    nop
