/* interrupt_9d: CCE's 06009346-0600934B
 * The small routine for interrupt 9Dh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_9d
interrupt_9d:
    mov #-0x63, r0
    bra .L_06009598
    shll2 r0
