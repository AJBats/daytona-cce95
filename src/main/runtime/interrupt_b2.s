/* interrupt_b2: CCE's 060093C4-060093C9
 * The small routine for interrupt B2h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_b2
interrupt_b2:
    mov #-0x4E, r0
    bra .L_06009598
    shll2 r0
