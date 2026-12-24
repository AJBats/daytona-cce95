/* FUN_06037E00: CCE's 06037E00-06037E1D
 * Nothing in the program leads here. */
    .global FUN_06037E00
FUN_06037E00:
    mov.l .L_pool_06037E0C, r1
    dmuls.l r5, r1
    sts mach, r5
    bra .L_06037E20
    nop
    .2byte 0x0000
    .balign 4
.L_pool_06037E0C:
    .4byte 0x28BE60DC
.L_pool_06037E10:
    .4byte 0x0000FFF0
.L_DAT_0603B020_06037E14:
    .4byte DAT_0603B020
    .byte 0xD1, 0x19, 0x31, 0x0D, 0x00, 0x0A
