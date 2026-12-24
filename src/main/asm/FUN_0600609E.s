/* FUN_0600609E: CCE's 0600609E-06006121 */
    .global FUN_0600609E
FUN_0600609E:
    sts.l pr, @-r15
    mov.l .L_DAT_060133F7_060060F4, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_06006114
    mov.l .L_FUN_06007FB4_060060F8, r2
    jsr @r2
    mov #0x1, r4
    mov.w .L_wpool_060060D6, r3
    mov.l .L_DAT_060133FA_060060FC, r2
    mov.w r3, @r2
    mov.l .L_DAT_0601336C_06006104, r1
    mov.b @r1, r0
    tst r0, r0
    bt .L_060060C8
    mov.l .L_FUN_060196EE_06006108, r3
    jsr @r3
    nop
    mov.l .L_FUN_06007F80_0600610C, r1
    jmp @r1
    lds.l @r15+, pr
.L_060060C8:
    mov.l .L_FUN_06007EC0_06006110, r3
    jsr @r3
    nop
    mov #0x1, r4
    mov.l .L_FUN_06009738_06006100, r2
    jmp @r2
    lds.l @r15+, pr
.L_wpool_060060D6:
    .2byte 0xFD9E
    .balign 4
.L_DAT_06013168_060060D8:
    .4byte DAT_06013168
.L_DAT_06013188_060060DC:
    .4byte DAT_06013188
.L_FUN_0600A62C_060060E0:
    .4byte FUN_0600A62C
.L_DAT_060131B4_060060E4:
    .4byte DAT_060131B4
.L_DAT_06011FB8_060060E8:
    .4byte DAT_06011FB8
.L_FUN_0600A012_060060EC:
    .4byte FUN_0600A012
.L_DAT_06011FBA_060060F0:
    .4byte DAT_06011FBA
.L_DAT_060133F7_060060F4:
    .4byte DAT_060133F7
.L_FUN_06007FB4_060060F8:
    .4byte FUN_06007FB4
.L_DAT_060133FA_060060FC:
    .4byte DAT_060133FA
.L_FUN_06009738_06006100:
    .4byte FUN_06009738
.L_DAT_0601336C_06006104:
    .4byte DAT_0601336C
.L_FUN_060196EE_06006108:
    .4byte FUN_060196EE
.L_FUN_06007F80_0600610C:
    .4byte FUN_06007F80
.L_FUN_06007EC0_06006110:
    .4byte FUN_06007EC0
.L_06006114:
    mov.l .L_FUN_06009738_06006168, r2
    mov #0x1, r4
    jmp @r2
    lds.l @r15+, pr
FUN_0600611C:
    lds.l @r15+, pr
    rts
    nop
