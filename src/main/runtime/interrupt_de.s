/* interrupt_de: CCE's 060094CC-060094D1
 * The small routine for interrupt DEh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_de
interrupt_de:
    mov #-0x22, r0
    bra .L_06009598
    shll2 r0
