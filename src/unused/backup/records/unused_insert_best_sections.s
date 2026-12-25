/* unused_insert_best_sections: CCE's 0602AE82-0602AF7B
 * Puts each of the last race's section times (002FC20C) that is better than the best one of that
 * section in its place at 002FC344, with the car and gearbox. */
    .global unused_insert_best_sections
unused_insert_best_sections:
    mov #0x0, r7
    mov.l r14, @-r15
    mov #0x0, r14
    mov.l .L_pool_0602AF74, r4
    mov.l r13, @-r15
    mov.l r11, @-r15
    mov r4, r5
    mov.l .L_pool_0602AF78, r13
    mov r4, r6
    mov.l .L_pool_0602AF68, r4
    add r13, r7
    mov #0x4, r11
.L_0602AE9A:
    mov r14, r3
    mov.l @r6, r1
    mov r14, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.b r3, r3
    add r13, r3
    mov.l @(8, r3), r2
    cmp/hi r1, r2
    bf/s .L_0602AEC4
    add #0x1, r14
    mov r7, r1
    mov.l @r5, r2
    mov.l r2, @(8, r7)
    mov.b @(4, r4), r0
    mov.b r0, @(4, r1)
    mov.b @(5, r4), r0
    mov.b r0, @(5, r1)
    mov.b @(6, r4), r0
    mov.b r0, @(6, r1)
.L_0602AEC4:
    add #0x4, r5
    add #0x4, r6
    mov.l @r6, r1
    mov r14, r3
    mov r14, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.b r3, r3
    add r13, r3
    mov.l @(8, r3), r2
    cmp/hi r1, r2
    bf/s .L_0602AEF2
    add #0xC, r7
    mov.l @r5, r2
    mov r7, r1
    mov.l r2, @(8, r7)
    mov.b @(4, r4), r0
    mov.b r0, @(4, r1)
    mov.b @(5, r4), r0
    mov.b r0, @(5, r1)
    mov.b @(6, r4), r0
    mov.b r0, @(6, r1)
.L_0602AEF2:
    add #0x1, r14
    add #0x4, r5
    add #0x4, r6
    mov.l @r6, r1
    mov r14, r3
    mov r14, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.b r3, r3
    add r13, r3
    mov.l @(8, r3), r2
    cmp/hi r1, r2
    bf/s .L_0602AF22
    add #0xC, r7
    mov.l @r5, r2
    mov r7, r1
    mov.l r2, @(8, r7)
    mov.b @(4, r4), r0
    mov.b r0, @(4, r1)
    mov.b @(5, r4), r0
    mov.b r0, @(5, r1)
    mov.b @(6, r4), r0
    mov.b r0, @(6, r1)
.L_0602AF22:
    add #0x1, r14
    add #0x4, r5
    add #0x4, r6
    mov.l @r6, r1
    mov r14, r3
    mov r14, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.b r3, r3
    add r13, r3
    mov.l @(8, r3), r2
    cmp/hi r1, r2
    bf/s .L_0602AF52
    add #0xC, r7
    mov.l @r5, r2
    mov r7, r1
    mov.l r2, @(8, r7)
    mov.b @(4, r4), r0
    mov.b r0, @(4, r1)
    mov.b @(5, r4), r0
    mov.b r0, @(5, r1)
    mov.b @(6, r4), r0
    mov.b r0, @(6, r1)
.L_0602AF52:
    add #0x1, r14
    add #0x4, r5
    add #0xC, r7
    cmp/ge r11, r14
    bf/s .L_0602AE9A
    add #0x4, r6
    mov.l @r15+, r11
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .2byte 0xFFFF
    .balign 4
.L_pool_0602AF68:
    .4byte SHARED_NEW_LAP
.L_pool_0602AF6C:
    .4byte SHARED_TOP_LAP
.L_pool_0602AF70:
    .4byte 0x80000000
.L_pool_0602AF74:
    .4byte SHARED_RACE_SECTIONS
.L_pool_0602AF78:
    .4byte SHARED_TOP_SECTIONS
