/* unused_link_close: CCE's 06035098-060350CF
 * Stops the link and turns the reset button back on. */
    .global unused_link_close
unused_link_close:
    sts.l pr, @-r15
    mov.l .L_pool_0603513C, r3
    jsr @r3
    nop
    mov.l .L_pool_06035128, r2
    mov #0x1, r4
    mov.l .L_pool_0603512C, r3
    mov #0x0, r6
    mov.l .L_pool_06035130, r5
    mov.b r6, @r2
    mov.b r4, @r3
.L_060350AE:
    mov.b @r5, r3
    extu.b r3, r3
    and r4, r3
    cmp/eq r4, r3
    bt .L_060350AE
    mov.b r4, @r5
    mov #0x19, r3
    mov.l .L_pool_06035134, r2
    mov.b r3, @r2
.L_060350C0:
    mov.b @r5, r0
    extu.b r0, r0
    tst r4, r0
    bf .L_060350C0
    mov.l .L_pool_06035108, r3
    lds.l @r15+, pr
    rts
    mov.w r6, @r3
