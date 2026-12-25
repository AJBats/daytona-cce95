/* sine_cosine_store: CCE's 06047D68-06047D83
 * The sine and cosine of r4, 65536 to the turn, to r5 and r6. */
    .global sine_cosine_store
sine_cosine_store:
    mov.l .L_pool_06047DB0, r0
    add #0x8, r4
    and r0, r4
    mov.l .L_pool_06047DB4, r0
    shlr2 r4
    add r4, r0
    mov.w @r0+, r1
    mov.w @r0+, r2
    shll2 r1
    shll2 r2
    mov.l r1, @r5
    rts
    mov.l r2, @r6
    nop
    .balign 4
.L_pool_06047DAC:
    .4byte 0x28BE60DC
.L_pool_06047DB0:
    .4byte 0x0000FFF0
.L_pool_06047DB4:
    .4byte sine_table
.L_pool_06047DB8:
    .4byte DAT_0604833E
