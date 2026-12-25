/* unused_dot_product: CCE's 06047F5C-06047F6F
 * r0 = the vector at r4 dot the one at r5. Nothing calls it. */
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
