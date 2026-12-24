/* interrupt_9f: CCE's 06009352-06009357
 * The small routine for interrupt 9Fh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_9f
interrupt_9f:
    mov #-0x61, r0
    bra .L_06009598
    shll2 r0
