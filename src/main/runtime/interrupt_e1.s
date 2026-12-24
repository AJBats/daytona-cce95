/* interrupt_e1: CCE's 060094DE-060094E3
 * The small routine for interrupt E1h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_e1
interrupt_e1:
    mov #-0x1F, r0
    bra .L_06009598
    shll2 r0
