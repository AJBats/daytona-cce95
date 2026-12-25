/* multiply_fixed: CCE's 0603AE64-0603AE6F
 * The same code as the race program's multiply_fixed.
 * Nothing in the program leads here. */
    .global multiply_fixed
multiply_fixed:
    dmuls.l r4, r5
    sts mach, r4
    sts macl, r0
    rts
    xtrct r4, r0
    nop
