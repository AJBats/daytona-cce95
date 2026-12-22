/* FUN_06045614: CCE's 06045614-0604561F */
    .global FUN_06045614
FUN_06045614:
    sts.l pr, @-r15
    bsr FUN_06045650
    nop
    lds.l @r15+, pr
    rts
    nop
