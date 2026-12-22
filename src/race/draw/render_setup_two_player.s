/* render_setup_two_player: CCE's 0604559C-060455CF
 * Sets up both CPUs' render contexts for the split screen; the slave does its own part
 * (render_setup_two_player_slave). */
    .global render_setup_two_player
render_setup_two_player:
    sts.l pr, @-r15
    mov.l .L_clear_buckets_060455F4, r0
    jsr @r0
    nop
    mov.l .L_camera_view_2p_060455F8, r0
    jsr @r0
    nop
    bsr FUN_06045378
    nop
    mov.l .L_pool_060455FC, r1
    mov.w .L_wpool_060455EE, r0
    mov.w r0, @r1
    mov.l .L_pool_06045600, r1
    mov.w r0, @r1
    mov.l .L_render_setup_two_player_slave_06045604, r4
    mov.l .L_pool_06045608, r0
    jsr @r0
    nop
    mov.l .L_pool_0604560C, r14
    ldc r14, gbr
    mov.w .L_wpool_060455F0, r0
    bsr FUN_060456CC
    mov.w r0, @(140, gbr)
    lds.l @r15+, pr
    rts
    nop
