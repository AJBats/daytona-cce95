/* interrupt_10: CCE's 06008FF8-06008FFD
 * The small routine for interrupt 10h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_10
interrupt_10:
    mov #0x10, r0
    bra .L_06009598
    shll2 r0
