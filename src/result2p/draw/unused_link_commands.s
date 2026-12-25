/* unused_link_commands: CCE's 0602CC18-0602CD35
 * Ends the frame's VDP1 commands and links them into one list, farthest first, by the depth
 * buckets; the slave does half. In two-player, link_commands_two_player does it. */
    .global unused_link_commands
unused_link_commands:
    sts.l pr, @-r15
    mov.l .L_pool_0602CCA8, r4
    mov.l @r4, r0
    mov.w .L_wpool_0602CCA0, r2
    mov.l @(4, r4), r1
    mov.w r2, @r1
    mov.l r0, @(4, r4)
    mov.l .L_pool_0602CCAC, r0
    jsr @r0
    nop
    mov.l .L_pool_0602CCB0, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_pool_0602CCB4, r0
    mov.b @r0, r0
    tst r0, r0
    bf .L_0602CCD4
    mov.w .L_wpool_0602CCA2, r8
    mov.l .L_pool_0602CCB8, r1
    mov.l r8, @(4, r1)
    mov.l .L_FUN_0602CC82_0602CCBC, r4
    mov.l .L_pool_0602CCC0, r0
    jsr @r0
    nop
    mov.l .L_pool_0602CCC4, r4
    mov.l .L_pool_0602CCC8, r5
    bsr unused_first_in_buckets
    nop
    mov.l r0, @-r15
    mov.w .L_wpool_0602CCA4, r4
    mov.l .L_pool_0602CCC4, r5
    mov.l .L_pool_0602CCC8, r6
    bsr unused_link_buckets
    nop
    mov.l .L_pool_0602CCCC, r1
    shll2 r4
    shll r4
    add r4, r1
    mov.w .L_wpool_0602CCA6, r0
    mov.w r0, @(2, r1)
    mov.l .L_pool_0602CCAC, r0
    jsr @r0
    nop
    mov.l .L_pool_0602CCB0, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_pool_0602CCB8, r1
    mov.l @(4, r1), r4
    bsr unused_link_last_command
    mov.l @r15+, r5
    lds.l @r15+, pr
    rts
    nop
FUN_0602CC82:
    sts.l pr, @-r15
    mov.l .L_pool_0602CCB0, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_pool_0602CCB8, r1
    mov.l @(4, r1), r4
    mov.l .L_pool_0602CCD0, r5
    mov.l .L_pool_0602CCC8, r6
    bsr unused_link_buckets
    nop
    mov.l .L_pool_0602CCB8, r1
    mov.l r4, @(4, r1)
    lds.l @r15+, pr
    rts
    nop
.L_wpool_0602CCA0:
    .2byte 0x8000
.L_wpool_0602CCA2:
    .2byte 0x01A8
.L_wpool_0602CCA4:
    .2byte 0x01BC
.L_wpool_0602CCA6:
    .2byte 0x01AC
    .balign 4
.L_pool_0602CCA8:
    .4byte LIB_COMMAND_LAST
.L_pool_0602CCAC:
    .4byte main_wait_slave
.L_pool_0602CCB0:
    .4byte SH2_CCR
.L_pool_0602CCB4:
    .4byte LIB_TWO_VIEWS
.L_pool_0602CCB8:
    .4byte SLAVE_LIST_END_THROUGH
.L_FUN_0602CC82_0602CCBC:
    .4byte FUN_0602CC82
.L_pool_0602CCC0:
    .4byte main_run_on_slave
.L_pool_0602CCC4:
    .4byte DAT_060627FC + 0x20000000
.L_pool_0602CCC8:
    .4byte 0x00000A00
.L_pool_0602CCCC:
    .4byte COMMANDS
.L_pool_0602CCD0:
    .4byte DAT_06064FFC + 0x20000000
.L_0602CCD4:
    mov.w .L_wpool_0602CD56, r8
    mov.w .L_wpool_0602CD58, r9
    mov.l .L_pool_0602CD64, r1
    mov.l r8, @(4, r1)
    mov.l r9, @(8, r1)
    mov.l .L_unused_link_commands_two_player_slave_0602CD68, r4
    mov.l .L_pool_0602CD6C, r0
    jsr @r0
    nop
    mov.l .L_pool_0602CD70, r4
    mov.l .L_pool_0602CD74, r5
    bsr unused_first_in_buckets_two_player
    nop
    mov.l r1, @-r15
    mov.l r0, @-r15
    mov.l .L_pool_0602CD70, r4
    mov.l .L_pool_0602CD74, r5
    mov.w .L_wpool_0602CD5A, r6
    mov.w .L_wpool_0602CD5C, r7
    bsr unused_link_buckets_two_player
    nop
    mov.l .L_pool_0602CD78, r1
    shll2 r6
    shll r6
    add r1, r6
    mov.w .L_wpool_0602CD5E, r0
    mov.w r0, @(2, r6)
    shll2 r7
    shll r7
    add r1, r7
    mov.w .L_wpool_0602CD60, r0
    mov.w r0, @(2, r7)
    mov.l .L_pool_0602CD7C, r0
    jsr @r0
    nop
    mov.l .L_pool_0602CD80, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_pool_0602CD64, r1
    mov.l @(4, r1), r4
    bsr unused_link_last_command
    mov.l @r15+, r5
    mov.l .L_pool_0602CD64, r1
    mov.l @(8, r1), r4
    bsr unused_link_last_command
    mov.l @r15+, r5
    lds.l @r15+, pr
    rts
    nop
