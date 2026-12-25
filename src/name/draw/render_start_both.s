/* render_start_both: CCE's 060336DA-0603370B
 * Starts a tick's drawing on both CPUs: each one's render context at its first command slot. */
    .global render_start_both
render_start_both:
    sts.l pr, @-r15
    bsr render_start_each
    nop
    lds.l @r15+, pr
    rts
    nop
.L_wpool_060336E6:
    .2byte 0x0040
.L_wpool_060336E8:
    .2byte 0x0080
    .2byte 0x0000
    .balign 4
.L_clear_buckets_060336EC:
    .4byte clear_buckets
.L_vdp1_setup_two_player_060336F0:
    .4byte vdp1_setup_two_player
.L_pool_060336F4:
    .4byte RENDER_MASTER + 0x1A
.L_pool_060336F8:
    .4byte RENDER_SLAVE + 0x1A
.L_render_setup_two_player_slave_060336FC:
    .4byte render_setup_two_player_slave
.L_pool_06033700:
    .4byte main_run_on_slave
.L_pool_06033704:
    .4byte RENDER_MASTER
.L_pool_06033708:
    .4byte RENDER_SLAVE
