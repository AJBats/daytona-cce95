/* matrix_scale: CCE's 06044F30-06044F63
 * Scales the matrix at r4 by r5, r6, r7 along x, y, z. */
    .global matrix_scale
matrix_scale:
    mov #0x3, r3
.L_06044F32:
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
    bf/s .L_06044F32
    add #0x10, r4
    rts
    add #-0x30, r4
    mov r5, r0
    nop
