/* FUN_060067BC: CCE's 060067BC-060067E3 */
    .global FUN_060067BC
FUN_060067BC:
    extu.b r4, r3
    tst r3, r3
    bf .L_060067C4
    mov #0xA, r4
.L_060067C4:
    mov.l .L_DAT_06013326_060067D4, r5
    mov r4, r0
    mov.b r4, @r5
    rts
    mov.b r0, @(1, r5)
    .2byte 0xFFFF
    .balign 4
.L_pool_060067D0:
    .4byte 0x0000FFFF
.L_DAT_06013326_060067D4:
    .4byte DAT_06013326
.L_DAT_0601330C_060067D8:
    .4byte DAT_0601330C
.L_DAT_06013200_060067DC:
    .4byte DAT_06013200
.L_DAT_06010D6C_060067E0:
    .4byte DAT_06010D6C
