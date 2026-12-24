/* interrupt_38: CCE's 060090E8-060090ED
 * The small routine for interrupt 38h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_38
interrupt_38:
    mov #0x38, r0
    bra .L_06009598
    shll2 r0
