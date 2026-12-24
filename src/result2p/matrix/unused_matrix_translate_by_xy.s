/* unused_matrix_translate_by_xy: CCE's 0602A27C-0602A29F
 * Moves the matrix at r4 by the x and y at r5. */
    .global unused_matrix_translate_by_xy
unused_matrix_translate_by_xy:
    mov #0x3, r3
    mov r5, r0
.L_0602A280:
    clrmac
    mac.l @r4+, @r0+
    mac.l @r4+, @r0+
    add #0x4, r4
    add #-0x8, r0
    mov.l @r4, r5
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    add r5, r2
    mov.l r2, @r4
    dt r3
    bf/s .L_0602A280
    add #0x4, r4
    rts
    add #-0x30, r4
