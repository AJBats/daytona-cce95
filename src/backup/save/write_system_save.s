/* write_system_save: CCE's 060298E2-060298F5
 * Writes save_buffer to the console's memory as the records file. */
    .global write_system_save
write_system_save:
    mov #0x0, r5
    mov.l .L_write_save_file_06029A24, r3
    sts.l pr, @-r15
    mov.l .L_DAT_060353B4_06029A1C, r7
    mov.l .L_save_buffer_06029A20, r6
    jsr @r3
    mov r5, r4
    lds.l @r15+, pr
    rts
    nop
