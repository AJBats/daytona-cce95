/* link_close: CCE's 0603746C-060374A3
 * Stops the link and turns the reset button back on. */
    .global link_close
link_close:
    sts.l pr, @-r15
    mov.l .L_pool_06037510, r3
    jsr @r3
    nop
    mov.l .L_pool_060374FC, r2
    mov #0x1, r4
    mov.l .L_pool_06037500, r3
    mov #0x0, r6
    mov.l .L_pool_06037504, r5
    mov.b r6, @r2
    mov.b r4, @r3
.L_06037482:
    mov.b @r5, r3
    extu.b r3, r3
    and r4, r3
    cmp/eq r4, r3
    bt .L_06037482
    mov.b r4, @r5
    mov #0x19, r3
    mov.l .L_pool_06037508, r2
    mov.b r3, @r2
.L_06037494:
    mov.b @r5, r0
    extu.b r0, r0
    tst r4, r0
    bf .L_06037494
    mov.l .L_pool_060374DC, r3
    lds.l @r15+, pr
    rts
    mov.w r6, @r3
