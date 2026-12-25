/* unused_render_start_both: CCE's 0602D942-0602D973
 * Starts a tick's drawing on both CPUs: each one's render context at its first command slot. */
    .global unused_render_start_both
unused_render_start_both:
    sts.l pr, @-r15
    bsr unused_render_start_each
    nop
    lds.l @r15+, pr
    rts
    nop
.L_wpool_0602D94E:
    .2byte 0x0040
.L_wpool_0602D950:
    .2byte 0x0080
    .2byte 0x0000
    .balign 4
.L_unused_clear_buckets_0602D954:
    .4byte unused_clear_buckets
.L_unused_vdp1_setup_two_player_0602D958:
    .4byte unused_vdp1_setup_two_player
.L_pool_0602D95C:
    .4byte RENDER_MASTER + 0x1A
.L_pool_0602D960:
    .4byte RENDER_SLAVE + 0x1A
.L_unused_render_setup_two_player_slave_0602D964:
    .4byte unused_render_setup_two_player_slave
.L_pool_0602D968:
    .4byte main_run_on_slave
.L_pool_0602D96C:
    .4byte RENDER_MASTER
.L_pool_0602D970:
    .4byte RENDER_SLAVE
