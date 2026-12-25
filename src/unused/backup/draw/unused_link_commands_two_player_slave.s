/* unused_link_commands_two_player_slave: CCE's 0602FC76-0602FCC7
 * The slave CPU's half of link_commands_two_player. */
    .global unused_link_commands_two_player_slave
unused_link_commands_two_player_slave:
    sts.l pr, @-r15
    mov.l .L_pool_0602FCC0, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_pool_0602FCA4, r1
    mov.l @(4, r1), r6
    mov.l @(8, r1), r7
    mov.l .L_pool_0602FCC4, r4
    mov.l .L_pool_0602FCB4, r5
    bsr unused_link_buckets_two_player
    nop
    mov.l .L_pool_0602FCA4, r1
    mov.l r6, @(4, r1)
    lds.l @r15+, pr
    rts
    mov.l r7, @(8, r1)
.L_wpool_0602FC96:
    .2byte 0x01A8
.L_wpool_0602FC98:
    .2byte 0x01C8
.L_wpool_0602FC9A:
    .2byte 0x01BC
.L_wpool_0602FC9C:
    .2byte 0x01DC
.L_wpool_0602FC9E:
    .2byte 0x01AC
.L_wpool_0602FCA0:
    .2byte 0x01CC
    .2byte 0x0000
    .balign 4
.L_pool_0602FCA4:
    .4byte SLAVE_LIST_END_THROUGH
.L_unused_link_commands_two_player_slave_0602FCA8:
    .4byte unused_link_commands_two_player_slave
.L_pool_0602FCAC:
    .4byte main_run_on_slave
.L_pool_0602FCB0:
    .4byte THROUGH + BUCKETS + 0x27FC
.L_pool_0602FCB4:
    .4byte 0x00000500
.L_pool_0602FCB8:
    .4byte COMMANDS
.L_pool_0602FCBC:
    .4byte main_wait_slave
.L_pool_0602FCC0:
    .4byte SH2_CCR
.L_pool_0602FCC4:
    .4byte THROUGH + BUCKETS_SECOND_VIEW + 0x27FC
