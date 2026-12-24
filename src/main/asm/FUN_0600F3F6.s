/* FUN_0600F3F6: CCE's 0600F3F6-0600F4D3 */
    .global FUN_0600F3F6
FUN_0600F3F6:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r4, r14
    mov.l .L_FUN_0600C8B8_0600F490, r3
    mov r5, r13
    mov.l r12, @-r15
    sts.l pr, @-r15
    add #-0xC, r15
    mov r15, r6
    add #0x8, r6
    mov r15, r5
    add #0x4, r5
    mov r15, r4
    jsr @r3
    nop
    mov r0, r4
    tst r4, r4
    bt .L_0600F41E
    bra .L_0600F4C8
    mov #-0xB, r0
.L_0600F41E:
    mov.l @r15, r3
    cmp/ge r3, r14
    bf .L_0600F42E
    mov.l @(4, r15), r3
    mov.l @r15, r2
    add r3, r2
    cmp/gt r14, r2
    bt .L_0600F474
.L_0600F42E:
    mov r14, r5
    mov.l .L_FUN_0600C890_0600F494, r3
    jsr @r3
    mov #0x17, r4
    mov r0, r4
    tst r4, r4
    bt .L_0600F440
    bra .L_0600F4C8
    mov #-0xB, r0
.L_0600F440:
    mov.w .L_wpool_0600F48C, r12
.L_0600F442:
    bsr FUN_0601001A
    mov r12, r4
    tst r0, r0
    bt .L_0600F442
    mov r15, r6
    mov.l .L_FUN_0600C8B8_0600F490, r3
    mov r15, r5
    add #0x8, r6
    add #0x4, r5
    mov r15, r4
    jsr @r3
    nop
    mov r0, r4
    tst r4, r4
    bf .L_0600F470
    mov.l @r15, r3
    cmp/ge r3, r14
    bt .L_0600F474
    mov.l @(4, r15), r3
    mov.l @r15, r2
    add r3, r2
    cmp/gt r14, r2
    bt .L_0600F474
.L_0600F470:
    bra .L_0600F4C8
    mov #-0xB, r0
.L_0600F474:
    mov.l .L_FUN_0600C908_0600F498, r3
    mov r13, r5
    jsr @r3
    mov r14, r4
    mov r0, r4
    tst r4, r4
    bt .L_0600F49C
    bra .L_0600F4C8
    mov #-0xB, r0
.L_wpool_0600F486:
    .2byte 0x01E0
.L_wpool_0600F488:
    .2byte 0x01E4
.L_wpool_0600F48A:
    .2byte 0x01DC
.L_wpool_0600F48C:
    .2byte 0x0200
    .2byte 0xFFFF
    .balign 4
.L_FUN_0600C8B8_0600F490:
    .4byte FUN_0600C8B8
.L_FUN_0600C890_0600F494:
    .4byte FUN_0600C890
.L_FUN_0600C908_0600F498:
    .4byte FUN_0600C908
.L_0600F49C:
    mov.b @(11, r13), r0
    extu.b r0, r0
    tst #0x2, r0
    bt .L_0600F4AA
    mov.b @(11, r13), r0
    or #0x80, r0
    mov.b r0, @(11, r13)
.L_0600F4AA:
    mov.l @(8, r15), r1
    tst r1, r1
    bt .L_0600F4C2
    mov.l @(4, r15), r3
    mov.l @r15, r2
    add r3, r2
    add #-0x1, r2
    cmp/eq r14, r2
    bf .L_0600F4C2
    mov.b @(11, r13), r0
    or #0x1, r0
    mov.b r0, @(11, r13)
.L_0600F4C2:
    bsr FUN_060100B8
    nop
    mov #0x0, r0
.L_0600F4C8:
    add #0xC, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
