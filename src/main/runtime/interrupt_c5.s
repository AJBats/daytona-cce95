/* interrupt_c5: CCE's 06009436-0600943B
 * The small routine for interrupt C5h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_c5
interrupt_c5:
    mov #-0x3B, r0
    bra .L_06009598
    shll2 r0
