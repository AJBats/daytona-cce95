/* draw_view_two_player_start: CCE's 0602AE18-0602AE43
 * Has the slave CPU draw one player's view. */
    .global draw_view_two_player_start
draw_view_two_player_start:
    sts.l pr, @-r15
    mov.l .L_pool_0602AE34, r0
    jsr @r0
    nop
    mov.l .L_pool_0602AE38, r1
    mov.l r4, @(4, r1)
    mov.l r5, @(8, r1)
    mov.l .L_draw_view_two_player_slave_0602AE3C, r4
    mov.l .L_pool_0602AE40, r0
    jsr @r0
    nop
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_pool_0602AE34:
    .4byte main_wait_slave
.L_pool_0602AE38:
    .4byte SLAVE_ROUTINE
.L_draw_view_two_player_slave_0602AE3C:
    .4byte draw_view_two_player_slave
.L_pool_0602AE40:
    .4byte main_run_on_slave
