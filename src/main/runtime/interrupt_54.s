/* interrupt_54: CCE's 06009190-06009195
 * The small routine for interrupt 54h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_54
interrupt_54:
    mov #0x54, r0
    bra .L_06009598
    shll2 r0
