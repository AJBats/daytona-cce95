/* unused_matrix_rotate_x_radians: CCE's 0602D350-0602D365
 * Turns the matrix at r4 about x by r5, 16.16 radians. */
    .global unused_matrix_rotate_x_radians
unused_matrix_rotate_x_radians:
    mov.l .L_pool_0602D35C, r1
    dmuls.l r5, r1
    sts mach, r5
    bra .L_0602D368
    nop
    .2byte 0x0000
    .balign 4
.L_pool_0602D35C:
    .4byte 0x28BE60DC
    .byte 0xD1, 0x1A, 0x31, 0x0D, 0x00, 0x0A
