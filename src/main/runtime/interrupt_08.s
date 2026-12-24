/* interrupt_08: CCE's 06008FC8-06008FCD
 * The small routine for interrupt 08h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_08
interrupt_08:
    mov #0x8, r0
    bra .L_06009598
    shll2 r0
