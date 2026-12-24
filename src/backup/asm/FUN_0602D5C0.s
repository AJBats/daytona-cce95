/* FUN_0602D5C0: CCE's 0602D5C0-0602D5CF
 * Nothing in the program leads here. */
    .global FUN_0602D5C0
FUN_0602D5C0:
    mov.l .L_pool_0602D5CC, r0
    or r4, r0
    mov.l r4, @r0
    mov.l r4, @(16, r0)
    rts
    mov.l r4, @(32, r0)
    .balign 4
.L_pool_0602D5CC:
    .4byte 0x40000000
