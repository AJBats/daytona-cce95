/* matrix_translate_y_r5: CCE's 06032FE8-06033007
 * Moves the matrix at r4 by r5 along y. */
    .global matrix_translate_y_r5
matrix_translate_y_r5:
    mov r5, r6
    nop
    mov #0x3, r3
.L_06032FEE:
    mov.l @(4, r4), r0
    dmuls.l r0, r6
    mov.l @(12, r4), r0
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    add r0, r2
    mov.l r2, @(12, r4)
    dt r3
    bf/s .L_06032FEE
    add #0x10, r4
    rts
    add #-0x30, r4
