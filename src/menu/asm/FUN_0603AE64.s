/* FUN_0603AE64: CCE's 0603AE64-0603AE6F
 * Nothing in the program leads here. */
    .global FUN_0603AE64
FUN_0603AE64:
    dmuls.l r4, r5
    sts mach, r4
    sts macl, r0
    rts
    xtrct r4, r0
    nop
