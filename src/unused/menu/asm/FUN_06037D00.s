/* FUN_06037D00: CCE's 06037D00-06037D1B
 * Nothing in the program leads here. */
    .global FUN_06037D00
FUN_06037D00:
    mov r5, r0
    nop
    mov #0x3, r3
.L_06037D06:
    mov.l @(0, r4), r1
    dmuls.l r0, r1
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    mov.l r2, @(0, r4)
    dt r3
    bf/s .L_06037D06
    add #0x10, r4
    rts
    add #-0x30, r4
