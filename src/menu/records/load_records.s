/* load_records: CCE's 06035314-060354AB
 * Copies the best times and names for this course and mode from the backup data to where the race
 * shows them. The name is a guess. */
    .global load_records
load_records:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    sts.l macl, @-r15
    mov.l .L_pool_0603539C, r7
    mov.l .L_pool_060353A0, r6
    mov.l .L_pool_060353A4, r4
    mov.b @r6, r3
    tst r3, r3
    bf/s .L_060353B0
    mov #0x0, r12
    mov.l .L_pool_060353A8, r11
    mov #0x14, r10
    mov.l .L_pool_060353AC, r13
    mov r12, r14
    mov r12, r5
.L_0603533A:
    extu.b r5, r9
    mov.b @r4, r2
    mov r9, r3
    mov.b @r11, r0
    add #0xC, r5
    add r7, r3
    mov r2, r1
    shll r2
    add r1, r2
    mov.w .L_wpool_0603539A, r1
    add r0, r2
    muls.w r1, r2
    sts macl, r2
    exts.w r2, r2
    add r13, r2
    add r9, r2
    extu.b r5, r9
    mov.l @r2, r0
    mov.l r0, @r3
    mov.l @(4, r2), r0
    mov.l r0, @(4, r3)
    mov.l @(8, r2), r0
    mov.l r0, @(8, r3)
    mov.b @r4, r2
    mov r9, r3
    add r7, r3
    mov r2, r0
    shll r2
    add r0, r2
    mov.b @r11, r0
    add r0, r2
    muls.w r1, r2
    add #0x2, r14
    sts macl, r2
    exts.w r2, r2
    add r13, r2
    add r9, r2
    mov.l @r2, r0
    cmp/ge r10, r14
    mov.l r0, @r3
    mov.l @(4, r2), r0
    mov.l r0, @(4, r3)
    mov.l @(8, r2), r0
    mov.l r0, @(8, r3)
    bf/s .L_0603533A
    add #0xC, r5
    bra .L_060353E2
    nop
.L_wpool_0603539A:
    .2byte 0x00F0
    .balign 4
.L_pool_0603539C:
    .4byte SHARED_TOP_RECORDS
.L_pool_060353A0:
    .4byte SHARED_MODE
.L_pool_060353A4:
    .4byte SHARED_COURSE
.L_pool_060353A8:
    .4byte SHARED_ARCADE_TYPE
.L_pool_060353AC:
    .4byte SHARED_ARCADE_RECORDS
.L_060353B0:
    mov r7, r5
    mov r7, r13
    mov.l .L_pool_06035498, r7
    add #0x3C, r13
    cmp/hs r13, r5
    bt/s .L_060353E2
    mov r12, r14
.L_060353BE:
    mov #0x3C, r3
    mov.b @r4, r2
    exts.b r14, r1
    muls.w r3, r2
    sts macl, r2
    exts.w r2, r2
    add r7, r2
    add r1, r2
    mov.l @r2, r0
    mov.l r0, @r5
    mov.l @(4, r2), r0
    mov.l r0, @(4, r5)
    mov.l @(8, r2), r0
    mov.l r0, @(8, r5)
    add #0xC, r5
    cmp/hs r13, r5
    bf/s .L_060353BE
    add #0xC, r14
.L_060353E2:
    mov r12, r7
    mov.l .L_pool_060354A4, r13
    mov r12, r5
    mov.b @r6, r3
    mov #0x4, r12
    mov.b @r4, r1
    mov r3, r2
    shll2 r3
    add r2, r3
    add r1, r3
    mov r3, r2
    mov.l .L_pool_0603549C, r1
    shll r3
    add r2, r3
    shll2 r3
    shll r3
    extu.b r3, r3
    add r1, r3
    mov.l .L_pool_060354A0, r1
    mov.l @r3, r2
    mov.l r2, @r1
    mov.l @(4, r3), r2
    mov.l r2, @(4, r1)
    mov.l @(8, r3), r2
    mov.l r2, @(8, r1)
    mov.l @(12, r3), r2
    mov.l r2, @(12, r1)
    mov.l @(16, r3), r2
    mov.l r2, @(16, r1)
    mov.l @(20, r3), r2
    mov.l r2, @(20, r1)
    mov.l .L_pool_060354A8, r14
.L_06035422:
    exts.b r5, r11
    mov.b @r6, r2
    mov r11, r3
    mov.b @r4, r0
    add #0xC, r5
    add r13, r3
    mov r2, r1
    shll2 r2
    add r1, r2
    add r0, r2
    mov r2, r1
    shll r2
    add r1, r2
    shll2 r2
    shll2 r2
    exts.w r2, r2
    add r14, r2
    add r11, r2
    exts.b r5, r11
    mov.l @r2, r0
    mov.l r0, @r3
    mov.l @(4, r2), r0
    mov.l r0, @(4, r3)
    mov.l @(8, r2), r0
    mov.l r0, @(8, r3)
    mov.b @r6, r2
    mov r11, r3
    add r13, r3
    mov r2, r1
    shll2 r2
    add r1, r2
    mov.b @r4, r0
    add #0x2, r7
    add r0, r2
    mov r2, r1
    shll r2
    add r1, r2
    shll2 r2
    shll2 r2
    exts.w r2, r2
    add r14, r2
    add r11, r2
    cmp/ge r12, r7
    mov.l @r2, r0
    mov.l r0, @r3
    mov.l @(4, r2), r0
    mov.l r0, @(4, r3)
    mov.l @(8, r2), r0
    mov.l r0, @(8, r3)
    bf/s .L_06035422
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
.L_pool_06035498:
    .4byte SHARED_ATTACK_RECORDS
.L_pool_0603549C:
    .4byte SHARED_LAP_RECORDS
.L_pool_060354A0:
    .4byte SHARED_TOP_LAP
.L_pool_060354A4:
    .4byte SHARED_TOP_SECTIONS
.L_pool_060354A8:
    .4byte SHARED_SECTION_RECORDS
