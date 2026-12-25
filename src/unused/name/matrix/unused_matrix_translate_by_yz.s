/* unused_matrix_translate_by_yz: CCE's 06032FA4-06032FCB
 * Moves the matrix at r4 by the y and z at r5. */
    .global unused_matrix_translate_by_yz
unused_matrix_translate_by_yz:
    mov #0x3, r3
    mov r5, r0
    add #0x4, r0
.L_06032FAA:
    clrmac
    add #0x4, r4
    mac.l @r4+, @r0+
    mac.l @r4+, @r0+
    add #-0x8, r0
    mov.l @r4, r5
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    add r5, r2
    mov.l r2, @r4
    dt r3
    bf/s .L_06032FAA
    add #0x4, r4
    rts
    add #-0x30, r4
    nop
