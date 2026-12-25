/* unused_matrix_translate_x: CCE's 0602D234-0602D24F
 * Moves the matrix at r4 by r5 along x. */
    .global unused_matrix_translate_x
unused_matrix_translate_x:
    mov #0x3, r3
.L_0602D236:
    mov.l @(0, r4), r0
    dmuls.l r0, r5
    mov.l @(12, r4), r0
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    add r0, r2
    mov.l r2, @(12, r4)
    dt r3
    bf/s .L_0602D236
    add #0x10, r4
    rts
    add #-0x30, r4
