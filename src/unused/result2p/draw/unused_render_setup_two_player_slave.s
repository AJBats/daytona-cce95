/* unused_render_setup_two_player_slave: CCE's 0602A9EC-0602A9FD
 * The slave CPU's part of the split screen's setup. */
    .global unused_render_setup_two_player_slave
unused_render_setup_two_player_slave:
    sts.l pr, @-r15
    mov.l .L_DAT_06057C00_0602AA2C, r14
    ldc r14, gbr
    mov.w .L_wpool_0602AA0C, r0
    bsr unused_set_lens_ratio
    mov.w r0, @(140, gbr)
    lds.l @r15+, pr
    rts
    nop
