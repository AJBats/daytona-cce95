/* render_start_both: CCE's 060455E2-06045613
 * Starts a tick's drawing on both CPUs: each one's render context at its first command slot. */
    .global render_start_both
render_start_both:
    sts.l pr, @-r15
    bsr render_start_each
    nop
    lds.l @r15+, pr
    rts
    nop
.L_wpool_060455EE:
    .2byte 0x0038
.L_wpool_060455F0:
    .2byte 0x0080
.L_wpool_060455F2:
    .2byte 0x0000
    .balign 4
.L_clear_buckets_060455F4:
    .4byte clear_buckets
.L_camera_view_2p_060455F8:
    /* == Ultimate: camera == */
    .4byte camera_view_2p  /* was 06047A08, the 2P VDP1 setup */
.L_pool_060455FC:
    .4byte RENDER_MASTER + 0x1A
.L_pool_06045600:
    .4byte RENDER_SLAVE + 0x1A
.L_render_setup_two_player_slave_06045604:
    .4byte render_setup_two_player_slave
.L_pool_06045608:
    .4byte main_run_on_slave
.L_pool_0604560C:
    .4byte RENDER_MASTER
.L_pool_06045610:
    .4byte RENDER_SLAVE
