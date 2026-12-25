/* FUN_06038010: CCE's 06038010-06038027
 * Nothing in the program leads here. */
    .global FUN_06038010
FUN_06038010:
    mov.l .L_matrix_stack_master_06038020, r4
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    bt .L_0603801C
    mov.l .L_matrix_stack_slave_06038024, r4
.L_0603801C:
    rts
    mov r4, r0
    .balign 4
.L_matrix_stack_master_06038020:
    .4byte matrix_stack_master
.L_matrix_stack_slave_06038024:
    .4byte matrix_stack_slave
