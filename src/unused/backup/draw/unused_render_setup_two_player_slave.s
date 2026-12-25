/* unused_render_setup_two_player_slave: CCE's 0602D930-0602D941
 * The slave CPU's part of the split screen's setup. */
    .global unused_render_setup_two_player_slave
unused_render_setup_two_player_slave:
    sts.l pr, @-r15
    mov.l .L_pool_0602D970, r14
    ldc r14, gbr
    mov.w .L_wpool_0602D950, r0
    bsr unused_set_lens_ratio
    mov.w r0, @(140, gbr)
    lds.l @r15+, pr
    rts
    nop
