/* link_close: CCE's 06029F80-06029FB7
 * Stops the link and turns the reset button back on. */
    .global link_close
link_close:
    sts.l pr, @-r15
    mov.l .L_pool_0602A024, r3
    jsr @r3
    nop
    mov.l .L_pool_0602A010, r2
    mov #0x1, r4
    mov.l .L_pool_0602A014, r3
    mov #0x0, r6
    mov.l .L_pool_0602A018, r5
    mov.b r6, @r2
    mov.b r4, @r3
.L_06029F96:
    mov.b @r5, r3
    extu.b r3, r3
    and r4, r3
    cmp/eq r4, r3
    bt .L_06029F96
    mov.b r4, @r5
    mov #0x19, r3
    mov.l .L_pool_0602A01C, r2
    mov.b r3, @r2
.L_06029FA8:
    mov.b @r5, r0
    extu.b r0, r0
    tst r4, r0
    bf .L_06029FA8
    mov.l .L_pool_06029FF0, r3
    lds.l @r15+, pr
    rts
    mov.w r6, @r3
