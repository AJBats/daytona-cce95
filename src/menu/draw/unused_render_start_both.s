/* unused_render_start_both: CCE's 06038382-060383B3
 * Starts a tick's drawing on both CPUs: each one's render context at its first command slot. */
    .global unused_render_start_both
unused_render_start_both:
    sts.l pr, @-r15
    bsr unused_render_start_each
    nop
    lds.l @r15+, pr
    rts
    nop
.L_wpool_0603838E:
    .2byte 0x0040
.L_wpool_06038390:
    .2byte 0x0080
    .2byte 0x0000
    .balign 4
.L_unused_clear_buckets_06038394:
    .4byte unused_clear_buckets
.L_unused_vdp1_setup_two_player_06038398:
    .4byte unused_vdp1_setup_two_player
.L_DAT_0605781A_0603839C:
    .4byte DAT_0605781A
.L_FUN_06057C1A_060383A0:
    .4byte FUN_06057C1A
.L_unused_render_setup_two_player_slave_060383A4:
    .4byte unused_render_setup_two_player_slave
.L_pool_060383A8:
    .4byte main_run_on_slave
.L_DAT_06057800_060383AC:
    .4byte DAT_06057800
.L_FUN_06057C00_060383B0:
    .4byte FUN_06057C00
