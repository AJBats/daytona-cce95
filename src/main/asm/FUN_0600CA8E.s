/* FUN_0600CA8E: CCE's 0600CA8E-0600CAB7 */
    .global FUN_0600CA8E
FUN_0600CA8E:
    add #-0x4, r15
    mov.l r4, @r15
    bra .L_0600CA9C
    nop
.L_0600CA96:
    mov.l @r15, r2
    add #-0x1, r2
    mov.l r2, @r15
.L_0600CA9C:
    mov.l @r15, r3
    cmp/pl r3
    bt .L_0600CA96
    rts
    add #0x4, r15
.L_wpool_0600CAA6:
    .2byte 0xFF0F
    .balign 4
.L_FUN_0600A0BA_0600CAA8:
    .4byte FUN_0600A0BA
.L_DAT_060136C8_0600CAAC:
    .4byte DAT_060136C8
.L_FUN_06008E88_0600CAB0:
    .4byte FUN_06008E88
.L_pool_0600CAB4:
    .4byte 0x00FFFFFF
