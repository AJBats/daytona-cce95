/* unused_store_records: CCE's 0602B3B8-0602B54F
 * Copies the best times and names for this course and mode back to the backup data, as load_records
 * brought them. */
    .global unused_store_records
unused_store_records:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    sts.l macl, @-r15
    mov.l .L_pool_0602B440, r7
    mov.l .L_pool_0602B444, r6
    mov.l .L_pool_0602B448, r4
    mov.b @r6, r3
    tst r3, r3
    bf/s .L_0602B454
    mov #0x0, r11
    mov.l .L_pool_0602B44C, r12
    mov #0x14, r10
    mov.l .L_pool_0602B450, r13
    mov r11, r14
    mov r11, r5
.L_0602B3DE:
    extu.b r5, r9
    mov.b @r4, r3
    add #0xC, r5
    mov.b @r12, r1
    mov r3, r2
    shll r3
    add r2, r3
    mov.w .L_wpool_0602B43E, r2
    add r1, r3
    muls.w r2, r3
    mov r9, r1
    sts macl, r3
    exts.w r3, r3
    add r13, r3
    add r9, r3
    add r7, r1
    mov.l @r1, r0
    mov.l r0, @r3
    mov.l @(4, r1), r0
    mov.l r0, @(4, r3)
    mov.l @(8, r1), r0
    mov.l r0, @(8, r3)
    mov.b @r4, r3
    mov.b @r12, r0
    mov r3, r1
    shll r3
    add r1, r3
    add r0, r3
    muls.w r2, r3
    sts macl, r3
    exts.w r3, r3
    add r13, r3
    extu.b r5, r9
    add r9, r3
    mov r9, r1
    add r7, r1
    add #0x2, r14
    mov.l @r1, r0
    cmp/ge r10, r14
    mov.l r0, @r3
    mov.l @(4, r1), r0
    mov.l r0, @(4, r3)
    mov.l @(8, r1), r0
    mov.l r0, @(8, r3)
    bf/s .L_0602B3DE
    add #0xC, r5
    bra .L_0602B486
    nop
.L_wpool_0602B43E:
    .2byte 0x00F0
    .balign 4
.L_pool_0602B440:
    .4byte SHARED_TOP_RECORDS
.L_pool_0602B444:
    .4byte SHARED_MODE
.L_pool_0602B448:
    .4byte SHARED_COURSE
.L_pool_0602B44C:
    .4byte SHARED_ARCADE_TYPE
.L_pool_0602B450:
    .4byte SHARED_ARCADE_RECORDS
.L_0602B454:
    mov r7, r5
    mov r7, r13
    mov.l .L_pool_0602B53C, r7
    add #0x3C, r13
    cmp/hs r13, r5
    bt/s .L_0602B486
    mov r11, r14
.L_0602B462:
    mov #0x3C, r3
    mov.l @r5, r0
    exts.b r14, r1
    mov.b @r4, r2
    muls.w r3, r2
    sts macl, r2
    exts.w r2, r2
    add r7, r2
    add r1, r2
    mov.l r0, @r2
    mov.l @(4, r5), r0
    mov.l r0, @(4, r2)
    mov.l @(8, r5), r0
    mov.l r0, @(8, r2)
    add #0xC, r5
    cmp/hs r13, r5
    bf/s .L_0602B462
    add #0xC, r14
.L_0602B486:
    mov r11, r7
    mov.l .L_pool_0602B548, r13
    mov r11, r5
    mov.b @r6, r3
    mov #0x4, r12
    mov.b @r4, r1
    mov r3, r2
    mov.l .L_pool_0602B544, r0
    shll2 r3
    add r2, r3
    add r1, r3
    mov.l .L_pool_0602B540, r1
    mov r3, r2
    shll r3
    add r2, r3
    mov.l @r1, r2
    shll2 r3
    shll r3
    extu.b r3, r3
    add r0, r3
    mov.l r2, @r3
    mov.l @(4, r1), r2
    mov.l r2, @(4, r3)
    mov.l @(8, r1), r2
    mov.l r2, @(8, r3)
    mov.l @(12, r1), r2
    mov.l r2, @(12, r3)
    mov.l @(16, r1), r2
    mov.l r2, @(16, r3)
    mov.l @(20, r1), r2
    mov.l r2, @(20, r3)
    mov.l .L_pool_0602B54C, r14
.L_0602B4C6:
    exts.b r5, r11
    mov.b @r6, r3
    add #0xC, r5
    mov.b @r4, r1
    mov r3, r2
    shll2 r3
    add r2, r3
    add r1, r3
    mov r3, r2
    shll r3
    add r2, r3
    shll2 r3
    shll2 r3
    exts.w r3, r3
    add r14, r3
    add r11, r3
    mov r11, r1
    add r13, r1
    mov.l @r1, r2
    mov.l r2, @r3
    mov.l @(4, r1), r2
    mov.l r2, @(4, r3)
    mov.l @(8, r1), r2
    mov.l r2, @(8, r3)
    mov.b @r6, r3
    mov.b @r4, r1
    mov r3, r2
    shll2 r3
    add r2, r3
    add r1, r3
    mov r3, r2
    shll r3
    add r2, r3
    shll2 r3
    shll2 r3
    exts.w r3, r3
    add r14, r3
    exts.b r5, r11
    add r11, r3
    mov r11, r1
    add r13, r1
    mov.l @r1, r2
    add #0x2, r7
    mov.l r2, @r3
    cmp/ge r12, r7
    mov.l @(4, r1), r2
    mov.l r2, @(4, r3)
    mov.l @(8, r1), r2
    mov.l r2, @(8, r3)
    bf/s .L_0602B4C6
    add #0xC, r5
    lds.l @r15+, macl
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .balign 4
.L_pool_0602B53C:
    .4byte SHARED_ATTACK_RECORDS
.L_pool_0602B540:
    .4byte SHARED_TOP_LAP
.L_pool_0602B544:
    .4byte SHARED_LAP_RECORDS
.L_pool_0602B548:
    .4byte SHARED_TOP_SECTIONS
.L_pool_0602B54C:
    .4byte SHARED_SECTION_RECORDS
