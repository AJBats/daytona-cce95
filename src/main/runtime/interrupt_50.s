/* interrupt_50: CCE's 06009178-0600917D
 * The small routine for interrupt 50h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_50
interrupt_50:
    mov #0x50, r0
    bra .L_06009598
    shll2 r0
