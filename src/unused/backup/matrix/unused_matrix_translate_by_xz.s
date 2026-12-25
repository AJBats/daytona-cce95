/* unused_matrix_translate_by_xz: CCE's 0602D1E4-0602D20B
 * Moves the matrix at r4 by the x and z at r5. */
    .global unused_matrix_translate_by_xz
unused_matrix_translate_by_xz:
    mov #0x3, r3
    mov r5, r0
.L_0602D1E8:
    clrmac
    mac.l @r4+, @r0+
    add #0x4, r0
    add #0x4, r4
    mac.l @r4+, @r0+
    add #-0xC, r0
    mov.l @r4, r5
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    add r5, r2
    mov.l r2, @r4
    dt r3
    bf/s .L_0602D1E8
    add #0x4, r4
    rts
    add #-0x30, r4
    nop
