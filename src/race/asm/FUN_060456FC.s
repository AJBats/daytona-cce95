/* FUN_060456FC: CCE's 060456FC-06045713 */
    .global FUN_060456FC
FUN_060456FC:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_pool_0604570C, r1
    bt .L_06045708
    mov.l .L_pool_06045710, r1
.L_06045708:
    rts
    mov.l r4, @r1
    .balign 4
.L_pool_0604570C:
    .4byte 0x060578A0
.L_pool_06045710:
    .4byte 0x06057CA0
