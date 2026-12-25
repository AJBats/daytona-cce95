/* FUN_0602B0BE: CCE's 0602B0BE-0602B0C5
 * Nothing in the program leads here. */
    .global FUN_0602B0BE
FUN_0602B0BE:
    mov #0x1C, r1
    mov.l .L_save_devices_0602B214, r0
    rts
    mov.b @(r0, r1), r0
