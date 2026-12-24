/* interrupt_69: CCE's 0600920E-06009213
 * The small routine for interrupt 69h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_69
interrupt_69:
    mov #0x69, r0
    bra .L_06009598
    shll2 r0
