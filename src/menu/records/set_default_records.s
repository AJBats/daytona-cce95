/* set_default_records: CCE's 06035070-06035313
 * Fills all the records with the times that come with the game. */
    .global set_default_records
set_default_records:
    mov.l r14, @-r15
    mov #0x0, r4
    mov.l r13, @-r15
    mov #0x14, r14
    mov.l r12, @-r15
    mov r4, r13
    mov.l r11, @-r15
    mov #0xF, r12
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l macl, @-r15
    mov.l .L_DAT_06041214_060351D4, r9
    add #-0x8, r15
    mov.l .L_DAT_06040C5C_060351D8, r10
.L_0603508E:
    mov r4, r7
    mov r13, r5
    mov r13, r3
    shll2 r5
    add r3, r5
    shll2 r5
    shll2 r5
    exts.w r5, r5
    add r9, r5
    mov #0x0, r6
    mov r13, r11
    shll2 r11
    add r10, r11
.L_060350A8:
    mov.l @r11, r3
    add #0x2, r7
    mov.l @r5, r2
    add r6, r3
    mov.l r2, @(8, r3)
    add #0x4, r5
    mov.l @r11, r3
    cmp/ge r14, r7
    mov.l @r5, r2
    add #0xC, r6
    add r6, r3
    add #0x4, r5
    mov.l r2, @(8, r3)
    bf/s .L_060350A8
    add #0xC, r6
    add #0x1, r13
    cmp/ge r12, r13
    bf .L_0603508E
    mov.l .L_pool_060351DC, r9
    mov r4, r13
.L_060350D0:
    mov.w .L_wpool_060351D0, r6
    mov r13, r11
    muls.w r6, r13
    mov r4, r7
    mov r4, r5
    sts macl, r6
    exts.w r6, r6
    add r9, r6
    add r4, r6
    shll2 r11
    add r10, r11
.L_060350E6:
    add #0x2, r7
    mov.l @r11, r3
    cmp/ge r14, r7
    add r5, r3
    add #0xC, r5
    mov.l @r3, r2
    mov.l r2, @r6
    mov.l @(4, r3), r2
    mov.l r2, @(4, r6)
    mov.l @(8, r3), r2
    mov.l r2, @(8, r6)
    mov.l @r11, r3
    add #0xC, r6
    add r5, r3
    add #0xC, r5
    mov.l @r3, r2
    mov.l r2, @r6
    mov.l @(4, r3), r2
    mov.l r2, @(4, r6)
    mov.l @(8, r3), r2
    mov.l r2, @(8, r6)
    bf/s .L_060350E6
    add #0xC, r6
    add #0x1, r13
    cmp/ge r12, r13
    bf .L_060350D0
    mov r4, r5
    mov.l .L_DAT_06040DC4_060351E0, r8
    mov #0x5, r13
    mov.l .L_pool_060351E4, r9
.L_06035122:
    mov r4, r11
    mov.l .L_DAT_0603FD48_060351E8, r2
    mov #0x0, r14
    mov #0x3C, r7
    mov r5, r6
    muls.w r7, r5
    mov r5, r3
    sts macl, r7
    exts.w r7, r7
    add r9, r7
    shll2 r6
    add r3, r6
    shll2 r6
    exts.b r6, r6
    add r2, r6
    mov r5, r12
    shll2 r12
    add r8, r12
.L_06035146:
    mov r14, r10
    mov.l @r12, r3
    add #0x1, r11
    mov.l @r6, r2
    add r14, r3
    mov.l r2, @(8, r3)
    add #0x4, r6
    mov.l @r12, r3
    cmp/ge r13, r11
    add r3, r10
    mov.l @r10, r2
    mov.l r2, @r7
    mov.l @(4, r10), r2
    mov.l r2, @(4, r7)
    mov.l @(8, r10), r2
    mov.l r2, @(8, r7)
    add #0xC, r7
    bf/s .L_06035146
    add #0xC, r14
    add #0x1, r5
    cmp/ge r13, r5
    bf .L_06035122
    mov r4, r7
    mov.l .L_DAT_0603FDAC_060351EC, r8
    mov #0xA, r9
    mov.l .L_DAT_06040DD8_060351F0, r10
    mov #0x4, r12
.L_0603517C:
    mov r4, r6
    mov r4, r5
    mov r7, r11
    mov r7, r3
    shll r11
    add r3, r11
    shll2 r11
    shll r11
    extu.b r11, r11
    mov r7, r14
    mov.l r11, @(4, r15)
    shll2 r14
    add r10, r11
    shll2 r14
    add r8, r14
.L_0603519A:
    mov r11, r3
    mov.l r5, @r15
    mov r5, r2
    add #0x8, r3
    add r5, r3
    add r14, r2
    add #0x4, r5
    mov.l @r2, r1
    add #0x2, r6
    mov.l r1, @r3
    mov r5, r2
    mov.l r5, @r15
    mov r11, r3
    add #0x8, r3
    add r5, r3
    add r14, r2
    cmp/ge r12, r6
    mov.l @r2, r1
    mov.l r1, @r3
    bf/s .L_0603519A
    add #0x4, r5
    mov.l .L_pool_060351F4, r3
    mov.l @(4, r15), r2
    mov.l @(4, r15), r1
    add r3, r2
    bra .L_060351F8
    nop
