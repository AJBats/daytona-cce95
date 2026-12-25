/* unused_first_in_buckets_two_player: CCE's 0602CDBC-0602CDF1
 * first_in_buckets for the two views' buckets at once: r0 and r1. */
    .global unused_first_in_buckets_two_player
unused_first_in_buckets_two_player:
    mov r4, r6
    mov r5, r7
    add #-0x4, r4
.L_0602CDC2:
    mov.w @(0, r4), r0
    tst r0, r0
    bf .L_0602CDD4
    dt r5
    bf/s .L_0602CDC2
    add #-0x8, r4
    mov.w .L_wpool_0602CDEE, r0
    bra .L_0602CDD4
    nop
.L_0602CDD4:
    mov.l r0, @-r15
.L_0602CDD6:
    mov.w @(0, r6), r0
    tst r0, r0
    bf .L_0602CDE8
    dt r7
    bf/s .L_0602CDD6
    add #-0x8, r6
    mov.w .L_wpool_0602CDF0, r0
    bra .L_0602CDE8
    nop
.L_0602CDE8:
    mov r0, r1
    rts
    mov.l @r15+, r0
.L_wpool_0602CDEE:
    .2byte 0x01AC
.L_wpool_0602CDF0:
    .2byte 0x01CC
