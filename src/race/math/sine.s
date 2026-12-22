/* sine: CCE's 06047D20-06047D33
 * r0 = sin(r4), 16.16; r4 = an angle, 65536 to the turn. */
    .global sine
sine:
    mov.l .L_pool_06047DB0, r0
    add #0x8, r4
    and r0, r4
    mov.l .L_pool_06047DB4, r0
    shlr2 r4
    add r4, r0
    mov.w @r0+, r0
    rts
    shll2 r0
    nop
