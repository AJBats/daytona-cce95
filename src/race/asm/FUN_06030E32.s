/* FUN_06030E32: CCE's 06030E32-06030E43 */
    .global FUN_06030E32
FUN_06030E32:
    sts.l pr, @-r15
    mov.l .L_pool_06030EB4, r3
    mov.l .L_pool_06030EC0, r2
    jsr @r2
    mov.w r4, @r3
    mov.l .L_pool_06030EC4, r4
    mov.l .L_pool_06030E98, r3
    jmp @r3
    lds.l @r15+, pr
