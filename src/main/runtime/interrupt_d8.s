/* interrupt_d8: CCE's 060094A8-060094AD
 * The small routine for interrupt D8h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_d8
interrupt_d8:
    mov #-0x28, r0
    bra .L_06009598
    shll2 r0
