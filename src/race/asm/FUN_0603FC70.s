/* FUN_0603FC70: CCE's 0603FC70-0603FC83 */
    .global FUN_0603FC70
FUN_0603FC70:
    mov.l @(0, r4), r1
    mov.l @(8, r5), r2
    neg r1, r1
    dmuls.l r1, r2
    add #0x8, r4
    mac.l @r4+, @r5+
    sts mach, r1
    sts macl, r0
    rts
    xtrct r1, r0
