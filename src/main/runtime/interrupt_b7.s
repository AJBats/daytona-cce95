/* interrupt_b7: CCE's 060093E2-060093E7
 * The small routine for interrupt B7h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_b7
interrupt_b7:
    mov #-0x49, r0
    bra .L_06009598
    shll2 r0
