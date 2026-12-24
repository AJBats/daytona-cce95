/* write_ghost: CCE's 0602B2B0-0602B2C1
 * Writes the packed ghost from 00210F00 to the save's place. */
    .global write_ghost
write_ghost:
    mov.l .L_pool_0602B3A0, r3
    mov #0x0, r5
    mov.l .L_ghost_data_0602B39C, r2
    mov r3, r6
    mov.l .L_DAT_0603A94C_0602B3B4, r7
    mov.l r3, @r2
    mov.l .L_write_ghost_file_0602B3B8, r3
    jmp @r3
    mov #0x1, r4
