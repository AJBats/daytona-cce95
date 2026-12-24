/* interrupt_e4: CCE's 060094F0-060094F5
 * The small routine for interrupt E4h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_e4
interrupt_e4:
    mov #-0x1C, r0
    bra .L_06009598
    shll2 r0
