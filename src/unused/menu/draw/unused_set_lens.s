/* unused_set_lens: CCE's 06038448-06038461
 * Sets both CPUs' lens: r4 is how many dots a thing as wide as it is far away takes. */
    .global unused_set_lens
unused_set_lens:
    stc.l gbr, @-r15
    sts.l pr, @-r15
    mov.l r14, @-r15
    mov.l .L_DAT_06057800_06038484, r14
    bsr FUN_06038462
    ldc r14, gbr
    mov.l .L_FUN_06057C00_06038488, r14
    bsr FUN_06038462
    ldc r14, gbr
    mov.l @r15+, r14
    lds.l @r15+, pr
    rts
    ldc.l @r15+, gbr
