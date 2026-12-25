/* FUN_06038000: CCE's 06038000-0603800F
 * Nothing in the program leads here. */
    .global FUN_06038000
FUN_06038000:
    mov.l .L_pool_0603800C, r0
    or r4, r0
    mov.l r4, @r0
    mov.l r4, @(16, r0)
    rts
    mov.l r4, @(32, r0)
    .balign 4
.L_pool_0603800C:
    .4byte 0x40000000
