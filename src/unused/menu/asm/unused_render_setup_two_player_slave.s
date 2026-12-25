/* unused_render_setup_two_player_slave: CCE's 06038370-06038381
 * The same code as the backup program's unused_render_setup_two_player_slave.
 * Nothing in the program leads here. */
    .global unused_render_setup_two_player_slave
unused_render_setup_two_player_slave:
    sts.l pr, @-r15
    mov.l .L_FUN_06057C00_060383B0, r14
    ldc r14, gbr
    mov.w .L_wpool_06038390, r0
    bsr set_lens_ratio
    mov.w r0, @(140, gbr)
    lds.l @r15+, pr
    rts
    nop
