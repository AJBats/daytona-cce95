/* has_cartridge: CCE's 06028BF8-06028C3B
 * 1 if save_device_status finds the cartridge without an error, else 0. What the test stands for is
 * a guess. */
    .global has_cartridge
has_cartridge:
    sts.l pr, @-r15
    mov.l .L_save_device_status_06028C2C, r3
    jsr @r3
    mov #0x1, r4
    tst r0, r0
    bf .L_06028C0A
    lds.l @r15+, pr
    rts
    mov #0x1, r0
.L_06028C0A:
    mov #0x0, r0
    lds.l @r15+, pr
    rts
    nop
    .2byte 0xFFFF
    .balign 4
.L_save_buffer_06028C14:
    .4byte save_buffer
.L_save_names_06028C18:
    .4byte save_names
.L_save_cartridge_06028C1C:
    .4byte save_cartridge
.L_backup_read_06028C20:
    .4byte backup_read
.L_tries_06028C24:
    .4byte tries
.L_save_devices_06028C28:
    .4byte save_devices
.L_save_device_status_06028C2C:
    .4byte save_device_status
.L_pool_06028C30:
    .4byte 0x20100063
.L_pool_06028C34:
    .4byte 0x2010001F
.L_backup_format_06028C38:
    .4byte backup_format
