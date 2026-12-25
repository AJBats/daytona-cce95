/* write_cartridge_save: CCE's 0602B0E2-0602B0F5
 * The same code as the backup program's write_cartridge_save.
 * Nothing in the program leads here. */
    .global write_cartridge_save
write_cartridge_save:
    mov #0x0, r5
    mov.l .L_write_save_file_0602B210, r3
    sts.l pr, @-r15
    mov.l .L_DAT_0603A944_0602B208, r7
    mov.l .L_DAT_0603C880_0602B20C, r6
    jsr @r3
    mov #0x1, r4
    lds.l @r15+, pr
    rts
    nop
