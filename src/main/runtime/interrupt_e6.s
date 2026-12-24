/* interrupt_e6: CCE's 060094FC-06009501
 * The small routine for interrupt E6h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_e6
interrupt_e6:
    mov #-0x1A, r0
    bra .L_06009598
    shll2 r0
