/* FUN_06033074: CCE's 06033074-0603308F
 * Nothing in the program leads here. */
    .global FUN_06033074
FUN_06033074:
    mov r5, r0
    nop
    mov #0x3, r3
.L_0603307A:
    mov.l @(4, r4), r1
    dmuls.l r0, r1
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    mov.l r2, @(4, r4)
    dt r3
    bf/s .L_0603307A
    add #0x10, r4
    rts
    add #-0x30, r4
