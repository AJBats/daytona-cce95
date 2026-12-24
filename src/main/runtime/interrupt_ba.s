/* interrupt_ba: CCE's 060093F4-060093F9
 * The small routine for interrupt BAh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_ba
interrupt_ba:
    mov #-0x46, r0
    bra .L_06009598
    shll2 r0
