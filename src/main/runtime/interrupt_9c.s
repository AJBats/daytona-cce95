/* interrupt_9c: CCE's 06009340-06009345
 * The small routine for interrupt 9Ch: r0 = its number, then on in interrupt_ff. */
    .global interrupt_9c
interrupt_9c:
    mov #-0x64, r0
    bra .L_06009598
    shll2 r0
