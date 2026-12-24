/* drive_sector_size: CCE's 0600E24E-0600E28D
 * r0 = a sector's bytes by the file's flags: 2048, 2324, 2352 for CD music, or 0 where they mix. */
    .global drive_sector_size
drive_sector_size:
    mov #0x40, r3
    tst r4, r3
    bt .L_0600E26C
    mov.w .L_wpool_0600E25A, r4
    bra .L_0600E28A
    nop
.L_wpool_0600E25A:
    .2byte 0x0930
    .balign 4
.L_divide_hardware_0600E25C:
    .4byte divide_hardware
.L_modulo_hardware_0600E260:
    .4byte modulo_hardware
.L_cdr_get_status_0600E264:
    .4byte cdr_get_status
.L_cd_error_0600E268:
    .4byte cd_error
.L_0600E26C:
    mov #0x8, r5
    mov #0x10, r2
    tst r4, r2
    bt/s .L_0600E284
    and r4, r5
    tst r5, r5
    bt .L_0600E27E
    bra .L_0600E28A
    mov #0x0, r4
.L_0600E27E:
    mov.w .L_wpool_0600E336, r4
    bra .L_0600E28A
    nop
.L_0600E284:
    mov.w .L_wpool_0600E338, r6
    tst r5, r5
    mov r6, r4
.L_0600E28A:
    rts
    mov r4, r0
