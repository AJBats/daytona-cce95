/* interrupt_b8: CCE's 060093E8-060093ED
 * The small routine for interrupt B8h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_b8
interrupt_b8:
    mov #-0x48, r0
    bra .L_06009598
    shll2 r0
