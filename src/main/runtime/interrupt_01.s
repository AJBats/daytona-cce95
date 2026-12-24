/* interrupt_01: CCE's 06008F9E-06008FA3
 * The small routine for interrupt 01h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_01
interrupt_01:
    mov #0x1, r0
    bra .L_06009598
    shll2 r0
