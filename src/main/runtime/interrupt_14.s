/* interrupt_14: CCE's 06009010-06009015
 * The small routine for interrupt 14h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_14
interrupt_14:
    mov #0x14, r0
    bra .L_06009598
    shll2 r0
