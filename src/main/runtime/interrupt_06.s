/* interrupt_06: CCE's 06008FBC-06008FC1
 * The small routine for interrupt 06h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_06
interrupt_06:
    mov #0x6, r0
    bra .L_06009598
    shll2 r0
