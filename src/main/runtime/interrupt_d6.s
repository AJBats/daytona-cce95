/* interrupt_d6: CCE's 0600949C-060094A1
 * The small routine for interrupt D6h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_d6
interrupt_d6:
    mov #-0x2A, r0
    bra .L_06009598
    shll2 r0
