/* FUN_0603589E: CCE's 0603589E-060358A3
 * Nothing in the program leads here. */
    .global FUN_0603589E
FUN_0603589E:
    mov.l .L_save_device_status_06035988, r3
    jmp @r3
    mov #0x1, r4
