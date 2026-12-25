/* FUN_06030510: CCE's 06030510-0603051B
 * Nothing in the program leads here. */
    .global FUN_06030510
FUN_06030510:
    mov.l .L_TEXTURE_SPACE_06030518, r0
    rts
    mov.l @r0, r0
    .2byte 0x0000
    .balign 4
.L_TEXTURE_SPACE_06030518:
    .4byte TEXTURE_SPACE
