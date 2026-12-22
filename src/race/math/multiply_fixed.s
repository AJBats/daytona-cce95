/* multiply_fixed: CCE's 06048180-0604818B
 * r0 = r4 times r5, 16.16. */
    .global multiply_fixed
multiply_fixed:
    dmuls.l r4, r5
    sts mach, r4
    sts macl, r0
    rts
    xtrct r4, r0
    nop
