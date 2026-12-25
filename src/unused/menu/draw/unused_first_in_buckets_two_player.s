/* unused_first_in_buckets_two_player: CCE's 0603A73C-0603A771
 * first_in_buckets for the two views' buckets at once: r0 and r1. */
    .global unused_first_in_buckets_two_player
unused_first_in_buckets_two_player:
    mov r4, r6
    mov r5, r7
    add #-0x4, r4
.L_0603A742:
    mov.w @(0, r4), r0
    tst r0, r0
    bf .L_0603A754
    dt r5
    bf/s .L_0603A742
    add #-0x8, r4
    mov.w .L_wpool_0603A76E, r0
    bra .L_0603A754
    nop
.L_0603A754:
    mov.l r0, @-r15
.L_0603A756:
    mov.w @(0, r6), r0
    tst r0, r0
    bf .L_0603A768
    dt r7
    bf/s .L_0603A756
    add #-0x8, r6
    mov.w .L_wpool_0603A770, r0
    bra .L_0603A768
    nop
.L_0603A768:
    mov r0, r1
    rts
    mov.l @r15+, r0
.L_wpool_0603A76E:
    .2byte 0x01AC
.L_wpool_0603A770:
    .2byte 0x01CC
