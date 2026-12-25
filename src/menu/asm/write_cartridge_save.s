/* write_cartridge_save: CCE's 06036652-06036665
 * The same code as the backup program's write_cartridge_save.
 * Nothing in the program leads here. */
    .global write_cartridge_save
write_cartridge_save:
    mov #0x0, r5
    mov.l .L_write_save_file_06036780, r3
    sts.l pr, @-r15
    mov.l .L_DAT_060410D0_06036778, r7
    mov.l .L_DAT_060539D4_0603677C, r6
    jsr @r3
    mov #0x1, r4
    lds.l @r15+, pr
    rts
    nop
