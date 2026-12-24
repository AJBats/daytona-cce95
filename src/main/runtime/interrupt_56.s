/* interrupt_56: CCE's 0600919C-060091A1
 * The small routine for interrupt 56h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_56
interrupt_56:
    mov #0x56, r0
    bra .L_06009598
    shll2 r0
