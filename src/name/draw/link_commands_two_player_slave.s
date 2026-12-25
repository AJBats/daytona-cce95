/* link_commands_two_player_slave: CCE's 06035A0E-06035A5F
 * The slave CPU's half of link_commands_two_player. */
    .global link_commands_two_player_slave
link_commands_two_player_slave:
    sts.l pr, @-r15
    mov.l .L_pool_06035A58, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_pool_06035A3C, r1
    mov.l @(4, r1), r6
    mov.l @(8, r1), r7
    mov.l .L_pool_06035A5C, r4
    mov.l .L_pool_06035A4C, r5
    bsr link_buckets_two_player
    nop
    mov.l .L_pool_06035A3C, r1
    mov.l r6, @(4, r1)
    lds.l @r15+, pr
    rts
    mov.l r7, @(8, r1)
.L_wpool_06035A2E:
    .2byte 0x01A8
.L_wpool_06035A30:
    .2byte 0x01C8
.L_wpool_06035A32:
    .2byte 0x01BC
.L_wpool_06035A34:
    .2byte 0x01DC
.L_wpool_06035A36:
    .2byte 0x01AC
.L_wpool_06035A38:
    .2byte 0x01CC
    .2byte 0x0000
    .balign 4
.L_pool_06035A3C:
    .4byte SLAVE_LIST_END_THROUGH
.L_link_commands_two_player_slave_06035A40:
    .4byte link_commands_two_player_slave
.L_pool_06035A44:
    .4byte main_run_on_slave
.L_pool_06035A48:
    .4byte THROUGH + BUCKETS + 0x27FC
.L_pool_06035A4C:
    .4byte 0x00000500
.L_pool_06035A50:
    .4byte COMMANDS
.L_pool_06035A54:
    .4byte main_wait_slave
.L_pool_06035A58:
    .4byte SH2_CCR
.L_pool_06035A5C:
    .4byte THROUGH + BUCKETS_SECOND_VIEW + 0x27FC
