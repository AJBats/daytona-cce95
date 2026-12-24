/* FUN_06007CE4: CCE's 06007CE4-06007D6F */
    .global FUN_06007CE4
FUN_06007CE4:
    mov.l r14, @-r15
    mov #0xF, r5
    mov.l .L_DAT_06013369_06007D68, r4
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    mov.l .L_DAT_06013368_06007D64, r12
    mov.l .L_DAT_0601336A_06007D6C, r14
    mov.b @r12, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bt/s .L_06007D06
    mov #0x0, r13
    cmp/eq #0x2, r0
    bt .L_06007D2C
    bra .L_06007D4E
    nop
.L_06007D06:
    mov.b @r4, r3
    add #0x1, r3
    mov.b r3, @r4
    mov.b @r4, r2
    extu.b r2, r2
    cmp/gt r5, r2
    bf .L_06007D4E
    mov.b r13, @r4
    mov.b @r14, r2
    add #0x1, r2
    mov.b r2, @r14
    bsr FUN_06007C90
    mov.b @r14, r4
    mov.b @r14, r0
    extu.b r0, r0
    cmp/eq #0x6, r0
    bf .L_06007D4E
    bra .L_06007D4E
    mov.b r13, @r12
.L_06007D2C:
    mov.b @r4, r3
    add #0x1, r3
    mov.b r3, @r4
    mov.b @r4, r2
    extu.b r2, r2
    cmp/gt r5, r2
    bf .L_06007D4E
    mov.b r13, @r4
    mov.b @r14, r2
    add #-0x1, r2
    mov.b r2, @r14
    bsr FUN_06007C90
    mov.b @r14, r4
    mov.b @r14, r2
    tst r2, r2
    bf .L_06007D4E
    mov.b r13, @r12
.L_06007D4E:
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06007D58:
    .2byte 0x0081
.L_wpool_06007D5A:
    .2byte 0x0080
    .balign 4
.L_FUN_06013BB4_06007D5C:
    .4byte FUN_06013BB4
.L_DAT_06011A76_06007D60:
    .4byte DAT_06011A76
.L_DAT_06013368_06007D64:
    .4byte DAT_06013368
.L_DAT_06013369_06007D68:
    .4byte DAT_06013369
.L_DAT_0601336A_06007D6C:
    .4byte DAT_0601336A
