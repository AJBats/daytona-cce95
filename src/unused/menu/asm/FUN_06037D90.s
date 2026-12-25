/* FUN_06037D90: CCE's 06037D90-06037DA5
 * Nothing in the program leads here. */
    .global FUN_06037D90
FUN_06037D90:
    mov.l .L_pool_06037D9C, r1
    dmuls.l r5, r1
    sts mach, r5
    bra .L_06037DA8
    nop
    .2byte 0x0000
    .balign 4
.L_pool_06037D9C:
    .4byte 0x28BE60DC
    .byte 0xD1, 0x1A, 0x31, 0x0D, 0x00, 0x0A
