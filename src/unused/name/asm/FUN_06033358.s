/* FUN_06033358: CCE's 06033358-06033367
 * Nothing in the program leads here. */
    .global FUN_06033358
FUN_06033358:
    mov.l .L_pool_06033364, r0
    or r4, r0
    mov.l r4, @r0
    mov.l r4, @(16, r0)
    rts
    mov.l r4, @(32, r0)
    .balign 4
.L_pool_06033364:
    .4byte 0x40000000
