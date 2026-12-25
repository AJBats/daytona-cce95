/* matrix_reset: CCE's 06032E6C-06032E9F
 * Points r4 at this CPU's matrix stack (master 0605410C, slave 0605450C) and makes the first matrix
 * the identity. A matrix is 3 rows of 4 longs, 16.16, the position last in each row. */
    .global matrix_reset
matrix_reset:
    mov.l .L_matrix_stack_master_06032E98, r4
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    bt matrix_identity
    mov.l .L_matrix_stack_slave_06032E9C, r4
matrix_identity:
    mov #0x1, r1
    shll16 r1
    mov.l r1, @(0, r4)
    mov #0x0, r0
    mov.l r0, @(4, r4)
    mov.l r0, @(8, r4)
    mov.l r0, @(12, r4)
    mov.l r0, @(16, r4)
    mov.l r1, @(20, r4)
    mov.l r0, @(24, r4)
    mov.l r0, @(28, r4)
    mov.l r0, @(32, r4)
    mov.l r0, @(36, r4)
    mov.l r1, @(40, r4)
    rts
    mov.l r0, @(44, r4)
    .balign 4
.L_matrix_stack_master_06032E98:
    .4byte matrix_stack_master
.L_matrix_stack_slave_06032E9C:
    .4byte matrix_stack_slave
