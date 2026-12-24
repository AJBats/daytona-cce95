/* interrupt_12: CCE's 06009004-06009009
 * The small routine for interrupt 12h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_12
interrupt_12:
    mov #0x12, r0
    bra .L_06009598
    shll2 r0
