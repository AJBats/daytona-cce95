/* unused_save_ghost: CCE's 06029AD6-06029B01
 * If bit 0 of 002FD72A is set: packs the ghost and writes it. Returns 1, or the number of what went
 * wrong. */
    .global unused_save_ghost
unused_save_ghost:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov #0x1, r14
    mov.l .L_pool_06029BD0, r2
    mov.b @r2, r3
    extu.b r3, r3
    tst r14, r3
    bt .L_06029AF8
    bsr pack_ghost
    nop
    bsr write_ghost
    nop
    mov r0, r4
    tst r4, r4
    bf .L_06029AFA
    bra .L_06029AFA
    mov r14, r4
.L_06029AF8:
    mov r14, r4
.L_06029AFA:
    mov r4, r0
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
