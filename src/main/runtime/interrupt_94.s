/* interrupt_94: CCE's 06009310-06009315
 * The small routine for interrupt 94h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_94
interrupt_94:
    mov #-0x6C, r0
    bra .L_06009598
    shll2 r0
