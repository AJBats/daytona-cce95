/* FUN_06007A98: CCE's 06007A98-06007AF7 */
    .global FUN_06007A98
FUN_06007A98:
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_DAT_06013367_06007AE0, r2
    mov.b r4, @r15
    mov.b @r2, r3
    tst r3, r3
    bt .L_06007AC6
    mov #0x0, r1
    mov.l .L_DAT_06013368_06007AE4, r0
    mov.b r1, @r0
    bsr FUN_06007C90
    mov #0x6, r4
    mov.b @r15, r2
    mov #0xF, r1
    mov.l .L_FUN_06007B2E_06007AF0, r4
    mov.l .L_DAT_06013364_06007AE8, r3
    mov.b r2, @r3
    mov.l .L_DAT_06013365_06007AEC, r2
    mov.b r1, @r2
    add #0x4, r15
    mov.l .L_FUN_06013B78_06007AF4, r1
    jmp @r1
    lds.l @r15+, pr
.L_06007AC6:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
.L_wpool_06007ACE:
    .2byte 0x0088
.L_wpool_06007AD0:
    .2byte 0x0080
.L_wpool_06007AD2:
    .2byte 0x00C0
.L_wpool_06007AD4:
    .2byte 0x0081
    .2byte 0xFFFF
    .balign 4
.L_DAT_06010AB8_06007AD8:
    .4byte DAT_06010AB8
.L_DAT_06011A72_06007ADC:
    .4byte DAT_06011A72
.L_DAT_06013367_06007AE0:
    .4byte DAT_06013367
.L_DAT_06013368_06007AE4:
    .4byte DAT_06013368
.L_DAT_06013364_06007AE8:
    .4byte DAT_06013364
.L_DAT_06013365_06007AEC:
    .4byte DAT_06013365
.L_FUN_06007B2E_06007AF0:
    .4byte FUN_06007B2E
.L_FUN_06013B78_06007AF4:
    .4byte FUN_06013B78
