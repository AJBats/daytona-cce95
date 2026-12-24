/* interrupt_e3: CCE's 060094EA-060094EF
 * The small routine for interrupt E3h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_e3
interrupt_e3:
    mov #-0x1D, r0
    bra .L_06009598
    shll2 r0
