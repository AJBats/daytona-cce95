/* interrupt_c6: CCE's 0600943C-06009441
 * The small routine for interrupt C6h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_c6
interrupt_c6:
    mov #-0x3A, r0
    bra .L_06009598
    shll2 r0
