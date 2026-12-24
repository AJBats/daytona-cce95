/* call_r5: CCE's 06007300-06007309
 * Calls the program at r5, r4 passed on. */
    .global call_r5
call_r5:
    sts.l pr, @-r15
    jsr @r5
    lds.l @r15+, pr
    rts
    nop
