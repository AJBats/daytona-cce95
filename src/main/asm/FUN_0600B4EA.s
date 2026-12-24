/* FUN_0600B4EA: CCE's 0600B4EA-0600B59F */
    .global FUN_0600B4EA
FUN_0600B4EA:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x1C, r15
    mov.l .L_FUN_0600ED32_0600B554, r2
    mov r15, r3
    mov.l r4, @r15
    add #0x10, r3
    jsr @r2
    mov r3, r8
    mov.w .L_wpool_0600B542, r1
    mov r15, r3
    mov.w .L_wpool_0600B544, r13
    mov #0x0, r4
    add r1, r0
    add #0x10, r3
    mov.l r0, @r8
    mov r15, r2
    mov.l r13, @(4, r3)
    mov r4, r0
    add #0x10, r2
    mov r15, r3
    mov.b r0, @(10, r2)
    add #0x10, r3
    mov.b r0, @(11, r3)
    mov r15, r3
    add #0x10, r3
    mov.b r0, @(8, r3)
    mov r15, r3
    add #0x10, r3
    mov.b r0, @(9, r3)
    bsr FUN_0600B2C4
    nop
    mov r0, r4
    mov r15, r5
    add #0x10, r5
    bsr FUN_0600B49C
    mov #0x0, r6
    mov r0, r14
    tst r14, r14
    bf .L_0600B558
    bra .L_0600B594
    mov #-0x1, r0
.L_wpool_0600B542:
    .2byte 0x00A6
.L_wpool_0600B544:
    .2byte 0x0800
    .2byte 0xFFFF
    .balign 4
.L_DAT_06013620_0600B548:
    .4byte DAT_06013620
.L_FUN_0600D394_0600B54C:
    .4byte FUN_0600D394
.L_FUN_0600DCC2_0600B550:
    .4byte FUN_0600DCC2
.L_FUN_0600ED32_0600B554:
    .4byte FUN_0600ED32
.L_0600B558:
    mov.l @r15, r6
    mov #0x1, r5
    mov r13, r7
    bsr FUN_0600A95C
    mov r14, r4
    mov r0, r4
    cmp/eq r13, r4
    bt .L_0600B56C
    bra .L_0600B594
    mov #-0x1, r0
.L_0600B56C:
    mov r15, r4
    add #0x4, r4
    bsr FUN_0600B0A6
    nop
    mov r15, r13
    add #0x4, r13
    mov.l @(8, r13), r13
    tst r13, r13
    bf .L_0600B58E
    mov.l .L_DAT_06011B14_0600B668, r5
    mov.l @r15, r4
    mov.l .L_FUN_06008F20_0600B66C, r3
    jsr @r3
    mov #0x6, r6
    tst r0, r0
    bt .L_0600B58E
    mov #-0x3, r13
.L_0600B58E:
    bsr FUN_0600A62C
    mov r14, r4
    mov r13, r0
.L_0600B594:
    add #0x1C, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
