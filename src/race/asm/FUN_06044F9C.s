/* FUN_06044F9C: CCE's 06044F9C-06044FB3 */
    .global FUN_06044F9C
FUN_06044F9C:
    mov #0x3, r3
.L_06044F9E:
    mov.l @(8, r4), r1
    dmuls.l r0, r1
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    mov.l r2, @(8, r4)
    dt r3
    bf/s .L_06044F9E
    add #0x10, r4
    rts
    add #-0x30, r4
