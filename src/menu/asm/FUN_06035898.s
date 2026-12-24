/* FUN_06035898: CCE's 06035898-0603589D
 * Nothing in the program leads here. */
    .global FUN_06035898
FUN_06035898:
    mov.l .L_save_device_status_06035988, r3
    jmp @r3
    mov #0x0, r4
