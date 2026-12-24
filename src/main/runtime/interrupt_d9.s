/* interrupt_d9: CCE's 060094AE-060094B3
 * The small routine for interrupt D9h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_d9
interrupt_d9:
    mov #-0x27, r0
    bra .L_06009598
    shll2 r0
