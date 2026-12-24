/* FUN_06038A90: CCE's 06038A90-06038A9B
 * Nothing in the program leads here. */
    .global FUN_06038A90
FUN_06038A90:
    lds.l @r15+, pr
    rts
    nop
    .2byte 0x6863
    .balign 4
DAT_06038A98:
    .byte 0x40, 0x15, 0x89, 0x00
