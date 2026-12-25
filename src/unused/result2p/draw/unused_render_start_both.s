/* unused_render_start_both: CCE's 0602A9FE-0602AA2F
 * Starts a tick's drawing on both CPUs: each one's render context at its first command slot. */
    .global unused_render_start_both
unused_render_start_both:
    sts.l pr, @-r15
    bsr unused_render_start_each
    nop
    lds.l @r15+, pr
    rts
    nop
.L_wpool_0602AA0A:
    .2byte 0x0038
.L_wpool_0602AA0C:
    .2byte 0x0080
    .2byte 0x0000
    .balign 4
.L_unused_clear_buckets_0602AA10:
    .4byte unused_clear_buckets
.L_unused_vdp1_setup_two_player_0602AA14:
    .4byte unused_vdp1_setup_two_player
.L_DAT_0605781A_0602AA18:
    .4byte DAT_0605781A
.L_DAT_06057C1A_0602AA1C:
    .4byte DAT_06057C1A
.L_unused_render_setup_two_player_slave_0602AA20:
    .4byte unused_render_setup_two_player_slave
.L_pool_0602AA24:
    .4byte main_run_on_slave
.L_DAT_06057800_0602AA28:
    .4byte DAT_06057800
.L_DAT_06057C00_0602AA2C:
    .4byte DAT_06057C00
