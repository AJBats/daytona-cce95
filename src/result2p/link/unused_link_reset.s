/* unused_link_reset: CCE's 06029E48-06029E6F
 * Clears the link's state before waiting. */
    .global unused_link_reset
unused_link_reset:
    mov.l r14, @-r15
    mov #0x0, r14
    mov.l .L_pool_06029FE0, r3
    sts.l pr, @-r15
    mov.b r14, @r3
    mov.l .L_pool_06029FE4, r2
    mov.l .L_pool_06029FE8, r1
    mov.b r14, @r2
    mov.b @r1, r0
    tst r0, r0
    bt .L_06029E66
    bsr unused_link_player
    nop
    mov.l .L_pool_06029FEC, r1
    mov.b r0, @r1
.L_06029E66:
    mov.l .L_pool_06029FF0, r3
    mov.w r14, @r3
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
