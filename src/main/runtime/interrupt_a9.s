/* interrupt_a9: CCE's 0600938E-06009393
 * The small routine for interrupt A9h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_a9
interrupt_a9:
    mov #-0x57, r0
    bra .L_06009598
    shll2 r0
