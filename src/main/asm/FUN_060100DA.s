/* FUN_060100DA: CCE's 060100DA-060100FF
 * Nothing in the program leads here. */
    .global FUN_060100DA
FUN_060100DA:
    mov #0x4C, r0
    mov.l .L_DAT_060136EC_060100F8, r6
    mov.l @r6, r3
    mov.l r4, @(r0, r3)
    mov #0x50, r0
    mov.l @r6, r3
    rts
    mov.l r5, @(r0, r3)
.L_wpool_060100EA:
    .2byte 0x01E4
.L_wpool_060100EC:
    .2byte 0x01DC
.L_wpool_060100EE:
    .2byte 0x01E0
.L_wpool_060100F0:
    .2byte 0x0304
    .2byte 0xFFFF
    .balign 4
.L_FUN_0600A012_060100F4:
    .4byte FUN_0600A012
.L_DAT_060136EC_060100F8:
    .4byte DAT_060136EC
.L_FUN_06009C12_060100FC:
    .4byte FUN_06009C12
