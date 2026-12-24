/* interrupt_00: CCE's 06008F98-06008F9D
 * The small routine for interrupt 00h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_00
interrupt_00:
    mov #0x0, r0
    bra .L_06009598
    shll2 r0
