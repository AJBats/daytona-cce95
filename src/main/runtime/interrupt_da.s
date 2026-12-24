/* interrupt_da: CCE's 060094B4-060094B9
 * The small routine for interrupt DAh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_da
interrupt_da:
    mov #-0x26, r0
    bra .L_06009598
    shll2 r0
