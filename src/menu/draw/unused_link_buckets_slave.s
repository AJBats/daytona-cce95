/* unused_link_buckets_slave: CCE's 0603A602-0603A6B5
 * The slave CPU's half of the depth buckets. */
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
.L_DAT_06057938_0603A628:
    .4byte DAT_06057938
.L_pool_0603A62C:
    .4byte 0x0600751C
.L_pool_0603A630:
    .4byte 0xFFFFFE92
.L_DAT_06057940_0603A634:
    .4byte DAT_06057940
.L_pool_0603A638:
    .4byte 0x26003F00
.L_unused_link_buckets_slave_0603A63C:
    .4byte unused_link_buckets_slave
.L_pool_0603A640:
    .4byte 0x06007500
.L_pool_0603A644:
    .4byte 0x260627FC
.L_pool_0603A648:
    .4byte 0x00000A00
.L_pool_0603A64C:
    .4byte 0x0601B000
.L_pool_0603A650:
    .4byte 0x26064FFC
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
