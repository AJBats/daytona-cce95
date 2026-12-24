/* interrupt_d3: CCE's 0600948A-0600948F
 * The small routine for interrupt D3h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_d3
interrupt_d3:
    mov #-0x2D, r0
    bra .L_06009598
    shll2 r0
