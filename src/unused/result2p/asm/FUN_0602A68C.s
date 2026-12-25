/* FUN_0602A68C: CCE's 0602A68C-0602A6A3
 * Nothing in the program leads here. */
    .global FUN_0602A68C
FUN_0602A68C:
    mov.l .L_pool_0602A69C, r4
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    bt .L_0602A698
    mov.l .L_pool_0602A6A0, r4
.L_0602A698:
    rts
    mov r4, r0
    .balign 4
.L_pool_0602A69C:
    .4byte program_end + 0x98
.L_pool_0602A6A0:
    .4byte LIB_MATRICES
