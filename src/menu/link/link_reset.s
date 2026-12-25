/* link_reset: CCE's 06037334-0603735B
 * Clears the link's state before waiting. */
    .global link_reset
link_reset:
    mov.l r14, @-r15
    mov #0x0, r14
    mov.l .L_link_checks_on_060374CC, r3
    sts.l pr, @-r15
    mov.b r14, @r3
    mov.l .L_pool_060374D0, r2
    mov.l .L_pool_060374D4, r1
    mov.b r14, @r2
    mov.b @r1, r0
    tst r0, r0
    bt .L_06037352
    bsr link_player
    nop
    mov.l .L_pool_060374D8, r1
    mov.b r0, @r1
.L_06037352:
    mov.l .L_pool_060374DC, r3
    mov.w r14, @r3
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
