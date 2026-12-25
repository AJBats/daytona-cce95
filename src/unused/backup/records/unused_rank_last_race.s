/* unused_rank_last_race: CCE's 0602ACA4-0602AD57
 * The place the last race's time takes among the course's records (20 in arcade, 5 in time attack;
 * 14h: none); the top bit is set when its best lap, the sum of the section times at 002FC388, is
 * better than the stored one. */
    .global unused_rank_last_race
unused_rank_last_race:
    mov.l r14, @-r15
    mov #0x14, r4
    mov.l .L_pool_0602ADA4, r2
    mov r4, r14
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov #0x0, r11
    mov.l r9, @-r15
    mov r11, r7
    mov.b @r2, r3
    tst r3, r3
    bf/s .L_0602ACC4
    mov r11, r5
    bra .L_0602ACC6
    mov r4, r6
.L_0602ACC4:
    mov #0x5, r6
.L_0602ACC6:
    mov.l .L_pool_0602ADA8, r12
    mov.l .L_pool_0602ADAC, r2
    mov.l @r2, r13
    mov.w .L_wpool_0602ADA2, r3
    add r6, r3
    mov r3, r1
    shll r3
    add r1, r3
    shll2 r3
    extu.b r3, r3
    add r12, r3
    mov.l @(8, r3), r0
    cmp/hi r13, r0
    bf .L_0602AD08
    mov #0x0, r1
    cmp/hs r6, r1
    bt/s .L_0602AD08
    mov r11, r4
.L_0602ACEA:
    mov r4, r2
    mov r4, r3
    shll r2
    add r3, r2
    shll2 r2
    extu.b r2, r2
    add r12, r2
    mov.l @(8, r2), r1
    cmp/hi r13, r1
    bf .L_0602AD02
    bra .L_0602AD08
    mov r4, r14
.L_0602AD02:
    add #0x1, r4
    cmp/hs r6, r4
    bf .L_0602ACEA
.L_0602AD08:
    mov.l .L_pool_0602ADB0, r9
    mov r11, r4
    mov.l .L_pool_0602ADB4, r1
    mov #0x10, r11
.L_0602AD10:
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
    bf/s .L_0602AD10
    add r3, r5
    cmp/hi r5, r7
    bf .L_0602AD4A
    mov #0x0, r2
    cmp/hi r2, r5
    bf .L_0602AD4A
    mov.l .L_pool_0602ADB8, r1
    or r1, r14
.L_0602AD4A:
    mov r14, r0
    mov.l @r15+, r9
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
