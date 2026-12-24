/* interrupt_77: CCE's 06009262-06009267
 * The small routine for interrupt 77h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_77
interrupt_77:
    mov #0x77, r0
    bra .L_06009598
    shll2 r0
