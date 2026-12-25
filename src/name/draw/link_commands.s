/* link_commands: CCE's 060358F0-06035A0D
 * Ends the frame's VDP1 commands and links them into one list, farthest first, by the depth
 * buckets; the slave does half. In two-player, link_commands_two_player does it. */
    .global link_commands
link_commands:
    sts.l pr, @-r15
    mov.l .L_VDP1_LIST_ENDS_06035980, r4
    mov.l @r4, r0
    mov.w .L_wpool_06035978, r2
    mov.l @(4, r4), r1
    mov.w r2, @r1
    mov.l r0, @(4, r4)
    mov.l .L_pool_06035984, r0
    jsr @r0
    nop
    mov.l .L_pool_06035988, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_VDP1_IS_SPLIT_0603598C, r0
    mov.b @r0, r0
    tst r0, r0
    bf .L_060359AC
    mov.w .L_wpool_0603597A, r8
    mov.l .L_pool_06035990, r1
    mov.l r8, @(4, r1)
    mov.l .L_unused_link_buckets_slave_06035994, r4
    mov.l .L_pool_06035998, r0
    jsr @r0
    nop
    mov.l .L_pool_0603599C, r4
    mov.l .L_pool_060359A0, r5
    bsr first_in_buckets
    nop
    mov.l r0, @-r15
    mov.w .L_wpool_0603597C, r4
    mov.l .L_pool_0603599C, r5
    mov.l .L_pool_060359A0, r6
    bsr link_buckets
    nop
    mov.l .L_pool_060359A4, r1
    shll2 r4
    shll r4
    add r4, r1
    mov.w .L_wpool_0603597E, r0
    mov.w r0, @(2, r1)
    mov.l .L_pool_06035984, r0
    jsr @r0
    nop
    mov.l .L_pool_06035988, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_pool_06035990, r1
    mov.l @(4, r1), r4
    bsr link_last_command
    mov.l @r15+, r5
    lds.l @r15+, pr
    rts
    nop
unused_link_buckets_slave:
    sts.l pr, @-r15
    mov.l .L_pool_06035988, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_pool_06035990, r1
    mov.l @(4, r1), r4
    mov.l .L_pool_060359A8, r5
    mov.l .L_pool_060359A0, r6
    bsr link_buckets
    nop
    mov.l .L_pool_06035990, r1
    mov.l r4, @(4, r1)
    lds.l @r15+, pr
    rts
    nop
.L_wpool_06035978:
    .2byte 0x8000
.L_wpool_0603597A:
    .2byte 0x01A8
.L_wpool_0603597C:
    .2byte 0x01BC
.L_wpool_0603597E:
    .2byte 0x01AC
    .balign 4
.L_VDP1_LIST_ENDS_06035980:
    .4byte VDP1_LIST_ENDS
.L_pool_06035984:
    .4byte main_wait_slave
.L_pool_06035988:
    .4byte SH2_CCR
.L_VDP1_IS_SPLIT_0603598C:
    .4byte VDP1_IS_SPLIT
.L_pool_06035990:
    .4byte SLAVE_LIST_END_THROUGH
.L_unused_link_buckets_slave_06035994:
    .4byte unused_link_buckets_slave
.L_pool_06035998:
    .4byte main_run_on_slave
.L_pool_0603599C:
    .4byte THROUGH + BUCKETS + 0x27FC
.L_pool_060359A0:
    .4byte 0x00000A00
.L_pool_060359A4:
    .4byte COMMANDS
.L_pool_060359A8:
    .4byte THROUGH + BUCKETS_SECOND_VIEW + 0x27FC
.L_060359AC:
    mov.w .L_wpool_06035A2E, r8
    mov.w .L_wpool_06035A30, r9
    mov.l .L_pool_06035A3C, r1
    mov.l r8, @(4, r1)
    mov.l r9, @(8, r1)
    mov.l .L_link_commands_two_player_slave_06035A40, r4
    mov.l .L_pool_06035A44, r0
    jsr @r0
    nop
    mov.l .L_pool_06035A48, r4
    mov.l .L_pool_06035A4C, r5
    bsr first_in_buckets_two_player
    nop
    mov.l r1, @-r15
    mov.l r0, @-r15
    mov.l .L_pool_06035A48, r4
    mov.l .L_pool_06035A4C, r5
    mov.w .L_wpool_06035A32, r6
    mov.w .L_wpool_06035A34, r7
    bsr link_buckets_two_player
    nop
    mov.l .L_pool_06035A50, r1
    shll2 r6
    shll r6
    add r1, r6
    mov.w .L_wpool_06035A36, r0
    mov.w r0, @(2, r6)
    shll2 r7
    shll r7
    add r1, r7
    mov.w .L_wpool_06035A38, r0
    mov.w r0, @(2, r7)
    mov.l .L_pool_06035A54, r0
    jsr @r0
    nop
    mov.l .L_pool_06035A58, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_pool_06035A3C, r1
    mov.l @(4, r1), r4
    bsr link_last_command
    mov.l @r15+, r5
    mov.l .L_pool_06035A3C, r1
    mov.l @(8, r1), r4
    bsr link_last_command
    mov.l @r15+, r5
    lds.l @r15+, pr
    rts
    nop
