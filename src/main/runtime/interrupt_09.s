/* interrupt_09: CCE's 06008FCE-06008FD3
 * The small routine for interrupt 09h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_09
interrupt_09:
    mov #0x9, r0
    bra .L_06009598
    shll2 r0
