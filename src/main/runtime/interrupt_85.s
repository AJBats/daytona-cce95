/* interrupt_85: CCE's 060092B6-060092BB
 * The small routine for interrupt 85h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_85
interrupt_85:
    mov #-0x7B, r0
    bra .L_06009598
    shll2 r0
