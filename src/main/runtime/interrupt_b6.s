/* interrupt_b6: CCE's 060093DC-060093E1
 * The small routine for interrupt B6h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_b6
interrupt_b6:
    mov #-0x4A, r0
    bra .L_06009598
    shll2 r0
