/* interrupt_d1: CCE's 0600947E-06009483
 * The small routine for interrupt D1h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_d1
interrupt_d1:
    mov #-0x2F, r0
    bra .L_06009598
    shll2 r0
