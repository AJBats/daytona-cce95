/* interrupt_13: CCE's 0600900A-0600900F
 * The small routine for interrupt 13h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_13
interrupt_13:
    mov #0x13, r0
    bra .L_06009598
    shll2 r0
