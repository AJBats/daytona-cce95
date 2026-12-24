/* render_setup_two_player_slave: CCE's 060336C8-060336D9
 * The slave CPU's part of the split screen's setup. */
    .global render_setup_two_player_slave
render_setup_two_player_slave:
    sts.l pr, @-r15
    mov.l .L_pool_06033708, r14
    ldc r14, gbr
    mov.w .L_wpool_060336E8, r0
    bsr set_lens_ratio
    mov.w r0, @(140, gbr)
    lds.l @r15+, pr
    rts
    nop
