/* FUN_0602A67C: CCE's 0602A67C-0602A68B
 * Nothing in the program leads here. */
    .global FUN_0602A67C
FUN_0602A67C:
    mov.l .L_pool_0602A688, r0
    or r4, r0
    mov.l r4, @r0
    mov.l r4, @(16, r0)
    rts
    mov.l r4, @(32, r0)
    .balign 4
.L_pool_0602A688:
    .4byte 0x40000000
