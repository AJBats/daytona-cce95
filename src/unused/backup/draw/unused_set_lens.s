/* unused_set_lens: CCE's 0602DA08-0602DA21
 * Sets both CPUs' lens: r4 is how many dots a thing as wide as it is far away takes. */
    .global unused_set_lens
unused_set_lens:
    stc.l gbr, @-r15
    sts.l pr, @-r15
    mov.l r14, @-r15
    mov.l .L_pool_0602DA44, r14
    bsr FUN_0602DA22
    ldc r14, gbr
    mov.l .L_pool_0602DA48, r14
    bsr FUN_0602DA22
    ldc r14, gbr
    mov.l @r15+, r14
    lds.l @r15+, pr
    rts
    ldc.l @r15+, gbr
