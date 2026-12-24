/* FUN_06005B5E: CCE's 06005B5E-06005C0F */
    .global FUN_06005B5E
FUN_06005B5E:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov #0x0, r14
    mov.l .L_DAT_060131B0_06005BC8, r3
    mov.l .L_FUN_0600A534_06005C0C, r2
    jsr @r2
    mov.w r14, @r3
    mov.l .L_DAT_06013188_06005BCC, r7
    mov r14, r6
    mov r7, r4
    mov r7, r5
    mov #0x8, r7
.L_06005B76:
    mov.b @r5, r0
    tst r0, r0
    bt/s .L_06005B80
    add #0x1, r6
    mov.b r14, @r4
.L_06005B80:
    add #0x1, r5
    mov.b @r5, r0
    tst r0, r0
    bt/s .L_06005B8C
    add #0x1, r4
    mov.b r14, @r4
.L_06005B8C:
    add #0x1, r6
    add #0x1, r5
    mov.b @r5, r0
    tst r0, r0
    bt/s .L_06005B9A
    add #0x1, r4
    mov.b r14, @r4
.L_06005B9A:
    add #0x1, r6
    add #0x1, r5
    mov.b @r5, r0
    tst r0, r0
    bt/s .L_06005BA8
    add #0x1, r4
    mov.b r14, @r4
.L_06005BA8:
    add #0x1, r6
    add #0x1, r4
    extu.w r6, r3
    cmp/ge r7, r3
    bf/s .L_06005B76
    add #0x1, r5
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
    .2byte 0xFFFF
    .balign 4
    .4byte DAT_06011FB8
.L_FUN_0600689E_06005BC0:
    .4byte FUN_0600689E
.L_FUN_06006888_06005BC4:
    .4byte FUN_06006888
.L_DAT_060131B0_06005BC8:
    .4byte DAT_060131B0
.L_DAT_06013188_06005BCC:
    .4byte DAT_06013188
.L_DAT_06013168_06005BD0:
    .4byte DAT_06013168
    .4byte FUN_0600A3E4
    .4byte FUN_0600A582
    .4byte FUN_0600AF56
    .4byte FUN_0600A7CE
    .4byte FUN_0600AA52
    .4byte DAT_06010AC8
.L_FUN_060068B8_06005BEC:
    .4byte FUN_060068B8
.L_DAT_060131B4_06005BF0:
    .4byte DAT_060131B4
    .4byte DAT_06010AE0
.L_DAT_060131B8_06005BF8:
    .4byte DAT_060131B8
.L_FUN_0600ADB4_06005BFC:
    .4byte FUN_0600ADB4
.L_FUN_0600A62C_06005C00:
    .4byte FUN_0600A62C
.L_FUN_0600AC04_06005C04:
    .4byte FUN_0600AC04
.L_DAT_06010AF4_06005C08:
    .4byte DAT_06010AF4
.L_FUN_0600A534_06005C0C:
    .4byte FUN_0600A534
