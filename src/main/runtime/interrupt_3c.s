/* interrupt_3c: CCE's 06009100-06009105
 * The small routine for interrupt 3Ch: r0 = its number, then on in interrupt_ff. */
    .global interrupt_3c
interrupt_3c:
    mov #0x3C, r0
    bra .L_06009598
    shll2 r0
