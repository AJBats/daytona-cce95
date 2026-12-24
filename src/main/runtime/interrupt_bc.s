/* interrupt_bc: CCE's 06009400-06009405
 * The small routine for interrupt BCh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_bc
interrupt_bc:
    mov #-0x44, r0
    bra .L_06009598
    shll2 r0
