/* FUN_06045620: CCE's 06045620-0604562B */
    .global FUN_06045620
FUN_06045620:
    sts.l pr, @-r15
    bsr FUN_06045664
    nop
    lds.l @r15+, pr
    rts
    nop
