/* unused_multiply_fixed: CCE's 06030424-0603042F
 * r0 = r4 times r5, 16.16. */
    .global unused_multiply_fixed
unused_multiply_fixed:
    dmuls.l r4, r5
    sts mach, r4
    sts macl, r0
    rts
    xtrct r4, r0
    nop
