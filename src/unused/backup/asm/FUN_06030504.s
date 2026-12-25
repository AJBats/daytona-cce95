/* FUN_06030504: CCE's 06030504-0603050F
 * Nothing in the program leads here. */
    .global FUN_06030504
FUN_06030504:
    mov.l .L_DAT_0603EB40_0603050C, r0
    rts
    mov.l @r0, r0
    .2byte 0x0000
    .balign 4
.L_DAT_0603EB40_0603050C:
    .4byte DAT_0603EB40
