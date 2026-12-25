/* FUN_06033090: CCE's 06033090-060330AB
 * Nothing in the program leads here. */
    .global FUN_06033090
FUN_06033090:
    mov r5, r0
    nop
    mov #0x3, r3
.L_06033096:
    mov.l @(8, r4), r1
    dmuls.l r0, r1
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    mov.l r2, @(8, r4)
    dt r3
    bf/s .L_06033096
    add #0x10, r4
    rts
    add #-0x30, r4
