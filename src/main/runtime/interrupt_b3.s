/* interrupt_b3: CCE's 060093CA-060093CF
 * The small routine for interrupt B3h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_b3
interrupt_b3:
    mov #-0x4D, r0
    bra .L_06009598
    shll2 r0
