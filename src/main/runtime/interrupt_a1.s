/* interrupt_a1: CCE's 0600935E-06009363
 * The small routine for interrupt A1h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_a1
interrupt_a1:
    mov #-0x5F, r0
    bra .L_06009598
    shll2 r0
