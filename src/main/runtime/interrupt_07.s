/* interrupt_07: CCE's 06008FC2-06008FC7
 * The small routine for interrupt 07h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_07
interrupt_07:
    mov #0x7, r0
    bra .L_06009598
    shll2 r0
