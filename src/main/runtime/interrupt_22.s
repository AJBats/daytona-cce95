/* interrupt_22: CCE's 06009064-06009069
 * The small routine for interrupt 22h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_22
interrupt_22:
    mov #0x22, r0
    bra .L_06009598
    shll2 r0
