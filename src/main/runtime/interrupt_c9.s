/* interrupt_c9: CCE's 0600944E-06009453
 * The small routine for interrupt C9h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_c9
interrupt_c9:
    mov #-0x37, r0
    bra .L_06009598
    shll2 r0
