/* FUN_0602A118  0x0602A118-0x0602A20B  (generated naked asm shim) */
int FUN_0602A118(void) asm {
        sts.l pr, @-r15
        mov.l .L_pool_0602A1DC, r3
        mov.l @r3, r3
        /* == Ultimate: course_list == */
        mov #96, r1  /* +0x60, was a literal */
        add r3, r1
        mov.l @r1, r2
        /* == Ultimate: course_list == */
        mov #110, r0  /* +0x6E, was a literal */
        add r3, r0
        mov.b @r0, r0
        shlr r0
        shll2 r0
        add r0, r2
        /* == Ultimate: course_list == */
        mov.l .L_pool_course_list_list_of_at, r0  /* the list to draw (was the record's, from +36) */
        jsr @r0
        nop
        tst r3, r3
        bt .L_0602A1D6  /* none: 0602A118's return */
        nop
        nop
        mov.w @r3+, r7
        bsr FUN_0602A2FC
        nop
        tst r2, r2
        bt/s .L_0602A176
        nop
        mov.l r2, @-r15
        mov.l .L_pool_0602A1EC, r0
        jsr @r0
        nop
        mov.l @r15+, r2
        mov.l .L_pool_0602A1F0, r1
        mov.l .L_pool_0602A1F4, r8
        mov.l r8, @(4, r1)
        mov.l r2, @(8, r1)
        mov r7, r2
        shll r2
        mov r3, r0
        add r2, r0
        mov.l r0, @(12, r1)
        mov.l r3, @-r15
        mov.l r4, @-r15
        mov.l .L_pool_0602A1F8, r4
        mov.l .L_pool_0602A1FC, r0
        jsr @r0
        nop
        mov.l @r15+, r4
        mov.l @r15+, r3
    .L_0602A176:
        mov.l .L_pool_0602A1E8, r2
        mov.l @r2, r2
        mov.l @r2, r0
        add r2, r0
        add #0x3, r0
        mov r0, r2
    .L_0602A182:
        mov.w @r3+, r0
        mov.l .L_pool_0602A200, r5
        mov #0x1, r1
        mov.b r1, @(r0, r5)
        mov #0x30, r5
        mulu.w r5, r0
        sts macl, r5
        add r2, r5
        mov.b @r5, r5
        tst r5, r5
        bt/s .L_0602A1AE
        nop
        mov.l r3, @-r15
        mov.l r7, @-r15
        mov.l r2, @-r15
        bsr FUN_0602A2A4
        sub r1, r5
        mov.l @r15+, r2
        mov.l @r15+, r7
        mov.l @r15+, r3
        bra .L_0602A1D0
        nop
    .L_0602A1AE:
        mov.l r3, @-r15
        mov.l r7, @-r15
        mov.l r2, @-r15
        shll2 r0
        mov.l .L_pool_0602A204, r5
        mov.l @r5, r5
        add r0, r5
        mov.l @r5, r5
        tst r5, r5
        bt/s .L_0602A1CA
        nop
        mov.l .L_pool_0602A208, r0
        jsr @r0
        nop
    .L_0602A1CA:
        mov.l @r15+, r2
        mov.l @r15+, r7
        mov.l @r15+, r3
    .L_0602A1D0:
        dt r7
        bf/s .L_0602A182
        nop
    .L_0602A1D6:
        lds.l @r15+, pr
        rts
        nop
    .L_pool_0602A1DC:
        .4byte 0x06052094
    .L_pool_0602A1E0:
        /* == Ultimate: course_list == */
    .L_pool_course_list_list_of_at:
        .4byte course_list_list_of
    .L_pool_0602A1E4:
        .4byte 0x0000006E
    .L_pool_0602A1E8:
        .4byte 0x06054934
    .L_pool_0602A1EC:
        .4byte 0x0600751C
    .L_pool_0602A1F0:
        .4byte 0x06005100
    .L_pool_0602A1F4:
        .4byte 0x0605450C
    .L_pool_0602A1F8:
        .4byte FUN_0602A20C
    .L_pool_0602A1FC:
        .4byte 0x06007500
    .L_pool_0602A200:
        .4byte 0x0605173C
    .L_pool_0602A204:
        .4byte 0x06051738
    .L_pool_0602A208:
        .4byte FUN_06045958
}
