/* find_save_devices_call: CCE's 06034AC8-06034ACD
 * Calls find_save_devices. */
    .global find_save_devices_call
find_save_devices_call:
    mov.l .L_find_save_devices_06034C9C, r3
    jmp @r3
    nop
