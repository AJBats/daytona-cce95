/* FUN_06047F5C: CCE's 06047F5C-06047F6F */
    .global FUN_06047F5C
FUN_06047F5C:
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
