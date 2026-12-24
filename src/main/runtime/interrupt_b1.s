/* interrupt_b1: CCE's 060093BE-060093C3
 * The small routine for interrupt B1h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_b1
interrupt_b1:
    mov #-0x4F, r0
    bra .L_06009598
    shll2 r0
