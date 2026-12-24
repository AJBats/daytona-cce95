/* FUN_06037E76: CCE's 06037E76-06037E91
 * Nothing in the program leads here. */
    .global FUN_06037E76
FUN_06037E76:
    mov.l .L_pool_06037E80, r1
    dmuls.l r5, r1
    sts mach, r5
    bra .L_06037E94
    nop
    .balign 4
.L_pool_06037E80:
    .4byte 0x28BE60DC
.L_pool_06037E84:
    .4byte 0x0000FFF0
.L_DAT_0603B020_06037E88:
    .4byte DAT_0603B020
    .byte 0xD1, 0x16, 0x31, 0x0D, 0x00, 0x0A
