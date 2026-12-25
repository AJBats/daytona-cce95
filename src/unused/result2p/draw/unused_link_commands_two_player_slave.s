/* unused_link_commands_two_player_slave: CCE's 0602CD36-0602CD87
 * The slave CPU's half of link_commands_two_player. */
    .global unused_link_commands_two_player_slave
unused_link_commands_two_player_slave:
    sts.l pr, @-r15
    mov.l .L_pool_0602CD80, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_pool_0602CD64, r1
    mov.l @(4, r1), r6
    mov.l @(8, r1), r7
    mov.l .L_pool_0602CD84, r4
    mov.l .L_pool_0602CD74, r5
    bsr unused_link_buckets_two_player
    nop
    mov.l .L_pool_0602CD64, r1
    mov.l r6, @(4, r1)
    lds.l @r15+, pr
    rts
    mov.l r7, @(8, r1)
.L_wpool_0602CD56:
    .2byte 0x01A8
.L_wpool_0602CD58:
    .2byte 0x01C8
.L_wpool_0602CD5A:
    .2byte 0x01BC
.L_wpool_0602CD5C:
    .2byte 0x01DC
.L_wpool_0602CD5E:
    .2byte 0x01AC
.L_wpool_0602CD60:
    .2byte 0x01CC
    .2byte 0x0000
    .balign 4
.L_pool_0602CD64:
    .4byte SLAVE_LIST_END_THROUGH
.L_unused_link_commands_two_player_slave_0602CD68:
    .4byte unused_link_commands_two_player_slave
.L_pool_0602CD6C:
    .4byte main_run_on_slave
.L_pool_0602CD70:
    .4byte DAT_060627FC + 0x20000000
.L_pool_0602CD74:
    .4byte 0x00000500
.L_pool_0602CD78:
    .4byte COMMANDS
.L_pool_0602CD7C:
    .4byte main_wait_slave
.L_pool_0602CD80:
    .4byte SH2_CCR
.L_pool_0602CD84:
    .4byte DAT_06064FFC + 0x20000000
