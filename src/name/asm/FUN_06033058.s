/* FUN_06033058: CCE's 06033058-06033073
 * Nothing in the program leads here. */
    .global FUN_06033058
FUN_06033058:
    mov r5, r0
    nop
    mov #0x3, r3
.L_0603305E:
    mov.l @(0, r4), r1
    dmuls.l r0, r1
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    mov.l r2, @(0, r4)
    dt r3
    bf/s .L_0603305E
    add #0x10, r4
    rts
    add #-0x30, r4
