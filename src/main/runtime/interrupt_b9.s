/* interrupt_b9: CCE's 060093EE-060093F3
 * The small routine for interrupt B9h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_b9
interrupt_b9:
    mov #-0x47, r0
    bra .L_06009598
    shll2 r0
