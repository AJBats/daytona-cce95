/* cartridge_status: CCE's 06028B42-06028B47
 * save_device_status of the cartridge. */
    .global cartridge_status
cartridge_status:
    mov.l .L_save_device_status_06028C2C, r3
    jmp @r3
    mov #0x1, r4
