/* FUN_06037D1C: CCE's 06037D1C-06037D37
 * Nothing in the program leads here. */
    .global FUN_06037D1C
FUN_06037D1C:
    mov r5, r0
    nop
    mov #0x3, r3
.L_06037D22:
    mov.l @(4, r4), r1
    dmuls.l r0, r1
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    mov.l r2, @(4, r4)
    dt r3
    bf/s .L_06037D22
    add #0x10, r4
    rts
    add #-0x30, r4
