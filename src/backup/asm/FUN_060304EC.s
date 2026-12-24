/* FUN_060304EC: CCE's 060304EC-060304F7
 * Nothing in the program leads here. */
    .global FUN_060304EC
FUN_060304EC:
    mov.l .L_DAT_0603EB40_060304F4, r0
    rts
    mov.l r4, @r0
    .2byte 0x0000
    .balign 4
.L_DAT_0603EB40_060304F4:
    .4byte DAT_0603EB40
