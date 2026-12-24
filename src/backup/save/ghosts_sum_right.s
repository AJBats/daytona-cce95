/* ghosts_sum_right: CCE's 06029A68-06029AC3
 * 1 if the sum of the ghosts' F10Dh bytes is the one stored after them. */
    .global ghosts_sum_right
ghosts_sum_right:
    mov.l .L_ghost_data_06029BB0, r4
    mov #0x0, r6
    mov.l .L_pool_06029BB4, r3
    mov r6, r5
    mov.l .L_pool_06029BB8, r7
    mov.l r3, @r4
.L_06029A74:
    mov.l @r4, r2
    add r5, r2
    mov.b @r2, r3
    add #0x1, r5
    extu.b r3, r3
    cmp/ge r7, r5
    bf/s .L_06029A74
    add r3, r6
    mov.l @r4, r3
    add r3, r7
    mov.b @r7, r2
    extu.b r2, r2
    mov.l .L_pool_06029BBC, r3
    shll16 r2
    mov.l @r4, r1
    shll8 r2
    add r3, r1
    mov.b @r1, r0
    mov.l .L_pool_06029BC0, r1
    extu.b r0, r0
    mov.l @r4, r3
    shll16 r0
    or r0, r2
    mov.l @r4, r0
    mov.b @(r0, r1), r0
    extu.b r0, r0
    shll8 r0
    or r0, r2
    mov.l .L_pool_06029BC4, r0
    mov r2, r4
    mov.b @(r0, r3), r3
    extu.b r3, r3
    or r3, r4
    cmp/eq r4, r6
    bf .L_06029ABE
    rts
    mov #0x1, r0
.L_06029ABE:
    mov #0x0, r0
    rts
    nop
