/* ghosts_differ: CCE's 060299A4-060299F9
 * 1 if the 20 bytes stored after the ghosts aren't those at 002FC08C, which came with the records. */
    .global ghosts_differ
ghosts_differ:
    mov.l .L_save_place_06029A4C, r4
    mov #0x0, r6
    mov.l .L_pool_06029A50, r3
    mov.l r3, @r4
    mov.l .L_pool_06029A54, r5
    mov r5, r7
    add #0x14, r7
    cmp/hs r7, r5
    bt/s .L_060299F6
    mov #0x1, r0
.L_060299B8:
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
    mov.l @r5, r3
    or r1, r2
    cmp/eq r2, r3
    bt/s .L_060299EC
    mov.l @r4, r3
    mov r0, r6
.L_060299EC:
    add #0x4, r3
    add #0x4, r5
    cmp/hs r7, r5
    bf/s .L_060299B8
    mov.l r3, @r4
.L_060299F6:
    rts
    mov r6, r0
