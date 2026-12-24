/* interrupt_67: CCE's 06009202-06009207
 * The small routine for interrupt 67h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_67
interrupt_67:
    mov #0x67, r0
    bra .L_06009598
    shll2 r0
