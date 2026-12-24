/* interrupt_c7: CCE's 06009442-06009447
 * The small routine for interrupt C7h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_c7
interrupt_c7:
    mov #-0x39, r0
    bra .L_06009598
    shll2 r0
