/* interrupt_b4: CCE's 060093D0-060093D5
 * The small routine for interrupt B4h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_b4
interrupt_b4:
    mov #-0x4C, r0
    bra .L_06009598
    shll2 r0
