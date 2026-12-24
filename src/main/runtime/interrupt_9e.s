/* interrupt_9e: CCE's 0600934C-06009351
 * The small routine for interrupt 9Eh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_9e
interrupt_9e:
    mov #-0x62, r0
    bra .L_06009598
    shll2 r0
