/* link_commands_two_player_slave: CCE's 0604791A-0604796B
 * The slave CPU's half of link_commands_two_player. */
    .global link_commands_two_player_slave
link_commands_two_player_slave:
    sts.l pr, @-r15
    mov.l .L_pool_06047964, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_pool_06047948, r1
    mov.l @(4, r1), r6
    mov.l @(8, r1), r7
    mov.l .L_pool_06047968, r4
    mov.l .L_pool_06047958, r5
    bsr link_buckets_two_player
    nop
    mov.l .L_pool_06047948, r1
    mov.l r6, @(4, r1)
    lds.l @r15+, pr
    rts
    mov.l r7, @(8, r1)
.L_wpool_0604793A:
    .2byte 0x01A8
.L_wpool_0604793C:
    .2byte 0x01C8
.L_wpool_0604793E:
    .2byte 0x01BC
.L_wpool_06047940:
    .2byte 0x01DC
.L_wpool_06047942:
    .2byte 0x01AC
.L_wpool_06047944:
    .2byte 0x01CC
.L_wpool_06047946:
    .2byte 0x0000
    .balign 4
.L_pool_06047948:
    .4byte SLAVE_LIST_END_THROUGH
.L_link_commands_two_player_slave_0604794C:
    .4byte link_commands_two_player_slave
.L_pool_06047950:
    .4byte main_run_on_slave
.L_pool_06047954:
    .4byte THROUGH + BUCKETS + 0x27FC
.L_pool_06047958:
    .4byte 0x00000500
.L_pool_0604795C:
    .4byte COMMANDS
.L_pool_06047960:
    .4byte main_wait_slave
    .balign 4
.L_pool_06047964:
    .4byte SH2_CCR
.L_pool_06047968:
    .4byte THROUGH + BUCKETS_SECOND_VIEW + 0x27FC
