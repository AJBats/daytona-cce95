/* FUN_060470C4: CCE's 060470C4-060470D5 */
    .global FUN_060470C4
FUN_060470C4:
    sts.l pr, @-r15
    bsr FUN_06047118
    neg r9, r3
    mov.b @(153, gbr), r0
    add #0x1, r0
    mov.b r0, @(153, gbr)
    lds.l @r15+, pr
    rts
    nop
