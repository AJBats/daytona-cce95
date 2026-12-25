/* unused_link_commands: CCE's 0602FB58-0602FC75
 * Ends the frame's VDP1 commands and links them into one list, farthest first, by the depth
 * buckets; the slave does half. In two-player, link_commands_two_player does it. */
    .global unused_link_commands
unused_link_commands:
    sts.l pr, @-r15
    mov.l .L_VDP1_LIST_ENDS_0602FBE8, r4
    mov.l @r4, r0
    mov.w .L_wpool_0602FBE0, r2
    mov.l @(4, r4), r1
    mov.w r2, @r1
    mov.l r0, @(4, r4)
    mov.l .L_pool_0602FBEC, r0
    jsr @r0
    nop
    mov.l .L_pool_0602FBF0, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_VDP1_IS_SPLIT_0602FBF4, r0
    mov.b @r0, r0
    tst r0, r0
    bf .L_0602FC14
    mov.w .L_wpool_0602FBE2, r8
    mov.l .L_pool_0602FBF8, r1
    mov.l r8, @(4, r1)
    mov.l .L_unused_link_buckets_slave_0602FBFC, r4
    mov.l .L_pool_0602FC00, r0
    jsr @r0
    nop
    mov.l .L_pool_0602FC04, r4
    mov.l .L_pool_0602FC08, r5
    bsr unused_first_in_buckets
    nop
    mov.l r0, @-r15
    mov.w .L_wpool_0602FBE4, r4
    mov.l .L_pool_0602FC04, r5
    mov.l .L_pool_0602FC08, r6
    bsr unused_link_buckets
    nop
    mov.l .L_pool_0602FC0C, r1
    shll2 r4
    shll r4
    add r4, r1
    mov.w .L_wpool_0602FBE6, r0
    mov.w r0, @(2, r1)
    mov.l .L_pool_0602FBEC, r0
    jsr @r0
    nop
    mov.l .L_pool_0602FBF0, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_pool_0602FBF8, r1
    mov.l @(4, r1), r4
    bsr unused_link_last_command
    mov.l @r15+, r5
    lds.l @r15+, pr
    rts
    nop
unused_link_buckets_slave:
    sts.l pr, @-r15
    mov.l .L_pool_0602FBF0, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_pool_0602FBF8, r1
    mov.l @(4, r1), r4
    mov.l .L_pool_0602FC10, r5
    mov.l .L_pool_0602FC08, r6
    bsr unused_link_buckets
    nop
    mov.l .L_pool_0602FBF8, r1
    mov.l r4, @(4, r1)
    lds.l @r15+, pr
    rts
    nop
.L_wpool_0602FBE0:
    .2byte 0x8000
.L_wpool_0602FBE2:
    .2byte 0x01A8
.L_wpool_0602FBE4:
    .2byte 0x01BC
.L_wpool_0602FBE6:
    .2byte 0x01AC
    .balign 4
.L_VDP1_LIST_ENDS_0602FBE8:
    .4byte VDP1_LIST_ENDS
.L_pool_0602FBEC:
    .4byte main_wait_slave
.L_pool_0602FBF0:
    .4byte SH2_CCR
.L_VDP1_IS_SPLIT_0602FBF4:
    .4byte VDP1_IS_SPLIT
.L_pool_0602FBF8:
    .4byte SLAVE_LIST_END_THROUGH
.L_unused_link_buckets_slave_0602FBFC:
    .4byte unused_link_buckets_slave
.L_pool_0602FC00:
    .4byte main_run_on_slave
.L_pool_0602FC04:
    .4byte THROUGH + BUCKETS + 0x27FC
.L_pool_0602FC08:
    .4byte 0x00000A00
.L_pool_0602FC0C:
    .4byte COMMANDS
.L_pool_0602FC10:
    .4byte THROUGH + BUCKETS_SECOND_VIEW + 0x27FC
.L_0602FC14:
    mov.w .L_wpool_0602FC96, r8
    mov.w .L_wpool_0602FC98, r9
    mov.l .L_pool_0602FCA4, r1
    mov.l r8, @(4, r1)
    mov.l r9, @(8, r1)
    mov.l .L_unused_link_commands_two_player_slave_0602FCA8, r4
    mov.l .L_pool_0602FCAC, r0
    jsr @r0
    nop
    mov.l .L_pool_0602FCB0, r4
    mov.l .L_pool_0602FCB4, r5
    bsr unused_first_in_buckets_two_player
    nop
    mov.l r1, @-r15
    mov.l r0, @-r15
    mov.l .L_pool_0602FCB0, r4
    mov.l .L_pool_0602FCB4, r5
    mov.w .L_wpool_0602FC9A, r6
    mov.w .L_wpool_0602FC9C, r7
    bsr unused_link_buckets_two_player
    nop
    mov.l .L_pool_0602FCB8, r1
    shll2 r6
    shll r6
    add r1, r6
    mov.w .L_wpool_0602FC9E, r0
    mov.w r0, @(2, r6)
    shll2 r7
    shll r7
    add r1, r7
    mov.w .L_wpool_0602FCA0, r0
    mov.w r0, @(2, r7)
    mov.l .L_pool_0602FCBC, r0
    jsr @r0
    nop
    mov.l .L_pool_0602FCC0, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_pool_0602FCA4, r1
    mov.l @(4, r1), r4
    bsr unused_link_last_command
    mov.l @r15+, r5
    mov.l .L_pool_0602FCA4, r1
    mov.l @(8, r1), r4
    bsr unused_link_last_command
    mov.l @r15+, r5
    lds.l @r15+, pr
    rts
    nop
