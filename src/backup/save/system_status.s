/* system_status: CCE's 06028B3C-06028B41
 * save_device_status of the console's memory. */
    .global system_status
system_status:
    mov.l .L_save_device_status_06028C2C, r3
    jmp @r3
    mov #0x0, r4
