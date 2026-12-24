/* interrupt_25: CCE's 06009076-0600907B
 * The small routine for interrupt 25h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_25
interrupt_25:
    mov #0x25, r0
    bra .L_06009598
    shll2 r0
