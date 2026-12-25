/* FUN_06036290: CCE's 06036290-0603629B
 * Nothing in the program leads here. */
    .global FUN_06036290
FUN_06036290:
    mov.l .L_TEXTURE_SPACE_06036298, r0
    rts
    mov.l r4, @r0
    .2byte 0x0000
    .balign 4
.L_TEXTURE_SPACE_06036298:
    .4byte TEXTURE_SPACE
