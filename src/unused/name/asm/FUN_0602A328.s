/* FUN_0602A328: CCE's 0602A328-0602A32D
 * Nothing in the program leads here. */
    .global FUN_0602A328
FUN_0602A328:
    mov.l .L_save_device_status_0602A418, r3
    jmp @r3
    mov #0x0, r4
