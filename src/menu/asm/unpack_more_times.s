/* unpack_more_times: CCE's 06036410-06036519
 * The same code as the backup program's unpack_more_times.
 * Nothing in the program leads here. */
    .global unpack_more_times
unpack_more_times:
    mov.l r14, @-r15
    mov.l r12, @-r15
    mov.l .L_pool_06036530, r4
    mov r4, r5
    mov r4, r6
    add #0x14, r6
    mov.l .L_DAT_060539D0_06036534, r4
    cmp/hs r6, r5
    bt .L_0603645A
.L_06036422:
    mov.l @r4, r2
    add #0x1, r2
    mov.b @r2, r3
    mov.l @r4, r2
    extu.b r3, r3
    shll16 r3
    add #0x2, r2
    mov.b @r2, r1
    extu.b r1, r1
    mov.l @r4, r2
    shll8 r1
    or r1, r3
    mov.b @r2, r1
    extu.b r1, r1
    shll16 r1
    shll8 r1
    or r1, r3
    add #0x3, r2
    mov.b @r2, r1
    extu.b r1, r1
    or r1, r3
    mov.l r3, @r5
    add #0x4, r5
    mov.l @r4, r2
    cmp/hs r6, r5
    add #0x4, r2
    bf/s .L_06036422
    mov.l r2, @r4
.L_0603645A:
    mov #0x0, r12
    mov.l .L_pool_06036538, r5
    mov r5, r7
    mov.w .L_wpool_0603652E, r14
    add r5, r14
    bra .L_06036510
    mov #0x12, r0
.L_06036468:
    mov r12, r6
    mov r7, r5
.L_0603646C:
    mov.l @r4, r3
    add #0x1, r3
    mov.b @r3, r2
    extu.b r2, r2
    mov.l @r4, r3
    shll16 r2
    add #0x2, r3
    mov.b @r3, r1
    mov.l @r4, r3
    extu.b r1, r1
    shll8 r1
    or r1, r2
    mov.b @r3, r1
    add #0x3, r3
    extu.b r1, r1
    shll16 r1
    shll8 r1
    or r1, r2
    mov.b @r3, r1
    extu.b r1, r1
    or r1, r2
    mov.l r2, @r5
    mov.l @r4, r3
    add #0x4, r5
    add #0x4, r3
    mov r3, r2
    mov.l r3, @r4
    add #0x1, r2
    mov.b @r2, r3
    extu.b r3, r3
    shll16 r3
    mov.l @r4, r2
    add #0x2, r2
    mov.b @r2, r1
    mov.l @r4, r2
    extu.b r1, r1
    shll8 r1
    or r1, r3
    mov.b @r2, r1
    add #0x3, r2
    extu.b r1, r1
    shll16 r1
    shll8 r1
    or r1, r3
    mov.b @r2, r1
    extu.b r1, r1
    or r1, r3
    mov.l r3, @r5
    mov.l @r4, r2
    add #0x4, r5
    add #0x4, r2
    mov r2, r3
    mov.l r2, @r4
    add #0x1, r3
    mov.b @r3, r2
    extu.b r2, r2
    mov.l @r4, r3
    shll16 r2
    add #0x2, r3
    mov.b @r3, r1
    extu.b r1, r1
    shll8 r1
    or r1, r2
    add #0x3, r6
    mov.l @r4, r3
    cmp/ge r0, r6
    mov.b @r3, r1
    add #0x3, r3
    extu.b r1, r1
    shll16 r1
    shll8 r1
    or r1, r2
    mov.b @r3, r1
    extu.b r1, r1
    or r1, r2
    mov.l r2, @r5
    mov.l @r4, r3
    add #0x4, r3
    mov.l r3, @r4
    bf/s .L_0603646C
    add #0x4, r5
    add #0x48, r7
.L_06036510:
    cmp/hs r14, r7
    bf .L_06036468
    mov.l @r15+, r12
    rts
    mov.l @r15+, r14
