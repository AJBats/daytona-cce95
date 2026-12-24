/* interrupt_4c: CCE's 06009160-06009165
 * The small routine for interrupt 4Ch: r0 = its number, then on in interrupt_ff. */
    .global interrupt_4c
interrupt_4c:
    mov #0x4C, r0
    bra .L_06009598
    shll2 r0
