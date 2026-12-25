/* save_ghost: CCE's 06036832-0603685D
 * The same code as the name program's save_ghost.
 * Nothing in the program leads here. */
    .global save_ghost
save_ghost:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov #0x1, r14
    mov.l .L_pool_0603692C, r2
    mov.b @r2, r3
    extu.b r3, r3
    tst r14, r3
    bt .L_06036854
    bsr pack_ghost
    nop
    bsr write_ghost
    nop
    mov r0, r4
    tst r4, r4
    bf .L_06036856
    bra .L_06036856
    mov r14, r4
.L_06036854:
    mov r14, r4
.L_06036856:
    mov r4, r0
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
