/* FUN_060078D6: CCE's 060078D6-060078E7 */
    .global FUN_060078D6
FUN_060078D6:
    mov.l .L_pool_060079D4, r5
    mov.w .L_wpool_060079D2, r4
    mov.b @r5, r3
    extu.b r3, r3
    tst r4, r3
    bf .L_060078E4
    mov.b r4, @r5
.L_060078E4:
    rts
    nop
