/* FUN_0603662E: CCE's 0603662E-06036635
 * Nothing in the program leads here. */
    .global FUN_0603662E
FUN_0603662E:
    mov #0x1C, r1
    mov.l .L_save_devices_06036784, r0
    rts
    mov.b @(r0, r1), r0
