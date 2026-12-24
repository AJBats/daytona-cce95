/* unused_matrix_translate_by: CCE's 06032F34-06032F57
 * Moves the matrix at r4 by the three longs at r5. */
    .global unused_matrix_translate_by
unused_matrix_translate_by:
    mov #0x3, r3
    mov r5, r0
.L_06032F38:
    clrmac
    mac.l @r4+, @r0+
    mac.l @r4+, @r0+
    mac.l @r4+, @r0+
    add #-0xC, r0
    mov.l @r4, r5
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    add r5, r2
    mov.l r2, @r4
    dt r3
    bf/s .L_06032F38
    add #0x4, r4
    rts
    add #-0x30, r4
