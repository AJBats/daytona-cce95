/* FUN_0602D2DC: CCE's 0602D2DC-0602D2F7
 * Nothing in the program leads here. */
    .global FUN_0602D2DC
FUN_0602D2DC:
    mov r5, r0
    nop
    mov #0x3, r3
.L_0602D2E2:
    mov.l @(4, r4), r1
    dmuls.l r0, r1
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    mov.l r2, @(4, r4)
    dt r3
    bf/s .L_0602D2E2
    add #0x10, r4
    rts
    add #-0x30, r4
