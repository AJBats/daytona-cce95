/* interrupt_15: CCE's 06009016-0600901B
 * The small routine for interrupt 15h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_15
interrupt_15:
    mov #0x15, r0
    bra .L_06009598
    shll2 r0
