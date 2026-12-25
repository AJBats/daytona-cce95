/* unused_matrix_rotate_z_radians: CCE's 060331CE-060331E9
 * Turns the matrix at r4 about z by r5, 16.16 radians. */
    .global unused_matrix_rotate_z_radians
unused_matrix_rotate_z_radians:
    mov.l .L_pool_060331D8, r1
    dmuls.l r5, r1
    sts mach, r5
    bra .L_060331EC
    nop
    .balign 4
.L_pool_060331D8:
    .4byte 0x28BE60DC
.L_pool_060331DC:
    .4byte 0x0000FFF0
.L_sine_table_060331E0:
    .4byte sine_table
    .byte 0xD1, 0x16, 0x31, 0x0D, 0x00, 0x0A
