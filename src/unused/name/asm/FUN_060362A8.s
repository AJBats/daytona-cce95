/* FUN_060362A8: CCE's 060362A8-060362B3
 * Nothing in the program leads here. */
    .global FUN_060362A8
FUN_060362A8:
    mov.l .L_TEXTURE_SPACE_060362B0, r0
    rts
    mov.l @r0, r0
    .2byte 0x0000
    .balign 4
.L_TEXTURE_SPACE_060362B0:
    .4byte TEXTURE_SPACE
