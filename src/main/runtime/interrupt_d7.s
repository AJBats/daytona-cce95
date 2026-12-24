/* interrupt_d7: CCE's 060094A2-060094A7
 * The small routine for interrupt D7h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_d7
interrupt_d7:
    mov #-0x29, r0
    bra .L_06009598
    shll2 r0
