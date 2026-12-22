/* FUN_0602D046: CCE's 0602D046-0602D051 */
    .global FUN_0602D046
FUN_0602D046:
    mov.l .L_pool_0602D0C8, r4
    mov.w .L_wpool_0602D0A6, r3
    mov.w @r4, r2
    and r3, r2
    rts
    mov.w r2, @r4
