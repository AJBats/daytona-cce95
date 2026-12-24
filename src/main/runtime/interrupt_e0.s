/* interrupt_e0: CCE's 060094D8-060094DD
 * The small routine for interrupt E0h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_e0
interrupt_e0:
    mov #-0x20, r0
    bra .L_06009598
    shll2 r0
