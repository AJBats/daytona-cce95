/* interrupt_a4: CCE's 06009370-06009375
 * The small routine for interrupt A4h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_a4
interrupt_a4:
    mov #-0x5C, r0
    bra .L_06009598
    shll2 r0
