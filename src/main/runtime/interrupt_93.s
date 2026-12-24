/* interrupt_93: CCE's 0600930A-0600930F
 * The small routine for interrupt 93h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_93
interrupt_93:
    mov #-0x6D, r0
    bra .L_06009598
    shll2 r0
