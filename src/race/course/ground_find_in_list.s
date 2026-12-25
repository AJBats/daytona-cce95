/* ground_find_in_list: CCE's 06036990-06036A6F
 * Tries a map square's pieces of ground one by one for one that has the point inside its three or
 * four edges. r0 = not 0 if found. The game gets here through ground_find_near, which has searched already: it enters at
 * ground_find_test for the one piece it found, and nothing runs the lines before that. */
    .global ground_find_in_list
ground_find_in_list:
    mov.l @r6, r6
    mov.l .L_pool_06036A5C, r7
    mov.l r12, @-r15
    mov.l r13, @-r15
    mov.w @r6+, r13
    mov.w .L_wpool_06036A54, r12
    mov.w @r6+, r0
    /* ground_find_test: the test of one piece, r0. ground_find_near comes in here with the piece it has found, as
     * the last of a list. */
    .global ground_find_test
ground_find_test:
.L_0603699E:
    mulu.w r12, r0
    mov #0x0, r11
    sts macl, r1
    add r7, r1
    mov.l @(4, r1), r2
    mov.l @(16, r1), r3
    sub r4, r2
    sub r5, r3
    dmuls.l r2, r3
    mov.l @(12, r1), r2
    mov.l @(8, r1), r3
    sub r4, r2
    neg r2, r2
    sub r5, r3
    mov.l r2, @-r15
    mov.l r3, @-r15
    mac.l @r15+, @r15+
    mov.l @(12, r1), r2
    mov.l @(24, r1), r3
    sub r4, r2
    sub r5, r3
    sts mach, r8
    dmuls.l r2, r3
    mov.l @(20, r1), r2
    mov.l @(16, r1), r3
    sub r4, r2
    neg r2, r2
    sub r5, r3
    mov.l r2, @-r15
    mov.l r3, @-r15
    mac.l @r15+, @r15+
    mov.l @(0, r1), r0
    tst #0x1, r0
    bf/s .L_06036A1E
    sts mach, r9
    mov.l @(20, r1), r2
    mov.l @(32, r1), r3
    sub r4, r2
    sub r5, r3
    dmuls.l r2, r3
    mov.l @(28, r1), r2
    mov.l @(24, r1), r3
    sub r4, r2
    neg r2, r2
    sub r5, r3
    mov.l r2, @-r15
    mov.l r3, @-r15
    mac.l @r15+, @r15+
    mov.l @(28, r1), r2
    mov.l @(8, r1), r3
    sub r4, r2
    sub r5, r3
    sts mach, r10
    dmuls.l r2, r3
    mov.l @(4, r1), r2
    mov.l @(32, r1), r3
    sub r4, r2
    neg r2, r2
    sub r5, r3
    mov.l r2, @-r15
    mov.l r3, @-r15
    mac.l @r15+, @r15+
    bra .L_06036A3A
    sts mach, r11
.L_06036A1E:
    mov.l @(20, r1), r2
    mov.l @(8, r1), r3
    sub r4, r2
    sub r5, r3
    dmuls.l r2, r3
    mov.l @(4, r1), r2
    mov.l @(24, r1), r3
    sub r4, r2
    neg r2, r2
    sub r5, r3
    mov.l r2, @-r15
    mov.l r3, @-r15
    mac.l @r15+, @r15+
    sts mach, r10
.L_06036A3A:
    mov r11, r0
    or r8, r0
    or r9, r0
    or r10, r0
    shll r0
    bf .L_06036A66
    and r8, r11
    and r9, r11
    and r10, r11
    shll r11
    bf .L_06036A60
    bra .L_06036A66
    nop
.L_wpool_06036A54:
    .2byte 0x0034
.L_wpool_06036A56:
    .2byte 0x0000
    .balign 4
.L_pool_06036A58:
    .4byte SH2_DVSR
.L_pool_06036A5C:
    .4byte GROUND_PIECES
.L_06036A60:
    dt r13
    bf/s .L_0603699E
    mov.w @r6+, r0
.L_06036A66:
    mov #-0x1, r0
    mov.l @r15+, r13
    mov.l @r15+, r12
    rts
    mov r1, r6
