/* FUN_060304F8: CCE's 060304F8-06030503
 * Nothing in the program leads here. */
    .global FUN_060304F8
FUN_060304F8:
    mov.l .L_TEXTURE_SPACE_06030500, r0
    rts
    mov.l r4, @r0
    .2byte 0x0000
    .balign 4
.L_TEXTURE_SPACE_06030500:
    .4byte TEXTURE_SPACE
