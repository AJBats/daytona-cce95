/* interrupt_e5: CCE's 060094F6-060094FB
 * The small routine for interrupt E5h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_e5
interrupt_e5:
    mov #-0x1B, r0
    bra .L_06009598
    shll2 r0
