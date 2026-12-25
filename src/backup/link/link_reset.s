/* link_reset: CCE's 06034F60-06034F87
 * Clears the link's state before waiting. */
    .global link_reset
link_reset:
    mov.l r14, @-r15
    mov #0x0, r14
    mov.l .L_link_checks_on_060350F8, r3
    sts.l pr, @-r15
    mov.b r14, @r3
    mov.l .L_pool_060350FC, r2
    mov.l .L_pool_06035100, r1
    mov.b r14, @r2
    mov.b @r1, r0
    tst r0, r0
    bt .L_06034F7E
    bsr link_player
    nop
    mov.l .L_pool_06035104, r1
    mov.b r0, @r1
.L_06034F7E:
    mov.l .L_pool_06035108, r3
    mov.w r14, @r3
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
