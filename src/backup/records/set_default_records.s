/* set_default_records: CCE's 0602AF7C-0602B21F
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
    mov.l .L_DAT_060368F4_0602B0E0, r9
    add #-0x8, r15
    mov.l .L_DAT_06036338_0602B0E4, r10
.L_0602AF9A:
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
.L_0602AFB4:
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
    bf/s .L_0602AFB4
    add #0xC, r6
    add #0x1, r13
    cmp/ge r12, r13
    bf .L_0602AF9A
    mov.l .L_pool_0602B0E8, r9
    mov r4, r13
.L_0602AFDC:
    mov.w .L_wpool_0602B0DC, r6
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
.L_0602AFF2:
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
    bf/s .L_0602AFF2
    add #0xC, r6
    add #0x1, r13
    cmp/ge r12, r13
    bf .L_0602AFDC
    mov r4, r5
    mov.l .L_DAT_060364A0_0602B0EC, r8
    mov #0x5, r13
    mov.l .L_pool_0602B0F0, r9
.L_0602B02E:
    mov r4, r11
    mov.l .L_DAT_06035424_0602B0F4, r2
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
.L_0602B052:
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
    bf/s .L_0602B052
    add #0xC, r14
    add #0x1, r5
    cmp/ge r13, r5
    bf .L_0602B02E
    mov r4, r7
    mov.l .L_DAT_06035488_0602B0F8, r8
    mov #0xA, r9
    mov.l .L_DAT_060364B4_0602B0FC, r10
    mov #0x4, r12
.L_0602B088:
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
.L_0602B0A6:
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
    bf/s .L_0602B0A6
    add #0x4, r5
    mov.l .L_pool_0602B100, r3
    mov.l @(4, r15), r2
    mov.l @(4, r15), r1
    add r3, r2
    bra .L_0602B104
    nop
.L_wpool_0602B0DC:
    .2byte 0x00F0
    .2byte 0xFFFF
    .balign 4
.L_DAT_060368F4_0602B0E0:
    .4byte DAT_060368F4
.L_DAT_06036338_0602B0E4:
    .4byte DAT_06036338
.L_pool_0602B0E8:
    .4byte SHARED_ARCADE_RECORDS
.L_DAT_060364A0_0602B0EC:
    .4byte DAT_060364A0
.L_pool_0602B0F0:
    .4byte SHARED_ATTACK_RECORDS
.L_DAT_06035424_0602B0F4:
    .4byte DAT_06035424
.L_DAT_06035488_0602B0F8:
    .4byte DAT_06035488
.L_DAT_060364B4_0602B0FC:
    .4byte DAT_060364B4
.L_pool_0602B100:
    .4byte SHARED_LAP_RECORDS
.L_0602B104:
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
    bf .L_0602B088
    mov r4, r11
.L_0602B126:
    mov r4, r10
    mov.l .L_pool_0602B210, r2
    mov r11, r5
    mov r11, r6
    mov r11, r3
    shll r6
    add r3, r6
    mov.l .L_DAT_06036784_0602B214, r3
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
.L_0602B14C:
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
    bf/s .L_0602B14C
    add #0xC, r7
    add #0x1, r11
    cmp/ge r9, r11
    bf .L_0602B126
    mov.l .L_DAT_06036DA4_0602B218, r12
    mov r4, r11
    mov.l .L_pool_0602B21C, r7
    mov #0x12, r10
.L_0602B1A4:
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
.L_0602B1B8:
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
    bf/s .L_0602B1B8
    add #0x4, r5
    add #0x1, r11
    cmp/ge r13, r11
    bf .L_0602B1A4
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
.L_pool_0602B210:
    .4byte SHARED_SECTION_RECORDS
.L_DAT_06036784_0602B214:
    .4byte DAT_06036784
.L_DAT_06036DA4_0602B218:
    .4byte DAT_06036DA4
.L_pool_0602B21C:
    .4byte SHARED_LAST_SECTIONS
