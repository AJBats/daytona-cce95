/* FUN_0602D2F8: CCE's 0602D2F8-0602D313
 * Nothing in the program leads here. */
    .global FUN_0602D2F8
FUN_0602D2F8:
    mov r5, r0
    nop
    mov #0x3, r3
.L_0602D2FE:
    mov.l @(8, r4), r1
    dmuls.l r0, r1
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    mov.l r2, @(8, r4)
    dt r3
    bf/s .L_0602D2FE
    add #0x10, r4
    rts
    add #-0x30, r4
