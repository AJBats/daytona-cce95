/* interrupt_0f: CCE's 06008FF2-06008FF7
 * The small routine for interrupt 0Fh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_0f
interrupt_0f:
    mov #0xF, r0
    bra .L_06009598
    shll2 r0
