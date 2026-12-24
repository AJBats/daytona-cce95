/* interrupt_28: CCE's 06009088-0600908D
 * The small routine for interrupt 28h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_28
interrupt_28:
    mov #0x28, r0
    bra .L_06009598
    shll2 r0
