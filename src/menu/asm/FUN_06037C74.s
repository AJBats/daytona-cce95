/* FUN_06037C74: CCE's 06037C74-06037C8F
 * Nothing in the program leads here. */
    .global FUN_06037C74
FUN_06037C74:
    mov #0x3, r3
.L_06037C76:
    mov.l @(0, r4), r0
    dmuls.l r0, r5
    mov.l @(12, r4), r0
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    add r0, r2
    mov.l r2, @(12, r4)
    dt r3
    bf/s .L_06037C76
    add #0x10, r4
    rts
    add #-0x30, r4
