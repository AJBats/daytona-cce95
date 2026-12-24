/* FUN_0602B7A2: CCE's 0602B7A2-0602B7B9
 * Nothing in the program leads here. */
    .global FUN_0602B7A2
FUN_0602B7A2:
    mov.l .L_pool_0602B870, r2
    mov.l .L_pool_0602B874, r3
    mov.w r4, @r2
    mov.w r5, @r3
    add #0x6, r2
    mov.l .L_pool_0602B880, r0
    mov.l .L_pool_0602B878, r1
    mov.w .L_wpool_0602B868, r3
    mov.w r6, @r1
    mov.w r7, @r2
    rts
    mov.w r3, @r0
