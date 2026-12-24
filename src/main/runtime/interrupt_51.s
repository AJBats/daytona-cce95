/* interrupt_51: CCE's 0600917E-06009183
 * The small routine for interrupt 51h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_51
interrupt_51:
    mov #0x51, r0
    bra .L_06009598
    shll2 r0
