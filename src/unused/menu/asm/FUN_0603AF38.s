/* FUN_0603AF38: CCE's 0603AF38-0603AF43
 * Nothing in the program leads here. */
    .global FUN_0603AF38
FUN_0603AF38:
    mov.l .L_TEXTURE_SPACE_0603AF40, r0
    rts
    mov.l r4, @r0
    .2byte 0x0000
    .balign 4
.L_TEXTURE_SPACE_0603AF40:
    .4byte TEXTURE_SPACE
