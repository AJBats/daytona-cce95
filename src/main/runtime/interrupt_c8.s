/* interrupt_c8: CCE's 06009448-0600944D
 * The small routine for interrupt C8h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_c8
interrupt_c8:
    mov #-0x38, r0
    bra .L_06009598
    shll2 r0
