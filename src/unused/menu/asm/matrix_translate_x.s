/* matrix_translate_x: CCE's 06037C74-06037C8F
 * The same code as the name program's matrix_translate_x.
 * Nothing in the program leads here. */
    .global matrix_translate_x
matrix_translate_x:
    mov #0x3, r3
.L_06037C76:
    mov.l @(0, r4), r0
    dmuls.l r0, r5
    mov.l @(12, r4), r0
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    add r0, r2
    mov.l r2, @(12, r4)
    dt r3
    bf/s .L_06037C76
    add #0x10, r4
    rts
    add #-0x30, r4
