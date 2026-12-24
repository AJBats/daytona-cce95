/* interrupt_43: CCE's 0600912A-0600912F
 * The small routine for interrupt 43h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_43
interrupt_43:
    mov #0x43, r0
    bra .L_06009598
    shll2 r0
