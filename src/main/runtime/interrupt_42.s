/* interrupt_42: CCE's 06009124-06009129
 * The small routine for interrupt 42h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_42
interrupt_42:
    mov #0x42, r0
    bra .L_06009598
    shll2 r0
