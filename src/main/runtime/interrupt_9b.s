/* interrupt_9b: CCE's 0600933A-0600933F
 * The small routine for interrupt 9Bh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_9b
interrupt_9b:
    mov #-0x65, r0
    bra .L_06009598
    shll2 r0
