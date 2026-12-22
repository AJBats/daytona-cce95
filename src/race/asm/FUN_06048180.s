/* FUN_06048180: CCE's 06048180-0604818B */
    .global FUN_06048180
FUN_06048180:
    dmuls.l r4, r5
    sts mach, r4
    sts macl, r0
    rts
    xtrct r4, r0
    nop
