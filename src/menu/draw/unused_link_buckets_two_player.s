/* unused_link_buckets_two_player: CCE's 0603A50C-0603A54F
 * Links the depth buckets' commands into two lists, one for each player's view: the buckets hold
 * the two views' in turn. */
    .global unused_link_buckets_two_player
unused_link_buckets_two_player:
    mov.l .L_pool_0603A54C, r8
.L_0603A50E:
    mov.w @(0, r4), r0
    tst r0, r0
    bt/s .L_0603A526
    mov r7, r1
    shll2 r1
    shll r1
    add r8, r1
    mov.w r0, @(2, r1)
    mov #0x0, r0
    mov.w r0, @(0, r4)
    mov.w @(2, r4), r0
    mov r0, r7
.L_0603A526:
    add #-0x4, r4
    mov.w @(0, r4), r0
    tst r0, r0
    bt/s .L_0603A540
    mov r6, r1
    shll2 r1
    shll r1
    add r8, r1
    mov.w r0, @(2, r1)
    mov #0x0, r0
    mov.w r0, @(0, r4)
    mov.w @(2, r4), r0
    mov r0, r6
.L_0603A540:
    dt r5
    bf/s .L_0603A50E
    add #-0x4, r4
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_pool_0603A54C:
    .4byte 0x0601B000
