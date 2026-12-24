/* unused_link_commands: CCE's 0603A598-0603A601
 * Ends the frame's VDP1 commands and links them into one list, farthest first, by the depth
 * buckets; the slave does half. In two-player, link_commands_two_player does it. */
    .global unused_link_commands
unused_link_commands:
    sts.l pr, @-r15
    mov.l .L_DAT_06057938_0603A628, r4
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
    mov.l .L_DAT_06057940_0603A634, r0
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
