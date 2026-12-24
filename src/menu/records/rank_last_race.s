/* rank_last_race: CCE's 06034D98-06034E4B
 * The place the last race's time takes among the course's records (20 in arcade, 5 in time attack;
 * 14h: none); the top bit is set when its best lap, the sum of the section times at 002FC388, is
 * better than the stored one. */
    .global rank_last_race
rank_last_race:
    mov.l r14, @-r15
    mov #0x14, r4
    mov.l .L_pool_06034E98, r2
    mov r4, r14
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov #0x0, r11
    mov.l r9, @-r15
    mov r11, r7
    mov.b @r2, r3
    tst r3, r3
    bf/s .L_06034DB8
    mov r11, r5
    bra .L_06034DBA
    mov r4, r6
.L_06034DB8:
    mov #0x5, r6
.L_06034DBA:
    mov.l .L_pool_06034E9C, r12
    mov.l .L_pool_06034EA0, r2
    mov.l @r2, r13
    mov.w .L_wpool_06034E96, r3
    add r6, r3
    mov r3, r1
    shll r3
    add r1, r3
    shll2 r3
    extu.b r3, r3
    add r12, r3
    mov.l @(8, r3), r0
    cmp/hi r13, r0
    bf .L_06034DFC
    mov #0x0, r1
    cmp/hs r6, r1
    bt/s .L_06034DFC
    mov r11, r4
.L_06034DDE:
    mov r4, r2
    mov r4, r3
    shll r2
    add r3, r2
    shll2 r2
    extu.b r2, r2
    add r12, r2
    mov.l @(8, r2), r1
    cmp/hi r13, r1
    bf .L_06034DF6
    bra .L_06034DFC
    mov r4, r14
.L_06034DF6:
    add #0x1, r4
    cmp/hs r6, r4
    bf .L_06034DDE
.L_06034DFC:
    mov.l .L_pool_06034EA4, r9
    mov r11, r4
    mov.l .L_pool_06034EA8, r1
    mov #0x10, r11
.L_06034E04:
    mov r9, r13
    add #0x8, r13
    mov r4, r6
    mov r4, r0
    mov.l @(r0, r13), r2
    mov r1, r12
    add r2, r7
    add #0x8, r12
    add r12, r6
    add #0x4, r4
    mov.l @r6, r3
    add r4, r13
    mov.l @r13, r2
    add r3, r5
    mov r4, r6
    add r2, r7
    add r6, r12
    add #0x4, r4
    mov.l @r12, r3
    cmp/hs r11, r4
    bf/s .L_06034E04
    add r3, r5
    cmp/hi r5, r7
    bf .L_06034E3E
    mov #0x0, r2
    cmp/hi r2, r5
    bf .L_06034E3E
    mov.l .L_pool_06034EAC, r1
    or r1, r14
.L_06034E3E:
    mov r14, r0
    mov.l @r15+, r9
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
