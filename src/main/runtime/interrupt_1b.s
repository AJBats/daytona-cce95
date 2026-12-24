/* interrupt_1b: CCE's 0600903A-0600903F
 * The small routine for interrupt 1Bh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_1b
interrupt_1b:
    mov #0x1B, r0
    bra .L_06009598
    shll2 r0
