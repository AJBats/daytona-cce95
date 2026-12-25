/* matrix_translate_by_xy: CCE's 06037C00-06037C23
 * The same code as the race program's matrix_translate_by_xy.
 * Nothing in the program leads here. */
    .global matrix_translate_by_xy
matrix_translate_by_xy:
    mov #0x3, r3
    mov r5, r0
.L_06037C04:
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
    bf/s .L_06037C04
    add #0x4, r4
    rts
    add #-0x30, r4
