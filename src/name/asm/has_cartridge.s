/* has_cartridge: CCE's 0602A3E4-0602A427
 * The same code as the backup program's has_cartridge.
 * Nothing in the program leads here. */
    .global has_cartridge
has_cartridge:
    sts.l pr, @-r15
    mov.l .L_save_device_status_0602A418, r3
    jsr @r3
    mov #0x1, r4
    tst r0, r0
    bf .L_0602A3F6
    lds.l @r15+, pr
    rts
    mov #0x1, r0
.L_0602A3F6:
    mov #0x0, r0
    lds.l @r15+, pr
    rts
    nop
    .2byte 0xFFFF
    .balign 4
.L_save_buffer_0602A400:
    .4byte save_buffer
.L_save_names_0602A404:
    .4byte save_names
.L_save_cartridge_0602A408:
    .4byte save_cartridge
.L_backup_read_0602A40C:
    .4byte backup_read
.L_tries_0602A410:
    .4byte tries
.L_save_devices_0602A414:
    .4byte save_devices
.L_save_device_status_0602A418:
    .4byte save_device_status
.L_pool_0602A41C:
    .4byte 0x20100063
.L_pool_0602A420:
    .4byte 0x2010001F
.L_backup_format_0602A424:
    .4byte backup_format
