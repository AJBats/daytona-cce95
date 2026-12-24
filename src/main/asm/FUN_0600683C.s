/* FUN_0600683C: CCE's 0600683C-06006851 */
    .global FUN_0600683C
FUN_0600683C:
    sts.l pr, @-r15
    bsr FUN_06006852
    nop
    mov.l .L_pool_06006958, r2
    mov.l .L_pool_0600695C, r3
    mov.w r2, @r3
    mov.l .L_pool_06006960, r1
    mov.l .L_pool_06006964, r0
    lds.l @r15+, pr
    rts
    mov.w r1, @r0
