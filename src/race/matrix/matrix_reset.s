/* matrix_reset: CCE's 06044D74-06044DA7
 * Points r4 at this CPU's matrix stack (master 0605410C, slave 0605450C) and makes the first
 * matrix the identity. A matrix is 3 rows of 4 longs, 16.16, the position last in each row. */
    .global matrix_reset
matrix_reset:
    mov.l .L_pool_06044DA0, r4
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    bt .L_06044D80
    mov.l .L_pool_06044DA4, r4
    /* matrix_identity (CCE's 06044D80): Makes the matrix at r4 the identity. */
    .global matrix_identity
matrix_identity:
.L_06044D80:
xref_06044D80:
    mov #0x1, r1
    shll16 r1
    mov.l r1, @(0, r4)
    mov #0x0, r0
    mov.l r0, @(4, r4)
    mov.l r0, @(8, r4)
    mov.l r0, @(12, r4)
    mov.l r0, @(16, r4)
    mov.l r1, @(20, r4)
    mov.l r0, @(24, r4)
    mov.l r0, @(28, r4)
    mov.l r0, @(32, r4)
    mov.l r0, @(36, r4)
    mov.l r1, @(40, r4)
    rts
    mov.l r0, @(44, r4)
    .balign 4
.L_pool_06044DA0:
    .4byte 0x0605410C
.L_pool_06044DA4:
    .4byte 0x0605450C
