/* FUN_0602A6A4: CCE's 0602A6A4-0602A6BB
 * Nothing in the program leads here. */
    .global FUN_0602A6A4
FUN_0602A6A4:
    mov.l .L_pool_0602A6B4, r4
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    bt .L_0602A6B0
    mov.l .L_pool_0602A6B8, r4
.L_0602A6B0:
    rts
    nop
    .balign 4
.L_pool_0602A6B4:
    .4byte program_end + 0x98
.L_pool_0602A6B8:
    .4byte LIB_MATRICES
