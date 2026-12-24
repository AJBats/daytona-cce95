/* interrupt_79: CCE's 0600926E-06009273
 * The small routine for interrupt 79h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_79
interrupt_79:
    mov #0x79, r0
    bra .L_06009598
    shll2 r0
