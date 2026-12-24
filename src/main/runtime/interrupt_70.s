/* interrupt_70: CCE's 06009238-0600923D
 * The small routine for interrupt 70h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_70
interrupt_70:
    mov #0x70, r0
    bra .L_06009598
    shll2 r0
