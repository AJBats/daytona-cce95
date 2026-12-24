/* interrupt_76: CCE's 0600925C-06009261
 * The small routine for interrupt 76h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_76
interrupt_76:
    mov #0x76, r0
    bra .L_06009598
    shll2 r0
