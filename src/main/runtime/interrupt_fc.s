/* interrupt_fc: CCE's 06009580-06009585
 * The small routine for interrupt FCh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_fc
interrupt_fc:
    mov #-0x4, r0
    bra .L_06009598
    shll2 r0
