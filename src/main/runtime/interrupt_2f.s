/* interrupt_2f: CCE's 060090B2-060090B7
 * The small routine for interrupt 2Fh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_2f
interrupt_2f:
    mov #0x2F, r0
    bra .L_06009598
    shll2 r0
