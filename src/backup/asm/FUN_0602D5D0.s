/* FUN_0602D5D0: CCE's 0602D5D0-0602D5E7
 * Nothing in the program leads here. */
    .global FUN_0602D5D0
FUN_0602D5D0:
    mov.l .L_matrix_stack_master_0602D5E0, r4
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    bt .L_0602D5DC
    mov.l .L_matrix_stack_slave_0602D5E4, r4
.L_0602D5DC:
    rts
    mov r4, r0
    .balign 4
.L_matrix_stack_master_0602D5E0:
    .4byte matrix_stack_master
.L_matrix_stack_slave_0602D5E4:
    .4byte matrix_stack_slave
