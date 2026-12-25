/* ghosts_differ: CCE's 0602B190-0602B1E5
 * The same code as the backup program's ghosts_differ.
 * Nothing in the program leads here. */
    .global ghosts_differ
ghosts_differ:
    mov.l .L_save_place_0602B238, r4
    mov #0x0, r6
    mov.l .L_pool_0602B23C, r3
    mov.l r3, @r4
    mov.l .L_pool_0602B240, r5
    mov r5, r7
    add #0x14, r7
    cmp/hs r7, r5
    bt/s .L_0602B1E2
    mov #0x1, r0
.L_0602B1A4:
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
    bt/s .L_0602B1D8
    mov.l @r4, r3
    mov r0, r6
.L_0602B1D8:
    add #0x4, r3
    add #0x4, r5
    cmp/hs r7, r5
    bf/s .L_0602B1A4
    mov.l r3, @r4
.L_0602B1E2:
    rts
    mov r6, r0
