/* unused_matrix_rotate_y_radians: CCE's 06033158-06033175
 * Turns the matrix at r4 about y by r5, 16.16 radians. */
    .global unused_matrix_rotate_y_radians
unused_matrix_rotate_y_radians:
    mov.l .L_pool_06033164, r1
    dmuls.l r5, r1
    sts mach, r5
    bra FUN_06033178
    nop
    .2byte 0x0000
    .balign 4
.L_pool_06033164:
    .4byte 0x28BE60DC
.L_pool_06033168:
    .4byte 0x0000FFF0
.L_sine_table_0603316C:
    .4byte sine_table
    .byte 0xD1, 0x19, 0x31, 0x0D, 0x00, 0x0A
