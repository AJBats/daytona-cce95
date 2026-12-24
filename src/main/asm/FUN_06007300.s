/* FUN_06007300: CCE's 06007300-06007309 */
    .global FUN_06007300
FUN_06007300:
    sts.l pr, @-r15
    jsr @r5
    lds.l @r15+, pr
    rts
    nop
