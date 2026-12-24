/* interrupt_fa: CCE's 06009574-06009579
 * The small routine for interrupt FAh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_fa
interrupt_fa:
    mov #-0x6, r0
    bra .L_06009598
    shll2 r0
