/* interrupt_f6: CCE's 0600955C-06009561
 * The small routine for interrupt F6h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_f6
interrupt_f6:
    mov #-0xA, r0
    bra .L_06009598
    shll2 r0
