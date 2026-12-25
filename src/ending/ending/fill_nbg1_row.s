/* fill_nbg1_row: CCE's 06028784-06028897
 * The same for NBG1, which has only the rows from line BD8h on: the rest of the credits. */
    .global fill_nbg1_row
fill_nbg1_row:
    mov.l r14, @-r15
    mov r4, r1
    mov.l .L_modulo_06028810, r3
    mov.l r13, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    jsr @r3
    mov #0x8, r0
    tst r0, r0
    bf .L_06028882
    mov r4, r13
    cmp/pz r13
    bt .L_060287A0
    add #0x7, r13
.L_060287A0:
    mov.l .L_pool_06028814, r3
    mov #0x40, r14
    mov.w .L_wpool_06028804, r6
    mov #0x0, r5
    mov.w .L_wpool_06028802, r2
    shar r13
    mov.l .L_pool_06028818, r1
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
.L_060287C8:
    cmp/ge r6, r4
    bf .L_060287D2
    mov.w @r13+, r3
    bra .L_060287D4
    mov.w r3, @r7
.L_060287D2:
    mov.w r5, @r7
.L_060287D4:
    add #0x2, r7
    cmp/ge r6, r4
    bf/s .L_060287E2
    add #-0x1, r14
    mov.w @r13+, r3
    bra .L_060287E4
    mov.w r3, @r7
.L_060287E2:
    mov.w r5, @r7
.L_060287E4:
    add #0x2, r7
    cmp/ge r6, r4
    bf/s .L_060287F2
    add #-0x1, r14
    mov.w @r13+, r3
    bra .L_060287F4
    mov.w r3, @r7
.L_060287F2:
    mov.w r5, @r7
.L_060287F4:
    add #0x2, r7
    cmp/ge r6, r4
    bf/s .L_0602881C
    add #-0x1, r14
    mov.w @r13+, r3
    bra .L_0602881E
    mov.w r3, @r7
.L_wpool_06028802:
    .2byte 0x1FFF
.L_wpool_06028804:
    .2byte 0x0BD8
    .2byte 0xFFFF
    .balign 4
.L_pool_06028808:
    .4byte ROLL_MAP_RIGHT
.L_pool_0602880C:
    .4byte MAP_NBG0_RIGHT
.L_modulo_06028810:
    .4byte modulo
.L_pool_06028814:
    .4byte ROLL_MAP
.L_pool_06028818:
    .4byte MAP_NBG1
.L_0602881C:
    mov.w r5, @r7
.L_0602881E:
    dt r14
    bf/s .L_060287C8
    add #0x2, r7
    mov.l @r15, r14
    mov #0x40, r13
    mov.l .L_pool_06028890, r3
    shll8 r14
    mov.l @r15, r7
    add r3, r14
    mov.w .L_wpool_0602888C, r2
    shll2 r7
    mov.l .L_pool_06028894, r1
    shll2 r7
    shll2 r7
    shll r7
    and r2, r7
    add r1, r7
.L_06028840:
    cmp/ge r6, r4
    bf .L_0602884A
    mov.w @r14+, r3
    bra .L_0602884C
    mov.w r3, @r7
.L_0602884A:
    mov.w r5, @r7
.L_0602884C:
    add #0x2, r7
    cmp/ge r6, r4
    bf/s .L_0602885A
    add #-0x1, r13
    mov.w @r14+, r3
    bra .L_0602885C
    mov.w r3, @r7
.L_0602885A:
    mov.w r5, @r7
.L_0602885C:
    add #0x2, r7
    cmp/ge r6, r4
    bf/s .L_0602886A
    add #-0x1, r13
    mov.w @r14+, r3
    bra .L_0602886C
    mov.w r3, @r7
.L_0602886A:
    mov.w r5, @r7
.L_0602886C:
    add #0x2, r7
    cmp/ge r6, r4
    bf/s .L_0602887A
    add #-0x1, r13
    mov.w @r14+, r3
    bra .L_0602887C
    mov.w r3, @r7
.L_0602887A:
    mov.w r5, @r7
.L_0602887C:
    dt r13
    bf/s .L_06028840
    add #0x2, r7
.L_06028882:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0602888C:
    .2byte 0x1FFF
    .2byte 0xFFFF
    .balign 4
.L_pool_06028890:
    .4byte ROLL_MAP_RIGHT
.L_pool_06028894:
    .4byte MAP_NBG1_RIGHT
