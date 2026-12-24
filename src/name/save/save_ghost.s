/* save_ghost: CCE's 0602B2C2-0602B2ED
 * If bit 0 of 002FD72A is set: packs the ghost and writes it. Returns 1, or the number of what went
 * wrong. */
    .global save_ghost
save_ghost:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov #0x1, r14
    mov.l .L_pool_0602B3BC, r2
    mov.b @r2, r3
    extu.b r3, r3
    tst r14, r3
    bt .L_0602B2E4
    bsr pack_ghost
    nop
    bsr write_ghost
    nop
    mov r0, r4
    tst r4, r4
    bf .L_0602B2E6
    bra .L_0602B2E6
    mov r14, r4
.L_0602B2E4:
    mov r14, r4
.L_0602B2E6:
    mov r4, r0
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
