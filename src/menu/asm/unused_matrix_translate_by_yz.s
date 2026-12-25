/* unused_matrix_translate_by_yz: CCE's 06037C4C-06037C73
 * The same code as the backup program's unused_matrix_translate_by_yz.
 * Nothing in the program leads here. */
    .global unused_matrix_translate_by_yz
unused_matrix_translate_by_yz:
    mov #0x3, r3
    mov r5, r0
    add #0x4, r0
.L_06037C52:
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
    bf/s .L_06037C52
    add #0x4, r4
    rts
    add #-0x30, r4
    nop
