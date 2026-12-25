/* unused_dot_product: CCE's 0603AC40-0603AC53
 * The same code as the backup program's unused_dot_product.
 * Nothing in the program leads here. */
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
