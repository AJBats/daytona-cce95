/* FUN_0600B3D8: CCE's 0600B3D8-0600B41B */
    .global FUN_0600B3D8
FUN_0600B3D8:
    mov.l .L_DAT_06013620_0600B410, r3
    mov.l @r3, r6
    add #0x34, r6
    bra .L_0600B3F2
    mov #0x0, r5
.L_0600B3E2:
    mov r5, r3
    shll2 r3
    mov r6, r2
    add r2, r3
    mov.l @r3, r1
    cmp/eq r1, r4
    bt .L_0600B3FA
    add #0x1, r5
.L_0600B3F2:
    mov #0x60, r0
    mov.l @(r0, r6), r3
    cmp/ge r3, r5
    bf .L_0600B3E2
.L_0600B3FA:
    mov #0x60, r0
    mov.l @(r0, r6), r1
    cmp/eq r1, r5
    bf .L_0600B404
    mov #-0x1, r5
.L_0600B404:
    rts
    mov r5, r0
.L_wpool_0600B408:
    .2byte 0x00B4
.L_wpool_0600B40A:
    .2byte 0x00A8
.L_wpool_0600B40C:
    .2byte 0x00B8
    .2byte 0xFFFF
    .balign 4
.L_DAT_06013620_0600B410:
    .4byte DAT_06013620
.L_FUN_0600D436_0600B414:
    .4byte FUN_0600D436
.L_DAT_060136E8_0600B418:
    .4byte DAT_060136E8
