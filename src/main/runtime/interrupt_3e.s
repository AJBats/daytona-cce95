/* interrupt_3e: CCE's 0600910C-06009111
 * The small routine for interrupt 3Eh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_3e
interrupt_3e:
    mov #0x3E, r0
    bra .L_06009598
    shll2 r0
