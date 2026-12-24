/* interrupt_b0: CCE's 060093B8-060093BD
 * The small routine for interrupt B0h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_b0
interrupt_b0:
    mov #-0x50, r0
    bra .L_06009598
    shll2 r0
