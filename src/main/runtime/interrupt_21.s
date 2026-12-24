/* interrupt_21: CCE's 0600905E-06009063
 * The small routine for interrupt 21h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_21
interrupt_21:
    mov #0x21, r0
    bra .L_06009598
    shll2 r0
