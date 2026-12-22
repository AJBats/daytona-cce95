/* draw_view_two_player_slave: CCE's 0602AE44-0602AE73
 * The slave CPU's side of draw_view_two_player_start. */
    .global draw_view_two_player_slave
draw_view_two_player_slave:
    sts.l pr, @-r15
    mov.l .L_pool_0602AE64, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_render_context_select_0602AE68, r0
    jsr @r0
    nop
    mov.l .L_pool_0602AE6C, r1
    mov.l @(4, r1), r4
    mov.l @(8, r1), r5
    mov.l .L_draw_view_two_player_0602AE70, r0
    jsr @r0
    nop
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_pool_0602AE64:
    .4byte 0xFFFFFE92
.L_render_context_select_0602AE68:
    .4byte render_context_select
.L_pool_0602AE6C:
    .4byte 0x06005100
.L_draw_view_two_player_0602AE70:
    .4byte draw_view_two_player
