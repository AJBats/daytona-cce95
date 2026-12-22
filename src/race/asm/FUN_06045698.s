/* FUN_06045698: CCE's 06045698-060456A7 */
    .global FUN_06045698
FUN_06045698:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_pool_060456E4, r14
    bt .L_060456A4
    mov.l .L_pool_060456E8, r14
.L_060456A4:
    rts
    ldc r14, gbr
