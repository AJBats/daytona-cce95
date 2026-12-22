/* set_lens: CCE's 060456A8-060456C1
 * Sets both CPUs' lens: r4 is how many dots a thing as wide as it is far away takes. */
    .global set_lens
set_lens:
    stc.l gbr, @-r15
    sts.l pr, @-r15
    mov.l r14, @-r15
    mov.l .L_pool_060456E4, r14
    bsr set_lens_context
    ldc r14, gbr
    mov.l .L_pool_060456E8, r14
    bsr set_lens_context
    ldc r14, gbr
    mov.l @r15+, r14
    lds.l @r15+, pr
    rts
    ldc.l @r15+, gbr
