/* FUN_0600F6AE: CCE's 0600F6AE-0600F6CD */
    .global FUN_0600F6AE
FUN_0600F6AE:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0600F834, r4
    bsr FUN_0600F6A6
    nop
.L_0600F6B8:
    bsr FUN_0600F504
    nop
    cmp/eq #0x1, r0
    bt/s .L_0600F6B8
    mov r0, r14
    bsr FUN_0600F6A6
    mov #0x0, r4
    mov r14, r0
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
