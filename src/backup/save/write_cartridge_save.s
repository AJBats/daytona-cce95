/* write_cartridge_save: CCE's 060298F6-06029909
 * The same to the cartridge. */
    .global write_cartridge_save
write_cartridge_save:
    mov #0x0, r5
    mov.l .L_write_save_file_06029A24, r3
    sts.l pr, @-r15
    mov.l .L_records_text_06029A1C, r7
    mov.l .L_save_buffer_06029A20, r6
    jsr @r3
    mov #0x1, r4
    lds.l @r15+, pr
    rts
    nop
