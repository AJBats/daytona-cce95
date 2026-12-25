/* unused_dot_product: CCE's 0602D378-0602D38B
 * r0 = the vector at r4 dot the one at r5. */
    .global unused_dot_product
unused_dot_product:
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
