/* unused_set_lens: CCE's 060337A0-060337B9
 * Sets both CPUs' lens: r4 is how many dots a thing as wide as it is far away takes. */
    .global unused_set_lens
unused_set_lens:
    stc.l gbr, @-r15
    sts.l pr, @-r15
    mov.l r14, @-r15
    mov.l .L_pool_060337DC, r14
    bsr FUN_060337BA
    ldc r14, gbr
    mov.l .L_pool_060337E0, r14
    bsr FUN_060337BA
    ldc r14, gbr
    mov.l @r15+, r14
    lds.l @r15+, pr
    rts
    ldc.l @r15+, gbr
