/* read_cartridge_save: CCE's 06028AF8-06028B19
 * Reads the records file from the cartridge to save_buffer. Returns the library's error, 0 if none. */
    .global read_cartridge_save
read_cartridge_save:
    sts.l pr, @-r15
    mov.l .L_save_buffer_06028C14, r6
    mov.l .L_save_names_06028C18, r5
    mov.l .L_save_cartridge_06028C1C, r4
    mov.l .L_backup_read_06028C20, r3
    mov.w @r4, r4
    jsr @r3
    extu.w r4, r4
    mov.l .L_tries_06028C24, r5
    mov r0, r4
    mov.b @r5, r3
    tst r4, r4
    add #0x1, r3
    mov.b r3, @r5
    lds.l @r15+, pr
    rts
    mov r4, r0
