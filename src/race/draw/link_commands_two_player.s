/* link_commands_two_player: CCE's 060478B8-06047919
 * link_commands for two views. */
    .global link_commands_two_player
link_commands_two_player:
    mov.w .L_wpool_0604793A, r8
    mov.w .L_wpool_0604793C, r9
    mov.l .L_pool_06047948, r1
    mov.l r8, @(4, r1)
    mov.l r9, @(8, r1)
    mov.l .L_link_commands_two_player_slave_0604794C, r4
    mov.l .L_pool_06047950, r0
    jsr @r0
    nop
    mov.w .L_wpool_0604793E, r6
    mov.w .L_wpool_06047940, r7
    mov.l .L_pool_notes_split_two_player, r8
    mov.l .L_pool_notes_two_player, r10
    bsr link_buckets_two_player
    nop
    mov.l .L_pool_0604795C, r1
    shll2 r6
    shll r6
    add r1, r6
    mov.w .L_wpool_06047942, r0
    mov.w r0, @(2, r6)
    shll2 r7
    shll r7
    add r1, r7
    mov.w .L_wpool_06047944, r0
    mov.w r0, @(2, r7)
    mov.l .L_pool_06047960, r0
    jsr @r0
    nop
    mov.l .L_pool_06047964, r1
    mov #0x11, r0
    mov.b r0, @r1
    mov.l .L_pool_06047948, r1
    mov.l @(4, r1), r4
    mov.l .L_pool_first_view_master, r5  /* each view's far part links on to the first of its near part */
    bsr link_last_command
    mov.w @r5, r5
    mov.l .L_pool_06047948, r1
    mov.l @(8, r1), r4
    mov.l .L_pool_second_view_master, r5
    bsr link_last_command
    mov.w @r5, r5
    lds.l @r15+, pr
    rts
    nop
