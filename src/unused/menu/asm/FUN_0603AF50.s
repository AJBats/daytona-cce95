/* FUN_0603AF50: CCE's 0603AF50-0603AF5B
 * Nothing in the program leads here. */
    .global FUN_0603AF50
FUN_0603AF50:
    mov.l .L_TEXTURE_SPACE_0603AF58, r0
    rts
    mov.l @r0, r0
    .2byte 0x0000
    .balign 4
.L_TEXTURE_SPACE_0603AF58:
    .4byte TEXTURE_SPACE
