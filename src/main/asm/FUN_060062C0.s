/* FUN_060062C0: CCE's 060062C0-060062CB */
    .global FUN_060062C0
FUN_060062C0:
    mov.l .L_pool_060062E8, r4
    mov.l .L_pool_060062EC, r3
    mov.w @r4, r2
    or r3, r2
    rts
    mov.w r2, @r4
