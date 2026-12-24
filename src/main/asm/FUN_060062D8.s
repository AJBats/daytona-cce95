/* FUN_060062D8: CCE's 060062D8-060062F3 */
    .global FUN_060062D8
FUN_060062D8:
    mov.l .L_pool_060062F0, r1
    mov #0x0, r3
    rts
    mov.w r3, @r1
.L_wpool_060062E0:
    .2byte 0x7FFF
    .2byte 0xFFFF
    .balign 4
.L_DAT_060131C0_060062E4:
    .4byte DAT_060131C0
.L_pool_060062E8:
    .4byte 0x25F80000
.L_pool_060062EC:
    .4byte 0x00008000
.L_pool_060062F0:
    .4byte 0x25F80110
