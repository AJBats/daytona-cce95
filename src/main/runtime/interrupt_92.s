/* interrupt_92: CCE's 06009304-06009309
 * The small routine for interrupt 92h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_92
interrupt_92:
    mov #-0x6E, r0
    bra .L_06009598
    shll2 r0
