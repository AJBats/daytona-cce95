/* FUN_060298D2: CCE's 060298D2-060298D9
 * Nothing in the program leads here. */
    .global FUN_060298D2
FUN_060298D2:
    mov #0x1C, r1
    mov.l .L_save_devices_06029A28, r0
    rts
    mov.b @(r0, r1), r0
