/* interrupt_65: CCE's 060091F6-060091FB
 * The small routine for interrupt 65h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_65
interrupt_65:
    mov #0x65, r0
    bra .L_06009598
    shll2 r0
