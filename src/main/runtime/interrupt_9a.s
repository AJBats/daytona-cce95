/* interrupt_9a: CCE's 06009334-06009339
 * The small routine for interrupt 9Ah: r0 = its number, then on in interrupt_ff. */
    .global interrupt_9a
interrupt_9a:
    mov #-0x66, r0
    bra .L_06009598
    shll2 r0
