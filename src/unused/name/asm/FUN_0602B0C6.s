/* FUN_0602B0C6: CCE's 0602B0C6-0602B0CD
 * Nothing in the program leads here. */
    .global FUN_0602B0C6
FUN_0602B0C6:
    mov #0x1C, r1
    mov.l .L_save_cartridge_0602B218, r0
    rts
    mov.b @(r0, r1), r0
