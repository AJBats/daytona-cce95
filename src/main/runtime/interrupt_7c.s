/* interrupt_7c: CCE's 06009280-06009285
 * The small routine for interrupt 7Ch: r0 = its number, then on in interrupt_ff. */
    .global interrupt_7c
interrupt_7c:
    mov #0x7C, r0
    bra .L_06009598
    shll2 r0
