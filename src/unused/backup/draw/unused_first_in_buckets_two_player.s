/* unused_first_in_buckets_two_player: CCE's 0602FCFC-0602FD31
 * first_in_buckets for the two views' buckets at once: r0 and r1. */
    .global unused_first_in_buckets_two_player
unused_first_in_buckets_two_player:
    mov r4, r6
    mov r5, r7
    add #-0x4, r4
.L_0602FD02:
    mov.w @(0, r4), r0
    tst r0, r0
    bf .L_0602FD14
    dt r5
    bf/s .L_0602FD02
    add #-0x8, r4
    mov.w .L_wpool_0602FD2E, r0
    bra .L_0602FD14
    nop
.L_0602FD14:
    mov.l r0, @-r15
.L_0602FD16:
    mov.w @(0, r6), r0
    tst r0, r0
    bf .L_0602FD28
    dt r7
    bf/s .L_0602FD16
    add #-0x8, r6
    mov.w .L_wpool_0602FD30, r0
    bra .L_0602FD28
    nop
.L_0602FD28:
    mov r0, r1
    rts
    mov.l @r15+, r0
.L_wpool_0602FD2E:
    .2byte 0x01AC
.L_wpool_0602FD30:
    .2byte 0x01CC
