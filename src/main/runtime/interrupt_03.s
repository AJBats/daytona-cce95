/* interrupt_03: CCE's 06008FAA-06008FAF
 * The small routine for interrupt 03h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_03
interrupt_03:
    mov #0x3, r0
    bra .L_06009598
    shll2 r0
