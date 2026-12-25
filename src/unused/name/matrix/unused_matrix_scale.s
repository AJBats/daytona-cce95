/* unused_matrix_scale: CCE's 06033028-06033057
 * Scales the matrix at r4 by r5, r6, r7 along x, y, z. */
    .global unused_matrix_scale
unused_matrix_scale:
    mov #0x3, r3
.L_0603302A:
    mov.l @(0, r4), r0
    dmuls.l r0, r5
    mov.l @(4, r4), r0
    sts mach, r1
    sts macl, r2
    dmuls.l r0, r6
    xtrct r1, r2
    mov.l r2, @(0, r4)
    sts mach, r1
    sts macl, r2
    mov.l @(8, r4), r0
    xtrct r1, r2
    dmuls.l r0, r7
    mov.l r2, @(4, r4)
    dt r3
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    mov.l r2, @(8, r4)
    bf/s .L_0603302A
    add #0x10, r4
    rts
    add #-0x30, r4
