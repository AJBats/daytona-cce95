/* FUN_0602A32E: CCE's 0602A32E-0602A333
 * Nothing in the program leads here. */
    .global FUN_0602A32E
FUN_0602A32E:
    mov.l .L_save_device_status_0602A418, r3
    jmp @r3
    mov #0x1, r4
