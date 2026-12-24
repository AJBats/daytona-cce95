/* interrupt_7e: CCE's 0600928C-06009291
 * The small routine for interrupt 7Eh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_7e
interrupt_7e:
    mov #0x7E, r0
    bra .L_06009598
    shll2 r0
