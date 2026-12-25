/* unused_link_commands_two_player_slave: CCE's 0603A6B6-0603A707
 * The slave CPU's half of link_commands_two_player. */
    .global unused_link_commands_two_player_slave
unused_link_commands_two_player_slave:
    sts.l pr, @-r15
    mov.l .L_pool_0603A700, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_pool_0603A6E4, r1
    mov.l @(4, r1), r6
    mov.l @(8, r1), r7
    mov.l .L_pool_0603A704, r4
    mov.l .L_pool_0603A6F4, r5
    bsr unused_link_buckets_two_player
    nop
    mov.l .L_pool_0603A6E4, r1
    mov.l r6, @(4, r1)
    lds.l @r15+, pr
    rts
    mov.l r7, @(8, r1)
.L_wpool_0603A6D6:
    .2byte 0x01A8
.L_wpool_0603A6D8:
    .2byte 0x01C8
.L_wpool_0603A6DA:
    .2byte 0x01BC
.L_wpool_0603A6DC:
    .2byte 0x01DC
.L_wpool_0603A6DE:
    .2byte 0x01AC
.L_wpool_0603A6E0:
    .2byte 0x01CC
    .2byte 0x0000
    .balign 4
.L_pool_0603A6E4:
    .4byte SLAVE_LIST_END_THROUGH
.L_unused_link_commands_two_player_slave_0603A6E8:
    .4byte unused_link_commands_two_player_slave
.L_pool_0603A6EC:
    .4byte main_run_on_slave
.L_pool_0603A6F0:
    .4byte THROUGH + BUCKETS + 0x27FC
.L_pool_0603A6F4:
    .4byte 0x00000500
.L_pool_0603A6F8:
    .4byte COMMANDS
.L_pool_0603A6FC:
    .4byte main_wait_slave
.L_pool_0603A700:
    .4byte SH2_CCR
.L_pool_0603A704:
    .4byte THROUGH + BUCKETS_SECOND_VIEW + 0x27FC
