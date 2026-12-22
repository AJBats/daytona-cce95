/* matrix_translate_by: CCE's 06044E3C-06044E5F
 * Moves the matrix at r4 by the three longs at r5. */
    .global matrix_translate_by
matrix_translate_by:
    mov #0x3, r3
    mov r5, r0
.L_06044E40:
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
    bf/s .L_06044E40
    add #0x4, r4
    rts
    add #-0x30, r4
