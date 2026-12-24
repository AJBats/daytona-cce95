/* FUN_060078E8: CCE's 060078E8-060078FF
 * Nothing in the program leads here. */
    .global FUN_060078E8
FUN_060078E8:
    mov.l .L_pool_060079D4, r5
    mov.w .L_wpool_060079D2, r4
    mov.b @r5, r3
    extu.b r3, r3
    tst r4, r3
    bt .L_060078F8
    rts
    mov #-0x1, r0
.L_060078F8:
    mov.b r4, @r5
    mov #0x0, r0
    rts
    nop
