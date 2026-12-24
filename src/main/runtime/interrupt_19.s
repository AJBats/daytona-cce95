/* interrupt_19: CCE's 0600902E-06009033
 * The small routine for interrupt 19h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_19
interrupt_19:
    mov #0x19, r0
    bra .L_06009598
    shll2 r0
