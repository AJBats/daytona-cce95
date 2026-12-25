/* FUN_06038028: CCE's 06038028-0603803F
 * Nothing in the program leads here. */
    .global FUN_06038028
FUN_06038028:
    mov.l .L_matrix_stack_master_06038038, r4
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    bt .L_06038034
    mov.l .L_matrix_stack_slave_0603803C, r4
.L_06038034:
    rts
    nop
    .balign 4
.L_matrix_stack_master_06038038:
    .4byte matrix_stack_master
.L_matrix_stack_slave_0603803C:
    .4byte matrix_stack_slave
