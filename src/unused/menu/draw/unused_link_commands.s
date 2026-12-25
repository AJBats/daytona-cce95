/* unused_link_commands: CCE's 0603A598-0603A6B5
 * Ends the frame's VDP1 commands and links them into one list, farthest first, by the depth
 * buckets; the slave does half. In two-player, link_commands_two_player does it. */
    .global unused_link_commands
unused_link_commands:
    sts.l pr, @-r15
    mov.l .L_VDP1_LIST_ENDS_0603A628, r4
    mov.l @r4, r0
    mov.w .L_wpool_0603A620, r2
    mov.l @(4, r4), r1
    mov.w r2, @r1
    mov.l r0, @(4, r4)
    mov.l .L_pool_0603A62C, r0
    jsr @r0
    nop
    mov.l .L_pool_0603A630, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_VDP1_IS_SPLIT_0603A634, r0
    mov.b @r0, r0
    tst r0, r0
    bf .L_0603A654
    mov.w .L_wpool_0603A622, r8
    mov.l .L_pool_0603A638, r1
    mov.l r8, @(4, r1)
    mov.l .L_unused_link_buckets_slave_0603A63C, r4
    mov.l .L_pool_0603A640, r0
    jsr @r0
    nop
    mov.l .L_pool_0603A644, r4
    mov.l .L_pool_0603A648, r5
    bsr unused_first_in_buckets
    nop
    mov.l r0, @-r15
    mov.w .L_wpool_0603A624, r4
    mov.l .L_pool_0603A644, r5
    mov.l .L_pool_0603A648, r6
    bsr unused_link_buckets
    nop
    mov.l .L_pool_0603A64C, r1
    shll2 r4
    shll r4
    add r4, r1
    mov.w .L_wpool_0603A626, r0
    mov.w r0, @(2, r1)
    mov.l .L_pool_0603A62C, r0
    jsr @r0
    nop
    mov.l .L_pool_0603A630, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_pool_0603A638, r1
    mov.l @(4, r1), r4
    bsr unused_link_last_command
    mov.l @r15+, r5
    lds.l @r15+, pr
    rts
    nop
    /* The slave CPU's half of the depth buckets. */
    .global unused_link_buckets_slave
unused_link_buckets_slave:
    sts.l pr, @-r15
    mov.l .L_pool_0603A630, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_pool_0603A638, r1
    mov.l @(4, r1), r4
    mov.l .L_pool_0603A650, r5
    mov.l .L_pool_0603A648, r6
    bsr unused_link_buckets
    nop
    mov.l .L_pool_0603A638, r1
    mov.l r4, @(4, r1)
    lds.l @r15+, pr
    rts
    nop
.L_wpool_0603A620:
    .2byte 0x8000
.L_wpool_0603A622:
    .2byte 0x01A8
.L_wpool_0603A624:
    .2byte 0x01BC
.L_wpool_0603A626:
    .2byte 0x01AC
    .balign 4
.L_VDP1_LIST_ENDS_0603A628:
    .4byte VDP1_LIST_ENDS
.L_pool_0603A62C:
    .4byte main_wait_slave
.L_pool_0603A630:
    .4byte SH2_CCR
.L_VDP1_IS_SPLIT_0603A634:
    .4byte VDP1_IS_SPLIT
.L_pool_0603A638:
    .4byte SLAVE_LIST_END_THROUGH
.L_unused_link_buckets_slave_0603A63C:
    .4byte unused_link_buckets_slave
.L_pool_0603A640:
    .4byte main_run_on_slave
.L_pool_0603A644:
    .4byte THROUGH + BUCKETS + 0x27FC
.L_pool_0603A648:
    .4byte 0x00000A00
.L_pool_0603A64C:
    .4byte COMMANDS
.L_pool_0603A650:
    .4byte THROUGH + BUCKETS_SECOND_VIEW + 0x27FC
.L_0603A654:
    mov.w .L_wpool_0603A6D6, r8
    mov.w .L_wpool_0603A6D8, r9
    mov.l .L_pool_0603A6E4, r1
    mov.l r8, @(4, r1)
    mov.l r9, @(8, r1)
    mov.l .L_unused_link_commands_two_player_slave_0603A6E8, r4
    mov.l .L_pool_0603A6EC, r0
    jsr @r0
    nop
    mov.l .L_pool_0603A6F0, r4
    mov.l .L_pool_0603A6F4, r5
    bsr unused_first_in_buckets_two_player
    nop
    mov.l r1, @-r15
    mov.l r0, @-r15
    mov.l .L_pool_0603A6F0, r4
    mov.l .L_pool_0603A6F4, r5
    mov.w .L_wpool_0603A6DA, r6
    mov.w .L_wpool_0603A6DC, r7
    bsr unused_link_buckets_two_player
    nop
    mov.l .L_pool_0603A6F8, r1
    shll2 r6
    shll r6
    add r1, r6
    mov.w .L_wpool_0603A6DE, r0
    mov.w r0, @(2, r6)
    shll2 r7
    shll r7
    add r1, r7
    mov.w .L_wpool_0603A6E0, r0
    mov.w r0, @(2, r7)
    mov.l .L_pool_0603A6FC, r0
    jsr @r0
    nop
    mov.l .L_pool_0603A700, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_pool_0603A6E4, r1
    mov.l @(4, r1), r4
    bsr unused_link_last_command
    mov.l @r15+, r5
    mov.l .L_pool_0603A6E4, r1
    mov.l @(8, r1), r4
    bsr unused_link_last_command
    mov.l @r15+, r5
    lds.l @r15+, pr
    rts
    nop
