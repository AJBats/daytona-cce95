/* FUN_0600A582: CCE's 0600A582-0600A62B */
    .global FUN_0600A582
FUN_0600A582:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    mov.l .L_DAT_06013620_0600A618, r3
    mov.w .L_wpool_0600A616, r2
    mov.l @r3, r14
    add r2, r14
    mov.l @(8, r14), r0
    tst r0, r0
    bt/s .L_0600A5AC
    mov r4, r13
    cmp/pz r13
    bf .L_0600A5A4
    mov.l @(12, r14), r0
    cmp/ge r0, r13
    bf .L_0600A5AC
.L_0600A5A4:
    bsr FUN_0600B388
    mov #-0xA, r4
    bra .L_0600A608
    mov #0x0, r0
.L_0600A5AC:
    bsr FUN_0600B2C4
    nop
    mov r0, r12
    tst r12, r12
    bf .L_0600A5BE
    bsr FUN_0600B388
    mov #-0x13, r4
    bra .L_0600A608
    mov #0x0, r0
.L_0600A5BE:
    mov.l @(8, r14), r1
    tst r1, r1
    bf .L_0600A5C8
    bra .L_0600A5E4
    mov #0x0, r5
.L_0600A5C8:
    mov.l @r14, r0
    tst r0, r0
    bf .L_0600A5DA
    mov.l @(8, r14), r5
    mov.l .L_FUN_0600CB72_0600A624, r3
    jsr @r3
    mov r13, r4
    bra .L_0600A5E2
    nop
.L_0600A5DA:
    mov.l @(8, r14), r5
    mov.l .L_FUN_0600CB80_0600A628, r3
    jsr @r3
    mov r13, r4
.L_0600A5E2:
    mov r0, r5
.L_0600A5E4:
    mov r13, r6
    bsr FUN_0600B49C
    mov r12, r4
    mov r0, r14
    tst r14, r14
    bf .L_0600A5F8
    bsr FUN_0600B388
    mov #-0xA, r4
    bra .L_0600A606
    nop
.L_0600A5F8:
    bsr FUN_0600B388
    mov #0x0, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600A606
    bra .L_0600A608
    mov #0x0, r0
.L_0600A606:
    mov r14, r0
.L_0600A608:
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0600A612:
    .2byte 0x0C60
.L_wpool_0600A614:
    .2byte 0x00A8
.L_wpool_0600A616:
    .2byte 0x0098
    .balign 4
.L_DAT_06013620_0600A618:
    .4byte DAT_06013620
.L_FUN_0600DC24_0600A61C:
    .4byte FUN_0600DC24
.L_FUN_0600B1A4_0600A620:
    .4byte FUN_0600B1A4
.L_FUN_0600CB72_0600A624:
    .4byte FUN_0600CB72
.L_FUN_0600CB80_0600A628:
    .4byte FUN_0600CB80
