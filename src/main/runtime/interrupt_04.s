/* interrupt_04: CCE's 06008FB0-06008FB5
 * The small routine for interrupt 04h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_04
interrupt_04:
    mov #0x4, r0
    bra .L_06009598
    shll2 r0
