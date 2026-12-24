/* fill_nbg0_row: CCE's 06028680-06028783
 * Every 8 lines of the way up (r4), copies the big map's row 56 below the top of the screen into
 * NBG0's two map pages; from line BD8h on it is an empty row. */
    .global fill_nbg0_row
fill_nbg0_row:
    mov.l r14, @-r15
    mov r4, r1
    mov.l .L_modulo_06028708, r2
    mov.l r13, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    jsr @r2
    mov #0x8, r0
    tst r0, r0
    bf .L_0602877A
    mov r4, r13
    cmp/pz r13
    bt .L_0602869C
    add #0x7, r13
.L_0602869C:
    mov.l .L_pool_0602870C, r3
    mov #0x40, r14
    mov.w .L_wpool_06028704, r6
    mov #0x0, r5
    mov.w .L_wpool_06028702, r2
    shar r13
    mov.l .L_pool_06028710, r1
    shar r13
    shar r13
    add #0x38, r13
    mov.l r13, @r15
    shll8 r13
    mov.l @r15, r7
    add r3, r13
    shll2 r7
    shll2 r7
    shll2 r7
    shll r7
    and r2, r7
    add r1, r7
.L_060286C4:
    cmp/ge r6, r4
    bt .L_060286CE
    mov.w @r13+, r3
    bra .L_060286D0
    mov.w r3, @r7
.L_060286CE:
    mov.w r5, @r7
.L_060286D0:
    add #0x2, r7
    cmp/ge r6, r4
    bt/s .L_060286DE
    add #-0x1, r14
    mov.w @r13+, r3
    bra .L_060286E0
    mov.w r3, @r7
.L_060286DE:
    mov.w r5, @r7
.L_060286E0:
    add #0x2, r7
    cmp/ge r6, r4
    bt/s .L_060286EE
    add #-0x1, r14
    mov.w @r13+, r3
    bra .L_060286F0
    mov.w r3, @r7
.L_060286EE:
    mov.w r5, @r7
.L_060286F0:
    add #0x2, r7
    cmp/ge r6, r4
    bt/s .L_06028714
    add #-0x1, r14
    mov.w @r13+, r3
    bra .L_06028716
    mov.w r3, @r7
.L_wpool_060286FE:
    .2byte 0x0FFF
.L_wpool_06028700:
    .2byte 0x0080
.L_wpool_06028702:
    .2byte 0x1FFF
.L_wpool_06028704:
    .2byte 0x0BD8
    .2byte 0xFFFF
    .balign 4
.L_modulo_06028708:
    .4byte modulo
.L_pool_0602870C:
    .4byte 0x00220000
.L_pool_06028710:
    .4byte 0x25E64000
.L_06028714:
    mov.w r5, @r7
.L_06028716:
    dt r14
    bf/s .L_060286C4
    add #0x2, r7
    mov.l @r15, r14
    mov #0x40, r13
    mov.l .L_pool_06028808, r3
    shll8 r14
    mov.l @r15, r7
    add r3, r14
    mov.w .L_wpool_06028802, r2
    shll2 r7
    mov.l .L_pool_0602880C, r1
    shll2 r7
    shll2 r7
    shll r7
    and r2, r7
    add r1, r7
.L_06028738:
    cmp/ge r6, r4
    bt .L_06028742
    mov.w @r14+, r3
    bra .L_06028744
    mov.w r3, @r7
.L_06028742:
    mov.w r5, @r7
.L_06028744:
    add #0x2, r7
    cmp/ge r6, r4
    bt/s .L_06028752
    add #-0x1, r13
    mov.w @r14+, r3
    bra .L_06028754
    mov.w r3, @r7
.L_06028752:
    mov.w r5, @r7
.L_06028754:
    add #0x2, r7
    cmp/ge r6, r4
    bt/s .L_06028762
    add #-0x1, r13
    mov.w @r14+, r3
    bra .L_06028764
    mov.w r3, @r7
.L_06028762:
    mov.w r5, @r7
.L_06028764:
    add #0x2, r7
    cmp/ge r6, r4
    bt/s .L_06028772
    add #-0x1, r13
    mov.w @r14+, r3
    bra .L_06028774
    mov.w r3, @r7
.L_06028772:
    mov.w r5, @r7
.L_06028774:
    dt r13
    bf/s .L_06028738
    add #0x2, r7
.L_0602877A:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
