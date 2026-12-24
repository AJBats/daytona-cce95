/* interrupt_30: CCE's 060090B8-060090BD
 * The small routine for interrupt 30h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_30
interrupt_30:
    mov #0x30, r0
    bra .L_06009598
    shll2 r0
