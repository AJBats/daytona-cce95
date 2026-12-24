/* first_in_buckets_two_player: CCE's 06035A94-06035AC9
 * first_in_buckets for the two views' buckets at once: r0 and r1. */
    .global first_in_buckets_two_player
first_in_buckets_two_player:
    mov r4, r6
    mov r5, r7
    add #-0x4, r4
.L_06035A9A:
    mov.w @(0, r4), r0
    tst r0, r0
    bf .L_06035AAC
    dt r5
    bf/s .L_06035A9A
    add #-0x8, r4
    mov.w .L_wpool_06035AC6, r0
    bra .L_06035AAC
    nop
.L_06035AAC:
    mov.l r0, @-r15
.L_06035AAE:
    mov.w @(0, r6), r0
    tst r0, r0
    bf .L_06035AC0
    dt r7
    bf/s .L_06035AAE
    add #-0x8, r6
    mov.w .L_wpool_06035AC8, r0
    bra .L_06035AC0
    nop
.L_06035AC0:
    mov r0, r1
    rts
    mov.l @r15+, r0
.L_wpool_06035AC6:
    .2byte 0x01AC
.L_wpool_06035AC8:
    .2byte 0x01CC
