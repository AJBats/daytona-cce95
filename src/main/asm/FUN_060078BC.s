/* FUN_060078BC: CCE's 060078BC-060078D5 */
    .global FUN_060078BC
FUN_060078BC:
    mov.l .L_pool_060079D4, r5
    mov.w .L_wpool_060079D2, r4
.L_060078C0:
    mov.b @r5, r2
    extu.b r2, r2
    tst r4, r2
    bf .L_060078C0
    mov.b r4, @r5
.L_060078CA:
    mov.b @r5, r2
    extu.b r2, r2
    tst r4, r2
    bf .L_060078CA
    rts
    nop
