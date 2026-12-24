/* interrupt_e2: CCE's 060094E4-060094E9
 * The small routine for interrupt E2h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_e2
interrupt_e2:
    mov #-0x1E, r0
    bra .L_06009598
    shll2 r0
