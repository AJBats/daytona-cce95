/* unused_matrix_translate_by_xz: CCE's 0602A2A0-0602A2C7
 * Moves the matrix at r4 by the x and z at r5. */
    .global unused_matrix_translate_by_xz
unused_matrix_translate_by_xz:
    mov #0x3, r3
    mov r5, r0
.L_0602A2A4:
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
    bf/s .L_0602A2A4
    add #0x4, r4
    rts
    add #-0x30, r4
    nop
