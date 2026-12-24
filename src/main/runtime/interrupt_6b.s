/* interrupt_6b: CCE's 0600921A-0600921F
 * The small routine for interrupt 6Bh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_6b
interrupt_6b:
    mov #0x6B, r0
    bra .L_06009598
    shll2 r0
