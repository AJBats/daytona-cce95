/* interrupt_f5: CCE's 06009556-0600955B
 * The small routine for interrupt F5h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_f5
interrupt_f5:
    mov #-0xB, r0
    bra .L_06009598
    shll2 r0
