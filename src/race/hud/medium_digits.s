/* medium_digits: CCE's 0602E596-0602E5A7
 * r0 = one of two color sets of medium digits. */
    .global medium_digits
medium_digits:
    extu.b r4, r4
    tst r4, r4
    bt .L_0602E5A2
    mov.l .L_pool_0602E5FC, r0
    rts
    nop
.L_0602E5A2:
    mov.l .L_pool_0602E600, r0
    rts
    nop
