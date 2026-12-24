/* read_system_save: CCE's 06028B1A-06028B3B
 * The same from the console's memory. */
    .global read_system_save
read_system_save:
    sts.l pr, @-r15
    mov.l .L_save_buffer_06028C14, r6
    mov.l .L_save_names_06028C18, r5
    mov.l .L_save_devices_06028C28, r4
    mov.w @r4, r4
    mov.l .L_backup_read_06028C20, r3
    jsr @r3
    extu.w r4, r4
    mov r0, r4
    mov.l .L_tries_06028C24, r5
    tst r4, r4
    mov.b @r5, r3
    add #0x1, r3
    mov.b r3, @r5
    lds.l @r15+, pr
    rts
    mov r4, r0