.L_wpool_060351D0:
    .2byte 0x00F0
    .2byte 0xFFFF
    .balign 4
.L_DAT_06041214_060351D4:
    .4byte DAT_06041214
.L_DAT_06040C5C_060351D8:
    .4byte DAT_06040C5C
.L_pool_060351DC:
    .4byte SHARED_ARCADE_RECORDS
.L_DAT_06040DC4_060351E0:
    .4byte DAT_06040DC4
.L_pool_060351E4:
    .4byte SHARED_ATTACK_RECORDS
.L_DAT_0603FD48_060351E8:
    .4byte DAT_0603FD48
.L_DAT_0603FDAC_060351EC:
    .4byte DAT_0603FDAC
.L_DAT_06040DD8_060351F0:
    .4byte DAT_06040DD8
.L_pool_060351F4:
    .4byte SHARED_LAP_RECORDS
.L_060351F8:
    add r10, r1
    add #0x1, r7
    mov.l @r1, r0
    cmp/ge r9, r7
    mov.l r0, @r2
    mov.l @(4, r1), r0
    mov.l r0, @(4, r2)
    mov.l @(8, r1), r0
    mov.l r0, @(8, r2)
    mov.l @(12, r1), r0
    mov.l r0, @(12, r2)
    mov.l @(16, r1), r0
    mov.l r0, @(16, r2)
    mov.l @(20, r1), r0
    mov.l r0, @(20, r2)
    bf .L_0603517C
    mov r4, r11
.L_0603521A:
    mov r4, r10
    mov.l .L_pool_06035304, r2
    mov r11, r5
    mov r11, r6
    mov r11, r3
    shll r6
    add r3, r6
    mov.l .L_DAT_060410A8_06035308, r3
    shll2 r6
    shll2 r6
    exts.w r6, r6
    add r2, r6
    shll2 r5
    shll2 r5
    add r8, r5
    mov #0x0, r7
    mov r11, r14
    shll2 r14
    add r3, r14
.L_06035240:
    mov.l r7, @r15
    mov.l @r14, r3
    mov.l @r5, r2
    add r7, r3
    mov.l r2, @(8, r3)
    add #0x4, r5
    mov.l @r15, r3
    add #0xC, r7
    mov.l @r14, r1
    add r3, r1
    mov.l @r1, r2
    mov.l r2, @r6
    mov.l @(4, r1), r2
    mov.l r2, @(4, r6)
    mov.l @(8, r1), r2
    mov.l r2, @(8, r6)
    mov.l r7, @r15
    add #0xC, r6
    mov.l @r14, r3
    add r7, r3
    mov.l @r5, r2
    mov.l r2, @(8, r3)
    mov.l @r15, r3
    mov.l @r14, r1
    add r3, r1
    mov.l @r1, r2
    mov.l r2, @r6
    mov.l @(4, r1), r2
    mov.l r2, @(4, r6)
    mov.l @(8, r1), r2
    mov.l r2, @(8, r6)
    add #0x2, r10
    add #0xC, r6
    add #0x4, r5
    cmp/ge r12, r10
    bf/s .L_06035240
    add #0xC, r7
    add #0x1, r11
    cmp/ge r9, r11
    bf .L_0603521A
    mov.l .L_DAT_060416C4_0603530C, r12
    mov r4, r11
    mov.l .L_pool_06035310, r7
    mov #0x12, r10
.L_06035298:
    mov r4, r6
    mov r4, r5
    mov r11, r14
    mov r11, r3
    shll2 r14
    shll r14
    add r3, r14
    shll2 r14
    shll r14
    exts.w r14, r14
.L_060352AC:
    mov r14, r2
    add r7, r2
    mov r5, r9
    add r5, r2
    mov r14, r0
    add r12, r0
    mov.l @(r0, r9), r3
    add #0x4, r5
    mov.l r3, @r2
    mov r14, r0
    mov r14, r2
    add r7, r2
    mov r5, r9
    add r5, r2
    add r12, r0
    add #0x4, r5
    mov.l @(r0, r9), r3
    add #0x3, r6
    mov.l r3, @r2
    mov r5, r9
    mov r14, r2
    add r7, r2
    add r5, r2
    mov r14, r0
    add r12, r0
    cmp/ge r10, r6
    mov.l @(r0, r9), r3
    mov.l r3, @r2
    bf/s .L_060352AC
    add #0x4, r5
    add #0x1, r11
    cmp/ge r13, r11
    bf .L_06035298
    add #0x8, r15
    lds.l @r15+, macl
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .2byte 0xFFFF
    .balign 4
.L_pool_06035304:
    .4byte SHARED_SECTION_RECORDS
.L_DAT_060410A8_06035308:
    .4byte DAT_060410A8
.L_DAT_060416C4_0603530C:
    .4byte DAT_060416C4
.L_pool_06035310:
    .4byte SHARED_LAST_SECTIONS
