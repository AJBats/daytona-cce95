/* interrupt_bf: CCE's 06009412-06009417
 * The small routine for interrupt BFh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_bf
interrupt_bf:
    mov #-0x41, r0
    bra .L_06009598
    shll2 r0
