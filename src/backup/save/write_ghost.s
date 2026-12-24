/* write_ghost: CCE's 06029AC4-06029AD5
 * Writes the packed ghost from 00210F00 to the save's place. */
    .global write_ghost
write_ghost:
    mov.l .L_pool_06029BB4, r3
    mov #0x0, r5
    mov.l .L_ghost_data_06029BB0, r2
    mov r3, r6
    mov.l .L_DAT_060353BC_06029BC8, r7
    mov.l r3, @r2
    mov.l .L_write_ghost_file_06029BCC, r3
    jmp @r3
    mov #0x1, r4
