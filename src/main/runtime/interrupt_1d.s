/* interrupt_1d: CCE's 06009046-0600904B
 * The small routine for interrupt 1Dh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_1d
interrupt_1d:
    mov #0x1D, r0
    bra .L_06009598
    shll2 r0
