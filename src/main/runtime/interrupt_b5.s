/* interrupt_b5: CCE's 060093D6-060093DB
 * The small routine for interrupt B5h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_b5
interrupt_b5:
    mov #-0x4B, r0
    bra .L_06009598
    shll2 r0
