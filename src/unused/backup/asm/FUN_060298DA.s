/* FUN_060298DA: CCE's 060298DA-060298E1
 * Nothing in the program leads here. */
    .global FUN_060298DA
FUN_060298DA:
    mov #0x1C, r1
    mov.l .L_save_cartridge_06029A2C, r0
    rts
    mov.b @(r0, r1), r0
