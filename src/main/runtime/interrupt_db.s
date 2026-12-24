/* interrupt_db: CCE's 060094BA-060094BF
 * The small routine for interrupt DBh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_db
interrupt_db:
    mov #-0x25, r0
    bra .L_06009598
    shll2 r0
