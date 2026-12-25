/* unpack_last_times: CCE's 060297BE-06029895
 * Unpacks the 360 bytes at 002FD5C0. */
    .global unpack_last_times
unpack_last_times:
    mov.l r14, @-r15
    mov.l r12, @-r15
    mov #0x0, r12
    mov.l .L_pool_060297E0, r4
    mov r4, r7
    mov.w .L_wpool_060297D2, r14
    add r4, r14
    mov.l .L_load_place_060297D8, r4
    bra .L_0602988C
    mov #0x12, r0
.L_wpool_060297D2:
    .2byte 0x0168
    .balign 4
.L_pool_060297D4:
    .4byte SHARED_GHOST_TIMES
.L_load_place_060297D8:
    .4byte load_place
.L_pool_060297DC:
    .4byte SHARED_GHOST_SECTIONS
.L_pool_060297E0:
    .4byte SHARED_LAST_SECTIONS
.L_060297E4:
    mov r12, r6
    mov r7, r5
.L_060297E8:
    mov.l @r4, r2
    add #0x1, r2
    mov.b @r2, r3
    extu.b r3, r3
    mov.l @r4, r2
    shll16 r3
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
    shll16 r2
    mov.l @r4, r3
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
    mov.l @r4, r2
    shll16 r3
    add #0x2, r2
    mov.b @r2, r1
    extu.b r1, r1
    shll8 r1
    or r1, r3
    add #0x3, r6
    mov.l @r4, r2
    cmp/ge r0, r6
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
    add #0x4, r2
    mov.l r2, @r4
    bf/s .L_060297E8
    add #0x4, r5
    add #0x48, r7
.L_0602988C:
    cmp/hs r14, r7
    bf .L_060297E4
    mov.l @r15+, r12
    rts
    mov.l @r15+, r14
