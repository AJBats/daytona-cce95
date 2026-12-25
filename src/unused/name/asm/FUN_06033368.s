/* FUN_06033368: CCE's 06033368-0603337F
 * Nothing in the program leads here. */
    .global FUN_06033368
FUN_06033368:
    mov.l .L_matrix_stack_master_06033378, r4
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    bt .L_06033374
    mov.l .L_matrix_stack_slave_0603337C, r4
.L_06033374:
    rts
    mov r4, r0
    .balign 4
.L_matrix_stack_master_06033378:
    .4byte matrix_stack_master
.L_matrix_stack_slave_0603337C:
    .4byte matrix_stack_slave
