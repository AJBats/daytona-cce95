/* FUN_06005F6C: CCE's 06005F6C-06005FC7
 * Nothing in the program leads here. */
    .global FUN_06005F6C
FUN_06005F6C:
    mov.l .L_DAT_06013188_06005F98, r3
    add #-0x4, r15
    mov.l r4, @r15
    add r3, r4
    mov.b @r4, r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bf .L_06005F8E
    mov.l .L_DAT_06013168_06005FA4, r0
    mov #0x0, r1
    mov.l .L_FUN_0600A62C_06005FC4, r2
    mov.b r1, @r4
    mov.l @r15, r4
    shll2 r4
    mov.l @(r0, r4), r4
    jmp @r2
    add #0x4, r15
.L_06005F8E:
    rts
    add #0x4, r15
    .2byte 0xFFFF
    .balign 4
.L_DAT_06011FB8_06005F94:
    .4byte DAT_06011FB8
.L_DAT_06013188_06005F98:
    .4byte DAT_06013188
.L_FUN_060068B8_06005F9C:
    .4byte FUN_060068B8
.L_FUN_06006888_06005FA0:
    .4byte FUN_06006888
.L_DAT_06013168_06005FA4:
    .4byte DAT_06013168
.L_FUN_0600A7CE_06005FA8:
    .4byte FUN_0600A7CE
.L_FUN_0600AF56_06005FAC:
    .4byte FUN_0600AF56
.L_DAT_06013190_06005FB0:
    .4byte DAT_06013190
.L_FUN_0600AA52_06005FB4:
    .4byte FUN_0600AA52
.L_DAT_060131B4_06005FB8:
    .4byte DAT_060131B4
.L_DAT_06010B24_06005FBC:
    .4byte DAT_06010B24
.L_FUN_0600689E_06005FC0:
    .4byte FUN_0600689E
.L_FUN_0600A62C_06005FC4:
    .4byte FUN_0600A62C
