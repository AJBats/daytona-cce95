/* interrupt_ec: CCE's 06009520-06009525
 * The small routine for interrupt ECh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_ec
interrupt_ec:
    mov #-0x14, r0
    bra .L_06009598
    shll2 r0
