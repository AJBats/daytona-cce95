/* render_setup_two_player_slave: CCE's 060455D0-060455E1
 * The slave CPU's part of render_setup_two_player. */
    .global render_setup_two_player_slave
render_setup_two_player_slave:
    sts.l pr, @-r15
    mov.l .L_pool_06045610, r14
    ldc r14, gbr
    mov.w .L_wpool_060455F0, r0
    bsr FUN_060456CC
    mov.w r0, @(140, gbr)
    lds.l @r15+, pr
    rts
    nop
