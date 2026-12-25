/* unused_matrix_translate_z_r5: CCE's 0602A32C-0602A34B
 * Moves the matrix at r4 by r5 along z. */
    .global unused_matrix_translate_z_r5
unused_matrix_translate_z_r5:
    mov r5, r7
    nop
    mov #0x3, r3
.L_0602A332:
    mov.l @(8, r4), r0
    dmuls.l r0, r7
    mov.l @(12, r4), r0
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    add r0, r2
    mov.l r2, @(12, r4)
    dt r3
    bf/s .L_0602A332
    add #0x10, r4
    rts
    add #-0x30, r4
