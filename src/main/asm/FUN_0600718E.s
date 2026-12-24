/* FUN_0600718E: CCE's 0600718E-060071AD */
    .global FUN_0600718E
FUN_0600718E:
    extu.b r4, r4
    mov.l .L_DAT_06013358_06007234, r5
    tst r4, r4
    bt .L_0600719E
    mov.w @r5, r0
    or #0x8, r0
    bra .L_060071A6
    mov.w r0, @r5
.L_0600719E:
    mov.l .L_pool_06007258, r3
    mov.w @r5, r2
    and r3, r2
    mov.w r2, @r5
.L_060071A6:
    mov.w @r5, r1
    mov.l .L_pool_06007238, r0
    rts
    mov.w r1, @r0
