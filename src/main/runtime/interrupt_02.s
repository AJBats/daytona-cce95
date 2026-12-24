/* interrupt_02: CCE's 06008FA4-06008FA9
 * The small routine for interrupt 02h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_02
interrupt_02:
    mov #0x2, r0
    bra .L_06009598
    shll2 r0
