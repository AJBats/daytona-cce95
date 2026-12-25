/* ghosts_differ: CCE's 06036700-06036755
 * The same code as the backup program's ghosts_differ.
 * Nothing in the program leads here. */
    .global ghosts_differ
ghosts_differ:
    mov.l .L_DAT_060539CC_060367A8, r4
    mov #0x0, r6
    mov.l .L_pool_060367AC, r3
    mov.l r3, @r4
    mov.l .L_pool_060367B0, r5
    mov r5, r7
    add #0x14, r7
    cmp/hs r7, r5
    bt/s .L_06036752
    mov #0x1, r0
.L_06036714:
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
    bt/s .L_06036748
    mov.l @r4, r3
    mov r0, r6
.L_06036748:
    add #0x4, r3
    add #0x4, r5
    cmp/hs r7, r5
    bf/s .L_06036714
    mov.l r3, @r4
.L_06036752:
    rts
    mov r6, r0
