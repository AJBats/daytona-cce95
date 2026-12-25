/* FUN_06036636: CCE's 06036636-0603663D
 * Nothing in the program leads here. */
    .global FUN_06036636
FUN_06036636:
    mov #0x1C, r1
    mov.l .L_save_cartridge_06036788, r0
    rts
    mov.b @(r0, r1), r0
