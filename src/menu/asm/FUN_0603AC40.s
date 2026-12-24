/* FUN_0603AC40: CCE's 0603AC40-0603AC53
 * Nothing in the program leads here. */
    .global FUN_0603AC40
FUN_0603AC40:
    clrmac
    mac.l @r4+, @r5+
    mac.l @r4+, @r5+
    mac.l @r4+, @r5+
    add #-0xC, r4
    add #-0xC, r5
    sts mach, r1
    sts macl, r0
    rts
    xtrct r1, r0
