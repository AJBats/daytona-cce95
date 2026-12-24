/* FUN_06037D38: CCE's 06037D38-06037D53
 * Nothing in the program leads here. */
    .global FUN_06037D38
FUN_06037D38:
    mov r5, r0
    nop
    mov #0x3, r3
.L_06037D3E:
    mov.l @(8, r4), r1
    dmuls.l r0, r1
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    mov.l r2, @(8, r4)
    dt r3
    bf/s .L_06037D3E
    add #0x10, r4
    rts
    add #-0x30, r4
